package com.xmas.model.entity;

import java.sql.Timestamp;

public class TreeWish {

    private int id;
    private Integer cardId;
    private String authorName;
    private String wishContent;
    private String ornamentColor;
    private String itemType = "bauble";
    private boolean star;
    private boolean privateWish;
    private Timestamp createdAt;

    public TreeWish() {
    }

    public TreeWish(int id, Integer cardId, String authorName, String wishContent,
                    String ornamentColor, Timestamp createdAt) {
        this(id, cardId, authorName, wishContent, ornamentColor, "bauble", false, false, createdAt);
    }

    public TreeWish(int id, Integer cardId, String authorName, String wishContent,
                    String ornamentColor, String itemType, boolean star, boolean privateWish,
                    Timestamp createdAt) {
        this.id = id;
        this.cardId = cardId;
        this.authorName = authorName;
        this.wishContent = wishContent;
        this.ornamentColor = ornamentColor;
        this.itemType = itemType;
        this.star = star;
        this.privateWish = privateWish;
        this.createdAt = createdAt;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public Integer getCardId() {
        return cardId;
    }

    public void setCardId(Integer cardId) {
        this.cardId = cardId;
    }

    public String getAuthorName() {
        return authorName;
    }

    public void setAuthorName(String authorName) {
        this.authorName = authorName;
    }

    public String getWishContent() {
        return wishContent;
    }

    public void setWishContent(String wishContent) {
        this.wishContent = wishContent;
    }

    public String getOrnamentColor() {
        return ornamentColor;
    }

    public void setOrnamentColor(String ornamentColor) {
        this.ornamentColor = ornamentColor;
    }

    public String getItemType() {
        return itemType;
    }

    public void setItemType(String itemType) {
        this.itemType = itemType;
    }

    public boolean isStar() {
        return star;
    }

    public void setStar(boolean star) {
        this.star = star;
    }

    public boolean isPrivateWish() {
        return privateWish;
    }

    public void setPrivateWish(boolean privateWish) {
        this.privateWish = privateWish;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }
}
