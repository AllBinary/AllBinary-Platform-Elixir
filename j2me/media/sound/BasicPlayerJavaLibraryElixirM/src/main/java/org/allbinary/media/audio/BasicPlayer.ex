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
# package org.allbinary.media.audio

#BasicPlayerJavaLibrary
defmodule BasicPlayer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [Player, Controllable2]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getControl), do: String
  def jparam_type(:jm_addPlayerListener), do: PlayerListener
  def jparam_type(:jm_removePlayerListener), do: PlayerListener
  def jparam_type(_), do: nil

def jstatic_CONTROL_TYPE(), do: JR.static_get(__MODULE__, :CONTROL_TYPE, fn -> "ToneControl" end)
  def jstatic_set_CONTROL_TYPE(value), do: JR.static_put(__MODULE__, :CONTROL_TYPE, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :lockObject, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :listenersList, nil)
    JR.put(this, :stateP, 0)
    JR.put(this, :loopCountP, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :lockObject, JObject.jnew())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :listenersList, BasicArrayListD.jnew())
        
        
    nil
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setLoopCount, [0])
        JR.call(this, :jm_setState, [Player.jstatic_UNREALIZED()])
    end)
  end


  def jm_getContentType(this) do
    _ = this
    JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)
  end


  def jm_getControl(this, p_controlType) when (is_binary(p_controlType) or is_nil(p_controlType)) do
    _ = this
    NullControl.jnew()
  end


  def jm_getControls(this) do
    _ = this
    JR.anew(0, nil)
  end


  def jm_close(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_addPlayerListener(this, p_playerListener) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            if !JR.call(JR.get(this, :listenersList), :jm_contains, [p_playerListener]) do
                JR.call(JR.get(this, :listenersList), :jm_add, [p_playerListener])
            end
        end)
    end)
  end


  def jm_removePlayerListener(this, p_playerListener) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :listenersList), :jm_remove, [p_playerListener])
    end)
  end


  def jm_getState(this) do
    _ = this
    JR.get(this, :stateP)
  end


  def jm_setState(this, p_state) when is_integer(p_state) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            JR.put(this, :stateP, p_state)
        end)
    end)
  end


  def jm_getDuration(this) do
    _ = this
    0
  end


  def jm_getMediaTime(this) do
    _ = this
    0
  end


  def jm_deallocate(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_prefetch(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_realize(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_setLoopCount(this, p_count) when is_integer(p_count) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            JR.put(this, :loopCountP, p_count)
        end)
    end)
  end


  def jm_getLoopCount(this) do
    _ = this
    JR.get(this, :loopCountP)
  end


  def jm_setMediaTime(this, p_now) when is_integer(p_now) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            throw({:jreturn, 0})
        end)
    end)
  end


  def jm_start(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            JR.call(this, :jm_setState, [Player.jstatic_STARTED()])
        end)
    end)
  end


  def jm_stop(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            JR.call(this, :jm_setState, [Player.jstatic_PREFETCHED()])
        end)
    end)
  end


  def jm_setVolume(this, p_leftVolume, p_rightVolume) when is_integer(p_leftVolume) and is_integer(p_rightVolume) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


