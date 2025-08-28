
-- Tarots
SMODS.Consumable {
    key = 'twins',
    loc_txt ={
      name = "The Twins",
      text = {
        "Enhance {C:attention}2{}",
        "selected cards to",
        "{C:attention}twin cards{}"}
            },
    set = 'Tarot',
    discovered = false, 
    atlas = "neuroCons",
    pos = { x = 0, y = 0 },
    config = { max_highlighted = 2, mod_conv = 'm_twin' },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS[card.ability.mod_conv]
        return { vars = { card.ability.max_highlighted, localize { type = 'name_text', set = 'Enhanced', key = card.ability.mod_conv } } }
    end}
SMODS.Consumable {
    key = 'donation',
    loc_txt ={
      name = "The Bit",
      text = {
        "Enhance {C:attention}1{}",
        "selected card to",
        "{C:attention}donation card{}"}
            },
    set = 'Tarot',
    discovered = false, 
    atlas = "neuroCons",
    pos = { x = 1, y = 0 },
    config = { max_highlighted = 1, mod_conv = 'm_dono' },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS[card.ability.mod_conv]
        return { vars = { card.ability.max_highlighted, localize { type = 'name_text', set = 'Enhanced', key = card.ability.mod_conv } } }
    end}
SMODS.Consumable {
    key = 'blood_set',
    loc_txt ={
      name = "The Offering",
      text = {
        "Enhance {C:attention}1{}",
        "selected card to",
        "{C:attention}Bloody card{}"}
            },
    set = 'Tarot',
    discovered = false, 
    atlas = "neuroCons",
    pos = { x = 1, y = 0 },
    config = { max_highlighted = 1, mod_conv = 'm_blood' },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS[card.ability.mod_conv]
        return { vars = { card.ability.max_highlighted, localize { type = 'name_text', set = 'Enhanced', key = card.ability.mod_conv } } }
    end}
-- Spectrals
SMODS.Consumable {
    key = 'shomimi_set_seal',
    loc_txt = {
      name = "Mitosis",
      text = {
        "Add a {C:attention}shoomimi seal",
        "to {C:attention}1{} selected",
        "card in hand"}},
    atlas = "neuroCons",
    pos = {x = 6, y = 0},
    set = 'Spectral',
    discovered = false,
    unlocked = true,
    config = { extra = { seal = 'shoomiminion_seal' }, max_highlighted = 1 },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_SEALS[card.ability.extra.seal]
        return { vars = { card.ability.max_highlighted } }
    end,
    use = function(self, card, area, copier)
        local conv_card = G.hand.highlighted[1]
        G.E_MANAGER:add_event(Event({
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))

        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.1,
            func = function()
                conv_card:set_seal(card.ability.extra.seal, nil, true)
                return true
            end
        }))

        delay(0.5)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.2,
            func = function()
                G.hand:unhighlight_all()
                return true
            end
        }))
    end,
}
SMODS.Consumable {
    key = 'osu_set_seal',
    loc_txt = {
      name = "Rhythm",
      text = {
        "Add a {C:attention}Osu! seal",
        "to {C:attention}#1#{} selected",
        "cards in hand"}},
    atlas = "neuroCons",
    pos = {x = 7, y = 0},
    set = 'Spectral',
    discovered = false,
    unlocked = true,
    config = { extra = { seal = 'osu_seal' }, max_highlighted = 2 },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_SEALS[card.ability.extra.seal]
        return { vars = { card.ability.max_highlighted } }
    end,
    use = function(self, card, area, copier)
    for i = 1, #G.hand.highlighted do
        local conv_card = G.hand.highlighted[i]
        G.E_MANAGER:add_event(Event({
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))

        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.1,
            func = function()
                conv_card:set_seal(card.ability.extra.seal, nil, true)
                return true
            end
        }))

        delay(0.5)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.2,
            func = function()
                G.hand:unhighlight_all()
                return true
            end
        }))
    end
    end,
}
