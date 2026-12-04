SMODS.Joker {
    key = 'soyjoke',
    atlas = 'Jokers',
    pos = {
        x = 8,
        y = 2
    },
    rarity = 2,
    config = {
        extra = {
            gain = 0.25
        }
    },
    attributes = {
        'xmult',
        'joker',
        'space'
    },
    mxms_credits = {
        art = { "Maxiss02" },
        code = { "theAstra" },
        idea = { "Maxiss02" }
    },
    blueprint_compat = true,
    perishable_compat = false,
    cost = 8,
    loc_vars = function(self, info_queue, card)
        local stg = card.ability.extra
        return {
            vars = { G.GAME.mxms_soy_mod * stg.gain + 1, stg.gain }
        }
    end,
    calculate = function(self, card, context)
        local stg = card.ability.extra
        if context.mxms_reacquire_joker and not context.blueprint then
            return {
                message = localize('k_upgrade_ex'),
                colour = G.C.ATTENTION
            }
        end

        if context.joker_main and G.GAME.mxms_soy_mod >= 1 then
            return {
                x_mult = G.GAME.mxms_soy_mod * stg.gain + 1
            }
        end
    end
}
