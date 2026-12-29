---@meta
----------------------------------------------------------------------------------------------------
-- class definitions
----------------------------------------------------------------------------------------------------

---@class stack_combinator.Config
---@field status defines.entity_status?
---@field op stack_combinator.operations
---@field empty_unpowered boolean
---@field merge_inputs boolean
---@field non_item_signals stack_combinator.non_item_signal_type
---@field use_wagon_stacks boolean
---@field process_fluids boolean
---@field network_settings table<defines.wire_connector_id, stack_combinator.NetworkSettings>

---@class stack_combinator.NetworkSettings
---@field invert boolean
---@field enable boolean

---@class stack_combinator.Data
---@field main LuaEntity
---@field output LuaEntity
---@field tick integer
---@field config stack_combinator.Config

----------------------------------------------------------------------------------------------------
-- Storage
----------------------------------------------------------------------------------------------------

---@class (partial) FactorioStorage
---@field entity_storage stack_combinator.Storage?
storage = {}

---@class stack_combinator.Storage
---@field count integer
---@field entities table<integer, stack_combinator.Data>

----------------------------------------------------------------------------------------------------
-- Remote APIs
----------------------------------------------------------------------------------------------------

---@class (partial) LuaRemote.InterfaceMap
---@field compaktcircuit CompaktCircuitRemoteInterface
---@field PickerDollies epd.RemoteInterface

---@class CompaktCircuitAddCombinatorParams
---@field name string
---@field packed_names string[]
---@field interface_name string

---@class CompaktCircuitRemoteInterface
---@field add_combinator fun(params: CompaktCircuitAddCombinatorParams)

---@class epd.RemoteInterface
---@field dolly_moved_entity_id fun(): defines.events
---@field add_oblong_name       fun(name: string, distance: number?): boolean
---@field remove_oblong_name    fun(name: string): boolean
---@field get_oblong_names      fun(): table<string, number>
---@field add_blacklist_name    fun(name: string): boolean
---@field remove_blacklist_name fun(name: string): boolean
---@field get_blacklist_names   fun(): table<string, boolean>

---@class epd.Event: EventData
---@field player_index uint Player index
---@field moved_entity LuaEntity The entity that was moved. See 'transporter mode' note below
---@field start_pos MapPosition The start position from which the entity was moved
---@field start_direction defines.direction The start direction of the entity (since 2.5.0)
---@field start_unit_number integer? The original unit number of the entity (since 2.5.0)

