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

defmodule GameNotification do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NULL_GAME_NOTIFICATION_EVENT(), do: JR.static_get(__MODULE__, :NULL_GAME_NOTIFICATION_EVENT, fn -> nil end)
  def jstatic_set_NULL_GAME_NOTIFICATION_EVENT(value), do: JR.static_put(__MODULE__, :NULL_GAME_NOTIFICATION_EVENT, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_GAME_NOTIFICATION_EVENT, fn -> jstatic_set_NULL_GAME_NOTIFICATION_EVENT(GameNotificationEvent.jnew(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), 0, JR.get(BasicColorFactory.jm_getInstance(), :RED), JR.get(BooleanFactory.jm_getInstance(), :FALSE))) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :stringList, nil)
    JR.put(this, :timeList, nil)
    JR.put(this, :colorList, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :stringList, BasicArrayListD.jnew())
        JR.rput(this, :timeList, BasicArrayListD.jnew())
        JR.rput(this, :colorList, BasicArrayListD.jnew())
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_add(this, p_string, p_seconds, p_basicColor) when (is_binary(p_string) or is_nil(p_string)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :stringList), :jm_contains, [p_string]) do
            JR.call(JR.get(this, :stringList), :jm_add, [p_string])
            JR.call(JR.get(this, :timeList), :jm_add, [p_seconds])
            JR.call(JR.get(this, :colorList), :jm_add, [p_basicColor])
        end
    end)
  end


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :stringList), :jm_clear, [])
        JR.call(JR.get(this, :timeList), :jm_clear, [])
        JR.call(JR.get(this, :colorList), :jm_clear, [])
    end)
  end


  def jm_getSize(this) do
    _ = this
    JR.call(JR.get(this, :stringList), :jm_size, [])
  end
end


