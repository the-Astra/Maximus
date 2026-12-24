SMODS.Consumable {
    key = 'aries',
    set = 'Horoscope',
    atlas = 'Consumables',
    pos = {
        x = 0,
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
        info_queue[#info_queue + 1] = G.P_TAGS['tag_mxms_ram']
    end,
    calculate = function(self, card, context)
        if (context.joker_main or context.debuffed_hand) and G.GAME.blind.triggered then
            Maximus.horoscope_succeed(card)
        end
        if context.end_of_round and not context.individual and not context.repetition and G.GAME.blind.boss then
            Maximus.horoscope_fail(card)
        end
    end,
    succeed = function(self, card)
        SMODS.create_tag({key = 'tag_mxms_ram'})
    end,
    can_use = function(self, card) return false end,
    can_succeed = function(self, card) return true end
}
