------------------
---- MONITORS ----
------------------

-- See https://wiki.hypr.land/Configuring/Basics/Monitors/
local laptop_output = "eDP-1"
local tv_description = "LG Electronics LG TV SSCR2 0x01010101"
local tv_output = "desc:" .. tv_description

local function has_active_monitor(predicate)
    for _, monitor in ipairs(hl.get_monitors()) do
        if predicate(monitor) then
            return true
        end
    end

    return false
end

local function laptop_is_active()
    return has_active_monitor(function(monitor)
        return monitor.name == laptop_output
    end)
end

local function tv_is_active()
    return has_active_monitor(function(monitor)
        return monitor.description == tv_description
    end)
end

local function set_monitor_rule(output, disabled)
    hl.monitor({
        output   = output,
        mode     = "preferred",
        position = "auto",
        scale    = 1,
        disabled = disabled,
    })
end

local function apply_monitor_rules_now()
    hl.exec_scheduled_prop_refresh_immediately()
end

local function set_laptop_disabled(disabled)
    if laptop_is_active() == (not disabled) then
        return
    end

    set_monitor_rule(laptop_output, disabled)
    apply_monitor_rules_now()
end

local function activate_tv_profile()
    if not tv_is_active() or not laptop_is_active() then
        return
    end

    -- Keep a working output active before removing the laptop panel.
    set_monitor_rule(tv_output, false)
    apply_monitor_rules_now()

    if tv_is_active() then
        set_laptop_disabled(true)
    end
end

local function reconcile_monitor_profile()
    if tv_is_active() then
        activate_tv_profile()
    else
        set_laptop_disabled(false)
    end
end

-- Safe defaults for unknown outputs plus stable rules for this laptop and TV.
set_monitor_rule("", false)
set_monitor_rule(tv_output, false)
set_monitor_rule(laptop_output, tv_is_active())

hl.on("hyprland.start", reconcile_monitor_profile)
hl.on("config.reloaded", reconcile_monitor_profile)
hl.on("monitor.added", reconcile_monitor_profile)
hl.on("monitor.layout_changed", reconcile_monitor_profile)

hl.on("monitor.removed", function(monitor)
    if monitor.description == tv_description then
        set_laptop_disabled(false)
        return
    end

    reconcile_monitor_profile()
end)
