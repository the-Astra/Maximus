SMODS.Consumable {
    key = 'virgo',
    set = 'Horoscope',
    atlas = 'Consumables',
    pos = {
        x = 5,
        y = 1
    },
    mxms_credits = {
        art = { "Maxiss02" },
        code = { "theAstra" },
        idea = { "Maxiss02" }
    },
    attributes = {
        'generation',
        'tag'
    },
    cost = 4,
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_TAGS['tag_mxms_maiden']
        local ceiling = G.GAME.blind and to_big(G.GAME.blind.chips) * 1.25 or 0
        return { vars = { ceiling } }
    end,
    calculate = function(self, card, context)
        if context.end_of_round and not context.individual and not context.repetition then
            if to_big(G.GAME.blind.chips) / to_big(G.GAME.chips) >= to_big(0.75) then
                Maximus.horoscope_succeed(card)
            else
                Maximus.horoscope_fail(card)
            end
        end
    end,
    succeed = function(self, card)
        SMODS.create_tag({key = 'tag_mxms_maiden'})
    end,
    can_use = function(self, card) return false end,
    can_succeed = function(self, card) return true end
}
