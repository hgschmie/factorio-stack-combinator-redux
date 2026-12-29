------------------------------------------------------------------------
-- data phase 3
------------------------------------------------------------------------

---@namespace data

This, Framework = require('lib.init')()

local const = require('lib.constants')
local tools = require('framework.tools')

if Framework.settings:startup_setting(const.settings_names.migrate_stacos) then
    if not data.raw['arithmetic-combinator'][const.migration.name] then
        ---@type ArithmeticCombinatorPrototype
        local migration = assert(tools.copy(data.raw['arithmetic-combinator'][const.stack_combinator_name]))
        migration.name = const.migration.name
        -- Keep legacy entities in blueprints until the runtime migration can replace them.
        migration.placeable_by = { item = const.stack_combinator_name, count = 1 }
        data:extend { migration }
    end
end

Framework.post_data_final_fixes_stage()
