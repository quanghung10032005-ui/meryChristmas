package com.xmas.controller;

import com.xmas.model.entity.TreeWish;
import com.xmas.model.service.WishService;
import com.xmas.model.service.WishServiceImpl;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;
import java.util.Map;

@WebServlet("/admin")
public class AdminServlet extends HttpServlet {

    private final WishService wishService = new WishServiceImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        if (!isAuthenticated(req)) {
            resp.sendRedirect(req.getContextPath() + "/admin/login");
            return;
        }

        resp.setHeader("Cache-Control", "no-store, no-cache, must-revalidate");
        resp.setHeader("Pragma", "no-cache");

        List<TreeWish> publicWishes = wishService.getAllPublicForAdmin();
        List<TreeWish> privateWishes = wishService.getAllPrivateForAdmin();
        TreeWish starWish = wishService.getStarWish();

        req.setAttribute("publicWishes", publicWishes);
        req.setAttribute("privateWishes", privateWishes);
        req.setAttribute("starWish", starWish);
        req.getRequestDispatcher("/WEB-INF/views/admin/dashboard.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        if (!isAuthenticated(req)) {
            resp.sendRedirect(req.getContextPath() + "/admin/login");
            return;
        }

        req.setCharacterEncoding("UTF-8");

        String action = req.getParameter("action");
        String tab = req.getParameter("tab");
        String anchor = "private".equalsIgnoreCase(tab) ? "#private-tab" : "";
        String msg;

        if ("add".equals(action)) {
            TreeWish wish = new TreeWish();
            wish.setAuthorName(req.getParameter("authorName"));
            wish.setWishContent(req.getParameter("wishContent"));
            wish.setOrnamentColor(req.getParameter("ornamentColor"));
            wish.setItemType(req.getParameter("itemType"));

            String isPrivateParam = req.getParameter("isPrivate");
            boolean isPrivate = "true".equalsIgnoreCase(isPrivateParam)
                    || "1".equals(isPrivateParam)
                    || "on".equalsIgnoreCase(isPrivateParam);
            wish.setPrivateWish(isPrivate);

            String setAsStarParam = req.getParameter("setAsStar");
            boolean setAsStar = "true".equalsIgnoreCase(setAsStarParam)
                    || "1".equals(setAsStarParam)
                    || "on".equalsIgnoreCase(setAsStarParam);
            wish.setStar(!isPrivate && setAsStar);

            Map<String, String> errors = wishService.addWish(wish, null);
            msg = errors.isEmpty() ? "added" : "add_error";
            if (isPrivate) {
                anchor = "#private-tab";
            }
        } else if ("delete".equals(action)) {
            int id = parseId(req.getParameter("id"));
            msg = (id > 0 && wishService.deleteWish(id)) ? "deleted" : "error";
        } else if ("setStar".equals(action)) {
            int id = parseId(req.getParameter("id"));
            msg = (id > 0 && wishService.setStarWish(id)) ? "star_set" : "star_error";
        } else if ("clearStar".equals(action)) {
            int id = parseId(req.getParameter("id"));
            msg = (id > 0 && wishService.clearStarWish(id)) ? "star_cleared" : "error";
        } else {
            msg = "invalid_action";
        }

        resp.sendRedirect(req.getContextPath() + "/admin?msg=" + msg + anchor);
    }

    private boolean isAuthenticated(HttpServletRequest req) {
        HttpSession session = req.getSession(false);
        return session != null && Boolean.TRUE.equals(session.getAttribute("isAdmin"));
    }

    private int parseId(String rawId) {
        if (rawId == null || rawId.isBlank()) {
            return -1;
        }
        try {
            return Integer.parseInt(rawId.trim());
        } catch (NumberFormatException e) {
            return -1;
        }
    }
}
