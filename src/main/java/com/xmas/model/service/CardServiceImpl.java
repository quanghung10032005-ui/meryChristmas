package com.xmas.model.service;

import com.xmas.dao.CardDAO;
import com.xmas.dao.CardDAOImpl;
import com.xmas.model.entity.ChristmasCard;

import java.security.SecureRandom;
import java.text.Normalizer;
import java.util.LinkedHashMap;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.regex.Pattern;

public class CardServiceImpl implements CardService {

    private static final Set<String> ALLOWED_THEMES = Set.of("nordic", "vintage");
    private static final String DEFAULT_THEME = "nordic";
    private static final Pattern CUSTOM_CODE_PATTERN = Pattern.compile("^[a-z0-9-]{3,32}$");
    private static final Pattern DIACRITICS_PATTERN = Pattern.compile("\\p{InCombiningDiacriticalMarks}+");
    private static final int MAX_CODE_LENGTH = 32;
    private static final SecureRandom RANDOM = new SecureRandom();

    private final CardDAO cardDAO;

    public CardServiceImpl() {
        this(new CardDAOImpl());
    }

    public CardServiceImpl(CardDAO cardDAO) {
        this.cardDAO = cardDAO;
    }

    @Override
    public ChristmasCard getCardByCode(String code) {
        if (code == null || code.isBlank()) {
            return null;
        }
        return cardDAO.findByCode(code.trim());
    }

    @Override
    public ChristmasCard openCard(String code) {
        if (code == null || code.isBlank()) {
            return null;
        }
        String trimmedCode = code.trim();
        ChristmasCard existing = cardDAO.findByCode(trimmedCode);
        if (existing == null) {
            return null;
        }
        cardDAO.incrementViewCount(trimmedCode);
        return cardDAO.findByCode(trimmedCode);
    }

    @Override
    public int likeCard(String code) {
        if (code == null || code.isBlank()) {
            return -1;
        }
        return cardDAO.incrementHeartCount(code.trim());
    }

    @Override
    public Map<String, String> createCard(ChristmasCard card, String requestedCode) {
        Map<String, String> errors = new LinkedHashMap<>();

        String recipientName = trimToEmpty(card.getRecipientName());
        String senderName = trimToEmpty(card.getSenderName());
        String message = trimToEmpty(card.getMessage());
        String giftVoucher = trimToNull(card.getGiftVoucher());
        String theme = trimToEmpty(card.getTheme()).toLowerCase(Locale.ROOT);

        if (recipientName.isEmpty() || recipientName.length() > 60) {
            errors.put("recipientName", "Tên người nhận phải từ 1 đến 60 ký tự.");
        }

        if (senderName.isEmpty() || senderName.length() > 60) {
            errors.put("senderName", "Tên người gửi phải từ 1 đến 60 ký tự.");
        }

        if (message.length() < 5 || message.length() > 1000) {
            errors.put("message", "Lời chúc phải từ 5 đến 1000 ký tự.");
        }

        if (giftVoucher != null && giftVoucher.length() > 150) {
            errors.put("giftVoucher", "Quà tặng/voucher không được vượt quá 150 ký tự.");
        }

        if (theme.isEmpty()) {
            theme = DEFAULT_THEME;
        } else if (!ALLOWED_THEMES.contains(theme)) {
            errors.put("theme", "Chủ đề chỉ hỗ trợ 'nordic' hoặc 'vintage'.");
        }

        String finalCode = null;
        String trimmedRequestedCode = trimToEmpty(requestedCode).toLowerCase(Locale.ROOT);
        if (!trimmedRequestedCode.isEmpty()) {
            if (!CUSTOM_CODE_PATTERN.matcher(trimmedRequestedCode).matches()) {
                errors.put("cardCode", "Mã thiệp chỉ gồm chữ thường, số và dấu '-' (3–32 ký tự).");
            } else if (cardDAO.existsByCode(trimmedRequestedCode)) {
                errors.put("cardCode", "Mã thiệp này đã tồn tại, vui lòng chọn mã khác.");
            } else {
                finalCode = trimmedRequestedCode;
            }
        }

        card.setRecipientName(recipientName);
        card.setSenderName(senderName);
        card.setMessage(message);
        card.setGiftVoucher(giftVoucher);
        card.setTheme(ALLOWED_THEMES.contains(theme) ? theme : DEFAULT_THEME);

        if (!errors.isEmpty()) {
            return errors;
        }

        if (finalCode == null) {
            finalCode = generateUniqueCode(recipientName);
        }
        card.setCardCode(finalCode);

        boolean inserted = cardDAO.insert(card);
        if (!inserted) {
            errors.put("general", "Không thể lưu thiệp vào cơ sở dữ liệu. Vui lòng thử lại.");
        }
        return errors;
    }

    private String generateUniqueCode(String recipientName) {
        String slug = slugify(recipientName);
        if (slug.isEmpty()) {
            slug = "xmas";
        }
        // Reserve 5 characters for '-' + 4 hex chars
        int maxSlugLength = MAX_CODE_LENGTH - 5;
        if (slug.length() > maxSlugLength) {
            slug = slug.substring(0, maxSlugLength).replaceAll("-+$", "");
            if (slug.isEmpty()) {
                slug = "xmas";
            }
        }

        for (int attempt = 0; attempt < 20; attempt++) {
            String suffix = String.format("%04x", RANDOM.nextInt(0x10000));
            String candidate = slug + "-" + suffix;
            if (!cardDAO.existsByCode(candidate)) {
                return candidate;
            }
        }

        // Fallback with 8 hex chars if extremely unlucky
        String fallbackSlug = slug.length() > (MAX_CODE_LENGTH - 9)
                ? slug.substring(0, MAX_CODE_LENGTH - 9).replaceAll("-+$", "")
                : slug;
        if (fallbackSlug.isEmpty()) {
            fallbackSlug = "xmas";
        }
        return fallbackSlug + "-" + String.format("%08x", RANDOM.nextInt());
    }

    private String slugify(String input) {
        if (input == null) {
            return "";
        }
        String replaced = input.replace('đ', 'd').replace('Đ', 'D');
        String normalized = Normalizer.normalize(replaced, Normalizer.Form.NFD);
        String noDiacritics = DIACRITICS_PATTERN.matcher(normalized).replaceAll("");
        return noDiacritics
                .toLowerCase(Locale.ROOT)
                .replaceAll("[^a-z0-9]+", "-")
                .replaceAll("^-+|-+$", "");
    }

    private String trimToEmpty(String value) {
        return value == null ? "" : value.trim();
    }

    private String trimToNull(String value) {
        if (value == null) {
            return null;
        }
        String trimmed = value.trim();
        return trimmed.isEmpty() ? null : trimmed;
    }
}
