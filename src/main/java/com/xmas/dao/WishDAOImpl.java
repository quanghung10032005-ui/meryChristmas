package com.xmas.dao;

import com.xmas.model.entity.TreeWish;
import com.xmas.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Types;
import java.util.ArrayList;
import java.util.List;

public class WishDAOImpl implements WishDAO {

    private static final String BASE_SELECT =
            "SELECT id, card_id, author_name, wish_content, ornament_color, "
                    + "item_type, is_star, is_private, created_at FROM tree_wishes ";

    @Override
    public List<TreeWish> findPublicTreeWishes(int limit) {
        String sql = BASE_SELECT + "WHERE is_private = 0 AND is_star = 0 ORDER BY id DESC LIMIT ?";
        List<TreeWish> wishes = new ArrayList<>();

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, limit);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    wishes.add(mapRow(rs));
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error fetching public tree wishes", e);
        }
        return wishes;
    }

    @Override
    public TreeWish findStarWish() {
        String sql = BASE_SELECT + "WHERE is_private = 0 AND is_star = 1 ORDER BY id DESC LIMIT 1";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {
                return mapRow(rs);
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error fetching star wish", e);
        }
        return null;
    }

    @Override
    public List<TreeWish> findAllPublicForAdmin() {
        String sql = BASE_SELECT + "WHERE is_private = 0 ORDER BY is_star DESC, id DESC";
        List<TreeWish> wishes = new ArrayList<>();

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                wishes.add(mapRow(rs));
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error fetching public wishes for admin", e);
        }
        return wishes;
    }

    @Override
    public List<TreeWish> findAllPrivateForAdmin() {
        String sql = BASE_SELECT + "WHERE is_private = 1 ORDER BY id DESC";
        List<TreeWish> wishes = new ArrayList<>();

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                wishes.add(mapRow(rs));
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error fetching private wishes for admin", e);
        }
        return wishes;
    }

    @Override
    public boolean insert(TreeWish wish) {
        String sql = "INSERT INTO tree_wishes "
                + "(card_id, author_name, wish_content, ornament_color, item_type, is_star, is_private) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            if (wish.getCardId() == null) {
                ps.setNull(1, Types.INTEGER);
            } else {
                ps.setInt(1, wish.getCardId());
            }
            ps.setString(2, wish.getAuthorName());
            ps.setString(3, wish.getWishContent());
            ps.setString(4, wish.getOrnamentColor());
            ps.setString(5, wish.getItemType());
            ps.setBoolean(6, !wish.isPrivateWish() && wish.isStar());
            ps.setBoolean(7, wish.isPrivateWish());

            int affected = ps.executeUpdate();
            if (affected > 0) {
                try (ResultSet keys = ps.getGeneratedKeys()) {
                    if (keys.next()) {
                        wish.setId(keys.getInt(1));
                    }
                }
                return true;
            }
            return false;
        } catch (SQLException e) {
            throw new RuntimeException("Error inserting TreeWish", e);
        }
    }

    @Override
    public boolean deleteById(int id) {
        String sql = "DELETE FROM tree_wishes WHERE id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            throw new RuntimeException("Error deleting TreeWish id=" + id, e);
        }
    }

    @Override
    public boolean setStarWish(int id) {
        String checkSql = "SELECT is_private FROM tree_wishes WHERE id = ? FOR UPDATE";
        String clearAllSql = "UPDATE tree_wishes SET is_star = 0 WHERE is_star = 1";
        String setOneSql = "UPDATE tree_wishes SET is_star = 1 WHERE id = ? AND is_private = 0";

        try (Connection conn = DBConnection.getConnection()) {
            boolean originalAutoCommit = conn.getAutoCommit();
            conn.setAutoCommit(false);
            try {
                try (PreparedStatement checkPs = conn.prepareStatement(checkSql)) {
                    checkPs.setInt(1, id);
                    try (ResultSet rs = checkPs.executeQuery()) {
                        if (!rs.next() || rs.getBoolean("is_private")) {
                            conn.rollback();
                            return false;
                        }
                    }
                }

                try (PreparedStatement clearPs = conn.prepareStatement(clearAllSql)) {
                    clearPs.executeUpdate();
                }

                int updated;
                try (PreparedStatement setPs = conn.prepareStatement(setOneSql)) {
                    setPs.setInt(1, id);
                    updated = setPs.executeUpdate();
                }

                if (updated > 0) {
                    conn.commit();
                    return true;
                } else {
                    conn.rollback();
                    return false;
                }
            } catch (SQLException ex) {
                try {
                    conn.rollback();
                } catch (SQLException rollbackEx) {
                    ex.addSuppressed(rollbackEx);
                }
                throw ex;
            } finally {
                try {
                    conn.setAutoCommit(originalAutoCommit);
                } catch (SQLException ignored) {
                    // Connection is closing via try-with-resources
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error setting star wish id=" + id, e);
        }
    }

    @Override
    public boolean clearStarWish(int id) {
        String sql = "UPDATE tree_wishes SET is_star = 0 WHERE id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            throw new RuntimeException("Error clearing star wish id=" + id, e);
        }
    }

    private TreeWish mapRow(ResultSet rs) throws SQLException {
        TreeWish wish = new TreeWish();
        wish.setId(rs.getInt("id"));
        Object cardIdObj = rs.getObject("card_id");
        wish.setCardId(cardIdObj != null ? ((Number) cardIdObj).intValue() : null);
        wish.setAuthorName(rs.getString("author_name"));
        wish.setWishContent(rs.getString("wish_content"));
        wish.setOrnamentColor(rs.getString("ornament_color"));
        String itemType = rs.getString("item_type");
        wish.setItemType((itemType == null || itemType.isBlank()) ? "bauble" : itemType);
        wish.setStar(rs.getBoolean("is_star"));
        wish.setPrivateWish(rs.getBoolean("is_private"));
        wish.setCreatedAt(rs.getTimestamp("created_at"));
        return wish;
    }
}
