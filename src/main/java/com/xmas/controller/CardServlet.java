package com.xmas.controller;

import com.xmas.model.entity.ChristmasCard;
import com.xmas.model.entity.TreeWish;
import com.xmas.model.service.CardService;
import com.xmas.model.service.CardServiceImpl;
import com.xmas.model.service.WishService;
import com.xmas.model.service.WishServiceImpl;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.List;
import java.util.Map;

@WebServlet("/card")
public class CardServlet extends HttpServlet {

    private static final String DEMO_CARD_CODE = "demo-xmas";
    private static final int PUBLIC_WISHES_LIMIT = 20;

    private final CardService cardService = new CardServiceImpl();
    private final WishService wishService = new WishServiceImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String code = req.getParameter("code");
        if (code == null || code.isBlank()) {
            resp.sendRedirect(req.getContextPath() + "/home?notfound=1");
            return;
        }

        ChristmasCard card = cardService.openCard(code);
        if (card == null) {
            resp.sendRedirect(req.getContextPath() + "/home?notfound=1");
            return;
        }

        TreeWish starWish = wishService.getStarWish();
        List<TreeWish> wishes = wishService.getPublicTreeWishes(PUBLIC_WISHES_LIMIT);
        req.setAttribute("card", card);
        req.setAttribute("starWish", starWish);
        req.setAttribute("wishes", wishes);
        req.getRequestDispatcher("/WEB-INF/views/card.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");

        ChristmasCard card = new ChristmasCard();
        card.setRecipientName(req.getParameter("recipientName"));
        card.setSenderName(req.getParameter("senderName"));
        card.setMessage(req.getParameter("message"));
        card.setTheme(req.getParameter("theme"));
        card.setGiftVoucher(req.getParameter("giftVoucher"));

        String requestedCode = req.getParameter("cardCode");

        Map<String, String> errors = cardService.createCard(card, requestedCode);
        if (errors.isEmpty()) {
            String encodedCode = URLEncoder.encode(card.getCardCode(), StandardCharsets.UTF_8);
            resp.sendRedirect(req.getContextPath() + "/card?code=" + encodedCode + "&created=1");
            return;
        }

        card.setCardCode(requestedCode);
        req.setAttribute("cardErrors", errors);
        req.setAttribute("oldCard", card);
        req.setAttribute("openCreateModal", true);
        req.setAttribute("starWish", wishService.getStarWish());
        req.setAttribute("wishes", wishService.getPublicTreeWishes(PUBLIC_WISHES_LIMIT));
        req.setAttribute("demoCard", cardService.getCardByCode(DEMO_CARD_CODE));
        req.getRequestDispatcher("/WEB-INF/views/index.jsp").forward(req, resp);
    }
}
