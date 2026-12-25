#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#   
# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.hud.basic.notification

defmodule GameNotificationHud do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicHud
  def jinterfaces(), do: [GameNotificationListenerInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onEvent), do: AllBinaryEventObject
  def jparam_type(:jm_onGameNotificationEvent), do: GameNotificationEvent
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil

def jstatic_NULL_GAME_NOTIFICATION(), do: JR.static_get(__MODULE__, :NULL_GAME_NOTIFICATION, fn -> nil end)
  def jstatic_set_NULL_GAME_NOTIFICATION(value), do: JR.static_put(__MODULE__, :NULL_GAME_NOTIFICATION, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_GAME_NOTIFICATION, fn -> jstatic_set_NULL_GAME_NOTIFICATION(GameNotificationHud.jnew(JR.get(BasicHudFactory.jm_getInstance(), :TOPCENTER), JR.get(BasicHudFactory.jm_getInstance(), :HORIZONTAL), 0, JR.get(BasicColorFactory.jm_getInstance(), :RED))) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :METHOD_NAME, nil)
    JR.put(this, :lastGameNotificationEvent, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :METHOD_NAME, "onGameNotificationEvent")
        JR.rput(this, :lastGameNotificationEvent, GameNotification.jstatic_NULL_GAME_NOTIFICATION_EVENT())
    nil
  end


  def jnew(p_location, p_direction, p_bufferZone, p_basicColor) when is_integer(p_location) and is_integer(p_direction) and is_integer(p_bufferZone) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_location, p_direction, p_bufferZone, p_basicColor)
    this
  end

  def jinit(this, p_location, p_direction, p_bufferZone, p_basicColor) when is_integer(p_location) and is_integer(p_direction) and is_integer(p_bufferZone) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicHud.jinit(this, p_location, p_direction, p_bufferZone, p_basicColor)
        GameNotificationHud.jinitfields(this)
    end)
  end


  def jm_onEvent(this, p_eventObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        ForcedLogUtil.jm_log(JR.get(EventStrings.jm_getInstance(), :PERFORMANCE_MESSAGE), this)
    end)
  end


  def jm_onGameNotificationEvent(this, p_gameNotificationEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :lastGameNotificationEvent) != p_gameNotificationEvent) do
            JR.rput(this, :lastGameNotificationEvent, p_gameNotificationEvent)
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(p_gameNotificationEvent, :jm_getString, []), this, JR.get(this, :METHOD_NAME)])
        end
        JR.call(this, :jm_add, [JR.call(p_gameNotificationEvent, :jm_getString, []), JR.call(p_gameNotificationEvent, :jm_getSeconds, []), JR.call(p_gameNotificationEvent, :jm_getBasicColorP, []), JR.call(p_gameNotificationEvent, :jm_getPermanent, [])])
    end)
  end


  def jm_add(this, p_string, p_seconds, p_basicColor, p_permanent) when (is_binary(p_string) or is_nil(p_string)) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_add(this, a1, a2, a3, a4), do: JR.scall(BasicHud, :jm_add, [this, a1, a2, a3, a4])


  def jm_processTick(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


