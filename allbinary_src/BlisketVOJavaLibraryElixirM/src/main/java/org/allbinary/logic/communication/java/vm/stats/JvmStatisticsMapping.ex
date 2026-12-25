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

defmodule JvmStatisticsMapping do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JvmStatistics
  def jinterfaces(), do: [TableMappingInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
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
        JvmStatistics.jinit(this)
        JvmStatisticsMapping.jinitfields(this)
    end)
  end


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_hashMap, :jm_put, [JvmStatisticsData.jstatic_FREE_MEMORY_BYTES(), JR.call(this, :jm_getFreeMemoryBytesString, [])])
        JR.call(l_hashMap, :jm_put, [JvmStatisticsData.jstatic_FREE_MEMORY_KILOBYTES(), JR.call(this, :jm_getFreeMemoryKilobytesString, [])])
        JR.call(l_hashMap, :jm_put, [JvmStatisticsData.jstatic_FREE_MEMORY_MEGABYTES(), JR.call(this, :jm_getFreeMemoryMegabytesString, [])])
        JR.call(l_hashMap, :jm_put, [JvmStatisticsData.jstatic_MAX_MEMORY_BYTES(), JR.call(this, :jm_getMaxMemoryBytesString, [])])
        JR.call(l_hashMap, :jm_put, [JvmStatisticsData.jstatic_MAX_MEMORY_KILOBYTES(), JR.call(this, :jm_getMaxMemoryKilobytesString, [])])
        JR.call(l_hashMap, :jm_put, [JvmStatisticsData.jstatic_MAX_MEMORY_MEGABYTES(), JR.call(this, :jm_getMaxMemoryMegabytesString, [])])
        JR.call(l_hashMap, :jm_put, [JvmStatisticsData.jstatic_NUMBER_OF_THREADS(), JR.call(this, :jm_getNumberOfThreadsString, [])])
        JR.call(l_hashMap, :jm_put, [JvmStatisticsData.jstatic_TOTAL_MEMORY_BYTES(), JR.call(this, :jm_getTotalMemoryBytesString, [])])
        JR.call(l_hashMap, :jm_put, [JvmStatisticsData.jstatic_TOTAL_MEMORY_KILOBYTES(), JR.call(this, :jm_getTotalMemoryKilobytesString, [])])
        JR.call(l_hashMap, :jm_put, [JvmStatisticsData.jstatic_TOTAL_MEMORY_MEGABYTES(), JR.call(this, :jm_getTotalMemoryMegabytesString, [])])
        throw({:jreturn, l_hashMap})
    end)
  end


  def jm_getKey(this) do
    _ = this
    JvmStatisticsData.jstatic_NAME()
  end


  def jm_toVector(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_vector = BasicArrayListD.jnew()
        JR.call(l_vector, :jm_add, [JR.call(this, :jm_getFreeMemoryBytesString, [])])
        JR.call(l_vector, :jm_add, [JR.call(this, :jm_getFreeMemoryKilobytesString, [])])
        JR.call(l_vector, :jm_add, [JR.call(this, :jm_getFreeMemoryMegabytesString, [])])
        JR.call(l_vector, :jm_add, [JR.call(this, :jm_getMaxMemoryBytesString, [])])
        JR.call(l_vector, :jm_add, [JR.call(this, :jm_getMaxMemoryKilobytesString, [])])
        JR.call(l_vector, :jm_add, [JR.call(this, :jm_getMaxMemoryMegabytesString, [])])
        JR.call(l_vector, :jm_add, [JR.call(this, :jm_getNumberOfThreadsString, [])])
        JR.call(l_vector, :jm_add, [JR.call(this, :jm_getTotalMemoryBytesString, [])])
        JR.call(l_vector, :jm_add, [JR.call(this, :jm_getTotalMemoryKilobytesString, [])])
        JR.call(l_vector, :jm_add, [JR.call(this, :jm_getTotalMemoryMegabytesString, [])])
        throw({:jreturn, l_vector})
    end)
  end
end


