package com.xmas.model.service;

import com.xmas.model.entity.TreeWish;

import java.util.List;
import java.util.Map;

public interface WishService {

    List<TreeWish> getPublicTreeWishes(int limit);

    TreeWish getStarWish();

    List<TreeWish> getAllPublicForAdmin();

    List<TreeWish> getAllPrivateForAdmin();

    Map<String, String> addWish(TreeWish wish, String cardCode);

    boolean deleteWish(int id);

    boolean setStarWish(int id);

    boolean clearStarWish(int id);
}
