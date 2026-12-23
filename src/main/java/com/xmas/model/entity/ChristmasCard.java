package com.xmas.model.entity;

import java.sql.Timestamp;

public class ChristmasCard {

    private int id;
    private String cardCode;
    private String recipientName;
    private String senderName;
    private String message;
    private String theme;
    private String giftVoucher;
    private int heartCount;
    private int viewCount;
    private Timestamp createdAt;

    public ChristmasCard() {
    }

    public ChristmasCard(int id, String cardCode, String recipientName, String senderName,
                         String message, String theme, String giftVoucher,
                         int heartCount, int viewCount, Timestamp createdAt) {
        this.id = id;
        this.cardCode = cardCode;
        this.recipientName = recipientName;
        this.senderName = senderName;
        this.message = message;
        this.theme = theme;
        this.giftVoucher = giftVoucher;
        this.heartCount = heartCount;
        this.viewCount = viewCount;
        this.createdAt = createdAt;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getCardCode() {
        return cardCode;
    }

    public void setCardCode(String cardCode) {
        this.cardCode = cardCode;
    }

    public String getRecipientName() {
        return recipientName;
    }

    public void setRecipientName(String recipientName) {
        this.recipientName = recipientName;
    }

    public String getSenderName() {
        return senderName;
    }

    public void setSenderName(String senderName) {
        this.senderName = senderName;
    }

    public String getMessage() {
        return message;
    }

    public void setMessage(String message) {
        this.message = message;
    }

    public String getTheme() {
        return theme;
    }

    public void setTheme(String theme) {
        this.theme = theme;
    }

    public String getGiftVoucher() {
        return giftVoucher;
    }

    public void setGiftVoucher(String giftVoucher) {
        this.giftVoucher = giftVoucher;
    }

    public int getHeartCount() {
        return heartCount;
    }

    public void setHeartCount(int heartCount) {
        this.heartCount = heartCount;
    }

    public int getViewCount() {
        return viewCount;
    }

    public void setViewCount(int viewCount) {
        this.viewCount = viewCount;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }
}
