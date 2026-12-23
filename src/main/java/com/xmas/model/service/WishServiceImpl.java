package com.xmas.model.service;

import com.xmas.dao.CardDAO;
import com.xmas.dao.CardDAOImpl;
import com.xmas.dao.WishDAO;
import com.xmas.dao.WishDAOImpl;
import com.xmas.model.entity.ChristmasCard;
import com.xmas.model.entity.TreeWish;

import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.regex.Pattern;

public class WishServiceImpl implements WishService {

    private static final String DEFAULT_ORNAMENT_COLOR = "#F5C563";
    private static final String DEFAULT_ITEM_TYPE = "bauble";
    private static final Set<String> ALLOWED_ITEM_TYPES = Set.of(
            "bauble", "gift", "bell", "candy", "stocking"
    );
    private static final Pattern HEX_COLOR_PATTERN = Pattern.compile("^#[0-9A-Fa-f]{6}$");

    private final WishDAO wishDAO;
    private final CardDAO cardDAO;

    public WishServiceImpl() {
        this(new WishDAOImpl(), new CardDAOImpl());
    }

    public WishServiceImpl(WishDAO wishDAO, CardDAO cardDAO) {
        this.wishDAO = wishDAO;
        this.cardDAO = cardDAO;
    }

    @Override
    public List<TreeWish> getPublicTreeWishes(int limit) {
        int safeLimit = limit > 0 ? limit : 20;
        return wishDAO.findPublicTreeWishes(safeLimit);
    }

    @Override
    public TreeWish getStarWish() {
        return wishDAO.findStarWish();
    }

    @Override
    public List<TreeWish> getAllPublicForAdmin() {
        return wishDAO.findAllPublicForAdmin();
    }

    @Override
    public List<TreeWish> getAllPrivateForAdmin() {
        return wishDAO.findAllPrivateForAdmin();
    }

    @Override
    public Map<String, String> addWish(TreeWish wish, String cardCode) {
        Map<String, String> errors = new LinkedHashMap<>();

        String authorName = wish.getAuthorName() == null ? "" : wish.getAuthorName().trim();
        String wishContent = wish.getWishContent() == null ? "" : wish.getWishContent().trim();
        String ornamentColor = wish.getOrnamentColor() == null ? "" : wish.getOrnamentColor().trim();
        String itemType = wish.getItemType() == null ? "" : wish.getItemType().trim().toLowerCase(Locale.ROOT);

        if (authorName.isEmpty() || authorName.length() > 60) {
            errors.put("authorName", "Tên người gửi lời chúc phải từ 1 đến 60 ký tự.");
        }

        if (wishContent.length() < 3 || wishContent.length() > 250) {
            errors.put("wishContent", "Nội dung lời chúc phải từ 3 đến 250 ký tự.");
        }

        if (ornamentColor.isEmpty()) {
            ornamentColor = DEFAULT_ORNAMENT_COLOR;
        } else if (!HEX_COLOR_PATTERN.matcher(ornamentColor).matches()) {
            errors.put("ornamentColor", "Màu vật phẩm không hợp lệ (định dạng #RRGGBB).");
        }

        if (!ALLOWED_ITEM_TYPES.contains(itemType)) {
            itemType = DEFAULT_ITEM_TYPE;
        }

        // Strict privacy rule: a private wish can NEVER be marked as the public tree star
        boolean requestAsStar = !wish.isPrivateWish() && wish.isStar();
        if (wish.isPrivateWish()) {
            wish.setStar(false);
        }

        wish.setAuthorName(authorName);
        wish.setWishContent(wishContent);
        wish.setOrnamentColor(HEX_COLOR_PATTERN.matcher(ornamentColor).matches()
                ? ornamentColor
                : DEFAULT_ORNAMENT_COLOR);
        wish.setItemType(itemType);

        if (!errors.isEmpty()) {
            return errors;
        }

        Integer resolvedCardId = null;
        if (cardCode != null && !cardCode.isBlank()) {
            ChristmasCard card = cardDAO.findByCode(cardCode.trim());
            if (card != null) {
                resolvedCardId = card.getId();
            }
        }
        wish.setCardId(resolvedCardId);

        // Insert with star=false first; if requested as star, promote transactionally so only 1 star exists
        wish.setStar(false);
        boolean inserted = wishDAO.insert(wish);
        if (!inserted) {
            errors.put("general", "Không thể lưu lời chúc vào cơ sở dữ liệu. Vui lòng thử lại.");
            return errors;
        }

        if (requestAsStar && wish.getId() > 0) {
            boolean promoted = wishDAO.setStarWish(wish.getId());
            wish.setStar(promoted);
        }
        return errors;
    }

    @Override
    public boolean deleteWish(int id) {
        if (id <= 0) {
            return false;
        }
        return wishDAO.deleteById(id);
    }

    @Override
    public boolean setStarWish(int id) {
        if (id <= 0) {
            return false;
        }
        return wishDAO.setStarWish(id);
    }

    @Override
    public boolean clearStarWish(int id) {
        if (id <= 0) {
            return false;
        }
        return wishDAO.clearStarWish(id);
    }
}
