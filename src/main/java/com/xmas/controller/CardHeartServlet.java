package com.xmas.controller;

import com.xmas.model.service.CardService;
import com.xmas.model.service.CardServiceImpl;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/card/heart")
public class CardHeartServlet extends HttpServlet {

    private final CardService cardService = new CardServiceImpl();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setContentType("application/json; charset=UTF-8");

        String code = req.getParameter("code");
        int heartCount = cardService.likeCard(code);

        try (PrintWriter out = resp.getWriter()) {
            if (heartCount < 0) {
                resp.setStatus(HttpServletResponse.SC_NOT_FOUND);
                out.write("{\"error\":\"not_found\"}");
            } else {
                resp.setStatus(HttpServletResponse.SC_OK);
                out.write("{\"heartCount\":" + heartCount + "}");
            }
        }
    }
}
