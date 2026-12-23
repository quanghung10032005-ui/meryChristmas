package com.xmas.dao;

import com.xmas.model.entity.ChristmasCard;

public interface CardDAO {

    ChristmasCard findByCode(String cardCode);

    boolean existsByCode(String cardCode);

    boolean insert(ChristmasCard card);

    void incrementViewCount(String cardCode);

    int incrementHeartCount(String cardCode);
}
