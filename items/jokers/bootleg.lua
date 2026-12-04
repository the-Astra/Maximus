SMODS.Joker {
    key = 'bootleg',
    atlas = 'Jokers',
    pos = {
        x = 3,
        y = 6
    },
    rarity = 3,
    attributes = {
        'copying'
    },
    blueprint_compat = true,
    cost = 3,
    mxms_credits = {
        art = { "pinkzigzagoon" },
        code = { "theAstra" },
        idea = { "pinkzigzagoon" }
    },
    loc_vars = function(self, info_queue, card)
        if card.ability.mxms_fake_copy then
            local vars = {}
            if card.ability.mxms_fake_copy.config.center.loc_vars then
                vars = card.ability.mxms_fake_copy.config.center:loc_vars({}, card.ability.mxms_fake_copy).vars
            else
                vars = Card.generate_UIBox_ability_table({ ability = card.ability.mxms_fake_copy.ability, config = card.ability.mxms_fake_copy.config, bypass_lock = true }, true)
            end
            info_queue[#info_queue + 1] = { mxms_fake_copy = true, set = 'Joker', key = card.ability.mxms_fake_copy.key, vars = vars }
        end
        return { vars = { card.ability.mxms_fake_copy and localize({ type = 'name_text', set = 'Joker', key = card.ability.mxms_fake_copy.key }) or localize('k_none') } }
    end,
    calculate = function(self, card, context)
        if G.GAME.mxms_last_bought.card and not context.no_blueprint then
            context.blueprint = (context.blueprint and (context.blueprint + 1)) or 1
            context.blueprint_card = context.blueprint_card or card
            local bootleg_target_ret = G.GAME.mxms_last_bought.card:calculate_joker(context)
            context.blueprint = nil
            local eff_card = context.blueprint_card or card
            context.blueprint_card = nil
            if bootleg_target_ret then
                bootleg_target_ret.card = eff_card
                bootleg_target_ret.colour = G.C.YELLOW
                return bootleg_target_ret
            end
        end

        if context.buying_card and context.card ~= card and context.card.ability.set == 'Joker' then
            if card.ability.mxms_fake_copy then
                Card.remove_from_deck(card.ability.mxms_fake_copy)
            end

            card.ability.mxms_fake_copy = Maximus.fake_copy({
                fake_card = true,
                mxms_fake_copy = card,
                key = context.card.config.center_key,
                ability = copy_table(context.card.ability),
                config = {
                    center = G.P_CENTERS[context.card.config.center_key]
                }
            })

            return {
                message = localize({ type = 'name_text', set = 'Joker', key = card.ability.mxms_fake_copy.key }),
                func = function()
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                        delay = 0.7,
                        func = function()
                            Card.add_to_deck(card.ability.mxms_fake_copy)
                            card:set_cost()
                            return true;
                        end
                    }))
                end
            }
        end
    end,
    remove_from_deck = function(self, card, from_debuff)
        if card.ability.mxms_fake_copy then
            Card.remove_from_deck(card.ability.mxms_fake_copy)
        end
    end,
    calc_dollar_bonus = function(self, card)
        if card.ability.mxms_fake_copy then
            Card.calculate_dollar_bonus(card.ability.mxms_fake_copy)
        end
    end,
    load = function(self, card, table, other)
        if table.mxms_fake_copy then
            local args = table.mxms_fake_copy
            args.mxms_fake_copy = card
            args.config.center = G.P_CENTERS[args.config.center]
            table.ability.mxms_fake_copy = Maximus.fake_copy(args)
        end
    end,
    ban_list = {
        j_mxms_bootleg = true
    }
}

SMODS.JimboQuip {
    key = 'lq_bootleg',
    type = 'loss',
    extra = { center = 'j_mxms_bootleg' }
}
