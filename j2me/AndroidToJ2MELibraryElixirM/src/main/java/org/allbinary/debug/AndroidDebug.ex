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
# package org.allbinary.debug

defmodule AndroidDebug do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [DebugInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :startTime, 0)
    JR.put(this, :running, false)
    JR.put(this, :bufferSize, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :startTime, J.Long.jstatic_MAX_VALUE())
        JR.put(this, :running, false)
        JR.put(this, :bufferSize, JR.int32(JR.int32(32 * 1024) * 1024))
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


  def jm_start(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_setStartTime(this, :os.system_time(:millisecond))
        Debug.jm_startMethodTracing("trace", JR.get(this, :bufferSize))
        __MODULE__.jm_setRunning(this, true)
    end)
  end


  def jm_stop(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :startTime, J.Long.jstatic_MAX_VALUE())
        Debug.jm_stopMethodTracing()
        __MODULE__.jm_setRunning(this, false)
    end)
  end


  def jm_getMaxTime(this) do
    _ = this
    120000
  end


  def jm_setStartTime(this, p_startTime) when is_integer(p_startTime) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :startTime, p_startTime)
    end)
  end


  def jm_getStartTime(this) do
    _ = this
    JR.get(this, :startTime)
  end


  def jm_setRunning(this, p_running) when is_boolean(p_running) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :running, p_running)
    end)
  end


  def jm_isRunning(this) do
    _ = this
    JR.get(this, :running)
  end
end


