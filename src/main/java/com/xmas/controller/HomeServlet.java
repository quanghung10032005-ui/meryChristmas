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
import java.util.List;

@WebServlet(urlPatterns = {"", "/home"})
public class HomeServlet extends HttpServlet {

    private static final String DEMO_CARD_CODE = "demo-xmas";
    private static final int PUBLIC_WISHES_LIMIT = 20;

    private final CardService cardService = new CardServiceImpl();
    private final WishService wishService = new WishServiceImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        TreeWish starWish = wishService.getStarWish();
        List<TreeWish> wishes = wishService.getPublicTreeWishes(PUBLIC_WISHES_LIMIT);
        ChristmasCard demoCard = cardService.getCardByCode(DEMO_CARD_CODE);

        req.setAttribute("starWish", starWish);
        req.setAttribute("wishes", wishes);
        req.setAttribute("demoCard", demoCard);
        req.getRequestDispatcher("/WEB-INF/views/index.jsp").forward(req, resp);
    }
}
