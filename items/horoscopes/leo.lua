SMODS.Consumable {
    key = 'leo',
    set = 'Horoscope',
    atlas = 'Consumables',
    pos = {
        x = 4,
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
        info_queue[#info_queue + 1] = G.P_TAGS['tag_mxms_lion']
    end,
    calculate = function(self, card, context)
        if context.end_of_round and not context.individual and not context.repetition then
            Maximus.horoscope_succeed(card)
        end
        if context.before and G.GAME.current_round.hands_played > 0 then
            Maximus.horoscope_fail(card)
        end
    end,
    succeed = function(self, card)
        SMODS.create_tag({key = 'tag_mxms_lion'})
    end,
    can_use = function(self, card) return false end,
    can_succeed = function(self, card) return true end
}
