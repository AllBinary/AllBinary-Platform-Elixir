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
# package org.allbinary.logic.communication.java.vm.stats

defmodule JvmStatistics do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :runtime, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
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
        JR.rput(this, :runtime, J.Runtime.jm_getRuntime())
    end)
  end


  def jm_getFreeMemoryBytes(this) do
    _ = this
    JR.call(JR.get(this, :runtime), :jm_freeMemory, [])
  end


  def jm_getFreeMemoryKilobytes(this) do
    _ = this
    div(JR.call(this, :jm_getFreeMemoryBytes, []), 1024)
  end


  def jm_getFreeMemoryMegabytes(this) do
    _ = this
    div(JR.call(this, :jm_getFreeMemoryKilobytes, []), 1024)
  end


  def jm_getMaxMemoryBytes(this) do
    _ = this
    JR.call(JR.get(this, :runtime), :jm_maxMemory, [])
  end


  def jm_getMaxMemoryKilobytes(this) do
    _ = this
    div(JR.call(this, :jm_getMaxMemoryBytes, []), 1024)
  end


  def jm_getMaxMemoryMegabytes(this) do
    _ = this
    div(JR.call(this, :jm_getMaxMemoryKilobytes, []), 1024)
  end


  def jm_getTotalMemoryBytes(this) do
    _ = this
    JR.call(JR.get(this, :runtime), :jm_totalMemory, [])
  end


  def jm_getTotalMemoryKilobytes(this) do
    _ = this
    div(JR.call(this, :jm_getTotalMemoryBytes, []), 1024)
  end


  def jm_getTotalMemoryMegabytes(this) do
    _ = this
    div(JR.call(this, :jm_getTotalMemoryKilobytes, []), 1024)
  end


  def jm_getFreeMemoryBytesLong(this) do
    _ = this
    JR.call(this, :jm_getFreeMemoryBytes, [])
  end


  def jm_getFreeMemoryKilobytesLong(this) do
    _ = this
    JR.call(this, :jm_getFreeMemoryKilobytes, [])
  end


  def jm_getFreeMemoryMegabytesLong(this) do
    _ = this
    JR.call(this, :jm_getFreeMemoryMegabytes, [])
  end


  def jm_getMaxMemoryBytesLong(this) do
    _ = this
    JR.call(this, :jm_getMaxMemoryBytes, [])
  end


  def jm_getMaxMemoryKilobytesLong(this) do
    _ = this
    JR.call(this, :jm_getMaxMemoryKilobytes, [])
  end


  def jm_getMaxMemoryMegabytesLong(this) do
    _ = this
    JR.call(this, :jm_getMaxMemoryMegabytes, [])
  end


  def jm_getTotalMemoryBytesLong(this) do
    _ = this
    JR.call(this, :jm_getTotalMemoryBytes, [])
  end


  def jm_getTotalMemoryKilobytesLong(this) do
    _ = this
    JR.call(this, :jm_getTotalMemoryKilobytes, [])
  end


  def jm_getTotalMemoryMegabytesLong(this) do
    _ = this
    JR.call(this, :jm_getTotalMemoryMegabytes, [])
  end


  def jm_getFreeMemoryBytesString(this) do
    _ = this
    JR.call(JR.call(this, :jm_getFreeMemoryBytesLong, []), :jm_toString, [])
  end


  def jm_getFreeMemoryKilobytesString(this) do
    _ = this
    JR.call(JR.call(this, :jm_getFreeMemoryKilobytesLong, []), :jm_toString, [])
  end


  def jm_getFreeMemoryMegabytesString(this) do
    _ = this
    JR.call(JR.call(this, :jm_getFreeMemoryMegabytesLong, []), :jm_toString, [])
  end


  def jm_getMaxMemoryBytesString(this) do
    _ = this
    JR.call(JR.call(this, :jm_getMaxMemoryBytesLong, []), :jm_toString, [])
  end


  def jm_getMaxMemoryKilobytesString(this) do
    _ = this
    JR.call(JR.call(this, :jm_getMaxMemoryKilobytesLong, []), :jm_toString, [])
  end


  def jm_getMaxMemoryMegabytesString(this) do
    _ = this
    JR.call(JR.call(this, :jm_getMaxMemoryMegabytesLong, []), :jm_toString, [])
  end


  def jm_getTotalMemoryBytesString(this) do
    _ = this
    JR.call(JR.call(this, :jm_getTotalMemoryBytesLong, []), :jm_toString, [])
  end


  def jm_getTotalMemoryKilobytesString(this) do
    _ = this
    JR.call(JR.call(this, :jm_getTotalMemoryKilobytesLong, []), :jm_toString, [])
  end


  def jm_getTotalMemoryMegabytesString(this) do
    _ = this
    JR.call(JR.call(this, :jm_getTotalMemoryMegabytesLong, []), :jm_toString, [])
  end


  def jm_getNumberOfThreads(this) do
    _ = this
    J.Thread.jm_activeCount()
  end


  def jm_getNumberOfThreadsLong(this) do
    _ = this
    JR.call(this, :jm_getNumberOfThreads, [])
  end


  def jm_getNumberOfThreadsString(this) do
    _ = this
    JR.call(JR.call(this, :jm_getNumberOfThreadsLong, []), :jm_toString, [])
  end


  def jm_collectGarbage(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :runtime), :jm_gc, [])
    end)
  end
end


