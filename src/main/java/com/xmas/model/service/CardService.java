package com.xmas.model.service;

import com.xmas.model.entity.ChristmasCard;

import java.util.Map;

public interface CardService {

    ChristmasCard getCardByCode(String code);

    ChristmasCard openCard(String code);

    int likeCard(String code);

    Map<String, String> createCard(ChristmasCard card, String requestedCode);
}
