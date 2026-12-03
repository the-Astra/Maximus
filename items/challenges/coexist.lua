SMODS.Challenge {
    key = 'coexist',
    rules = {
        custom = {
            { id = 'mxms_coexist' },
            { id = 'mxms_coexist2' },
        }
    },
    jokers = {
        { id = 'j_mxms_zombie' },
    },
    deck = {
        type = 'Challenge Deck'
    },
    calculate = function(self, context)
        if (context.selling_card and context.card.config.center_key == 'j_mxms_zombie')
            or (context.card_added and context.card.config.center_key == 'j_mxms_zombie')
            or (context.setting_ability and context.new == 'j_mxms_zombie')
            or (context.joker_type_destroyed and context.card.config.center_key == 'j_mxms_zombie') then
            G.E_MANAGER:add_event(Event({
                func = function()
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            local no_zombies = true
                            local all_zombies = true
                            for _, v in pairs(G.jokers.cards) do
                                if not v.getting_sliced then
                                    if v.config.center_key == 'j_mxms_zombie' then
                                        no_zombies = false
                                    else
                                        all_zombies = false
                                    end
                                end
                            end
                            if no_zombies or all_zombies and #G.jokers.cards == G.jokers.config.card_limit then
                                Maximus.force_game_over()
                            end
                            return true;
                        end
                    }))
                    return true;
                end
            }))
        end
    end
}
