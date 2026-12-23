package com.xmas.controller;

import com.xmas.model.entity.TreeWish;
import com.xmas.model.service.WishService;
import com.xmas.model.service.WishServiceImpl;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.Iterator;
import java.util.Map;

@WebServlet("/wishes")
public class WishServlet extends HttpServlet {

    private final WishService wishService = new WishServiceImpl();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");

        String isPrivateParam = req.getParameter("isPrivate");
        boolean isPrivate = "true".equalsIgnoreCase(isPrivateParam) || "1".equals(isPrivateParam);

        TreeWish wish = new TreeWish();
        wish.setAuthorName(req.getParameter("authorName"));
        wish.setWishContent(req.getParameter("wishContent"));
        wish.setOrnamentColor(req.getParameter("ornamentColor"));
        wish.setItemType(req.getParameter("itemType"));
        wish.setPrivateWish(isPrivate);
        wish.setStar(false);

        String cardCode = req.getParameter("cardCode");
        String returnTo = req.getParameter("returnTo");

        Map<String, String> errors = wishService.addWish(wish, cardCode);
        boolean isFetch = "fetch".equalsIgnoreCase(req.getHeader("X-Requested-With"));

        if (isFetch) {
            resp.setContentType("application/json; charset=UTF-8");
            try (PrintWriter out = resp.getWriter()) {
                if (!errors.isEmpty()) {
                    resp.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                    out.write(buildErrorJson(isPrivate, errors));
                } else {
                    resp.setStatus(HttpServletResponse.SC_OK);
                    out.write(buildSuccessJson(wish, isPrivate));
                }
            }
            return;
        }

        String safeTarget = sanitizeReturnTo(returnTo);
        String separator = safeTarget.contains("?") ? "&" : "?";
        String statusParam;
        if (!errors.isEmpty()) {
            statusParam = "wishError=1";
        } else {
            statusParam = isPrivate ? "wished=private" : "wished=public";
        }
        resp.sendRedirect(req.getContextPath() + safeTarget + separator + statusParam);
    }

    private String sanitizeReturnTo(String returnTo) {
        if (returnTo == null || returnTo.isBlank()) {
            return "/home";
        }
        String trimmed = returnTo.trim();
        if (!trimmed.startsWith("/") || trimmed.startsWith("//")
                || trimmed.contains("\r") || trimmed.contains("\n")) {
            return "/home";
        }
        return trimmed;
    }

    private String buildSuccessJson(TreeWish wish, boolean isPrivate) {
        String message = isPrivate
                ? "Đã gửi lời chúc riêng tới Hưng thành công!"
                : "Đã treo lời chúc lên cây thông thành công!";

        StringBuilder sb = new StringBuilder();
        sb.append("{\"success\":true,")
          .append("\"isPrivate\":").append(isPrivate).append(",")
          .append("\"message\":\"").append(escapeJson(message)).append("\"");

        if (!isPrivate) {
            sb.append(",\"wish\":{")
              .append("\"id\":").append(wish.getId()).append(",")
              .append("\"authorName\":\"").append(escapeJson(wish.getAuthorName())).append("\",")
              .append("\"wishContent\":\"").append(escapeJson(wish.getWishContent())).append("\",")
              .append("\"ornamentColor\":\"").append(escapeJson(wish.getOrnamentColor())).append("\",")
              .append("\"itemType\":\"").append(escapeJson(wish.getItemType())).append("\"")
              .append("}");
        }

        sb.append("}");
        return sb.toString();
    }

    private String buildErrorJson(boolean isPrivate, Map<String, String> errors) {
        String firstError = errors.values().iterator().next();
        StringBuilder sb = new StringBuilder();
        sb.append("{\"success\":false,")
          .append("\"isPrivate\":").append(isPrivate).append(",")
          .append("\"message\":\"").append(escapeJson(firstError)).append("\",")
          .append("\"errors\":{");

        Iterator<Map.Entry<String, String>> it = errors.entrySet().iterator();
        while (it.hasNext()) {
            Map.Entry<String, String> entry = it.next();
            sb.append("\"").append(escapeJson(entry.getKey())).append("\":\"")
              .append(escapeJson(entry.getValue())).append("\"");
            if (it.hasNext()) {
                sb.append(",");
            }
        }
        sb.append("}}");
        return sb.toString();
    }

    private String escapeJson(String input) {
        if (input == null) {
            return "";
        }
        StringBuilder sb = new StringBuilder(input.length() + 16);
        for (int i = 0; i < input.length(); i++) {
            char c = input.charAt(i);
            switch (c) {
                case '"' -> sb.append("\\\"");
                case '\\' -> sb.append("\\\\");
                case '\b' -> sb.append("\\b");
                case '\f' -> sb.append("\\f");
                case '\n' -> sb.append("\\n");
                case '\r' -> sb.append("\\r");
                case '\t' -> sb.append("\\t");
                default -> {
                    if (c < 0x20) {
                        sb.append(String.format("\\u%04x", (int) c));
                    } else {
                        sb.append(c);
                    }
                }
            }
        }
        return sb.toString();
    }
}
