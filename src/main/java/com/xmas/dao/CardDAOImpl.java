package com.xmas.dao;

import com.xmas.model.entity.ChristmasCard;
import com.xmas.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Types;

public class CardDAOImpl implements CardDAO {

    @Override
    public ChristmasCard findByCode(String cardCode) {
        String sql = "SELECT id, card_code, recipient_name, sender_name, message, theme, "
                + "gift_voucher, heart_count, view_count, created_at "
                + "FROM christmas_cards WHERE card_code = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, cardCode);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapRow(rs);
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error finding ChristmasCard by code: " + cardCode, e);
        }
        return null;
    }

    @Override
    public boolean existsByCode(String cardCode) {
        String sql = "SELECT 1 FROM christmas_cards WHERE card_code = ? LIMIT 1";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, cardCode);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error checking existence of card_code: " + cardCode, e);
        }
    }

    @Override
    public boolean insert(ChristmasCard card) {
        String sql = "INSERT INTO christmas_cards "
                + "(card_code, recipient_name, sender_name, message, theme, gift_voucher) "
                + "VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            ps.setString(1, card.getCardCode());
            ps.setString(2, card.getRecipientName());
            ps.setString(3, card.getSenderName());
            ps.setString(4, card.getMessage());
            ps.setString(5, card.getTheme());
            if (card.getGiftVoucher() == null || card.getGiftVoucher().isBlank()) {
                ps.setNull(6, Types.VARCHAR);
            } else {
                ps.setString(6, card.getGiftVoucher());
            }

            int affected = ps.executeUpdate();
            if (affected > 0) {
                try (ResultSet keys = ps.getGeneratedKeys()) {
                    if (keys.next()) {
                        card.setId(keys.getInt(1));
                    }
                }
                return true;
            }
            return false;
        } catch (SQLException e) {
            throw new RuntimeException("Error inserting ChristmasCard: " + card.getCardCode(), e);
        }
    }

    @Override
    public void incrementViewCount(String cardCode) {
        String sql = "UPDATE christmas_cards SET view_count = view_count + 1 WHERE card_code = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, cardCode);
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Error incrementing view_count for card: " + cardCode, e);
        }
    }

    @Override
    public int incrementHeartCount(String cardCode) {
        String updateSql = "UPDATE christmas_cards SET heart_count = heart_count + 1 WHERE card_code = ?";
        String selectSql = "SELECT heart_count FROM christmas_cards WHERE card_code = ?";

        try (Connection conn = DBConnection.getConnection()) {
            try (PreparedStatement updatePs = conn.prepareStatement(updateSql)) {
                updatePs.setString(1, cardCode);
                int updated = updatePs.executeUpdate();
                if (updated == 0) {
                    return -1;
                }
            }

            try (PreparedStatement selectPs = conn.prepareStatement(selectSql)) {
                selectPs.setString(1, cardCode);
                try (ResultSet rs = selectPs.executeQuery()) {
                    if (rs.next()) {
                        return rs.getInt("heart_count");
                    }
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error incrementing heart_count for card: " + cardCode, e);
        }
        return -1;
    }

    private ChristmasCard mapRow(ResultSet rs) throws SQLException {
        ChristmasCard card = new ChristmasCard();
        card.setId(rs.getInt("id"));
        card.setCardCode(rs.getString("card_code"));
        card.setRecipientName(rs.getString("recipient_name"));
        card.setSenderName(rs.getString("sender_name"));
        card.setMessage(rs.getString("message"));
        card.setTheme(rs.getString("theme"));
        card.setGiftVoucher(rs.getString("gift_voucher"));
        card.setHeartCount(rs.getInt("heart_count"));
        card.setViewCount(rs.getInt("view_count"));
        card.setCreatedAt(rs.getTimestamp("created_at"));
        return card;
    }
}
