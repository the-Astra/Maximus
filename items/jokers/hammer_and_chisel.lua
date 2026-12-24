---@diagnostic disable: duplicate-set-field
SMODS.Joker {
    key = 'hammer_and_chisel',
    atlas = 'Jokers',
    pos = {
        x = 6,
        y = 2
    },
    rarity = 3,
    attributes = {
        'passive',
        'enhancements'
    },
    mxms_credits = {
        art = { "Maxiss02" },
        code = { "theAstra" },
        idea = { "Maxiss02" }
    },
    blueprint_compat = false,
    cost = 6,
    enhancement_gate = 'm_stone',
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_stone
    end
}

SMODS.JimboQuip {
    key = 'wq_hammer_and_chisel',
    type = 'win',
    extra = { center = 'j_mxms_hammer_and_chisel' }
}