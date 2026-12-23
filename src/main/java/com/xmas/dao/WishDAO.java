package com.xmas.dao;

import com.xmas.model.entity.TreeWish;

import java.util.List;

public interface WishDAO {

    List<TreeWish> findPublicTreeWishes(int limit);

    TreeWish findStarWish();

    List<TreeWish> findAllPublicForAdmin();

    List<TreeWish> findAllPrivateForAdmin();

    boolean insert(TreeWish wish);

    boolean deleteById(int id);

    boolean setStarWish(int id);

    boolean clearStarWish(int id);
}
