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

defmodule JvmStatisticsData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_JVM_STATISTICS(), do: "JVM_STATISTICS_"
  def jstatic_set_JVM_STATISTICS(value), do: JR.static_put(__MODULE__, :JVM_STATISTICS, value)
def jstatic_NAME(), do: JR.static_get(__MODULE__, :NAME, fn -> nil end)
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)
def jstatic_TOTAL_MEMORY_BYTES(), do: JR.static_get(__MODULE__, :TOTAL_MEMORY_BYTES, fn -> nil end)
  def jstatic_set_TOTAL_MEMORY_BYTES(value), do: JR.static_put(__MODULE__, :TOTAL_MEMORY_BYTES, value)
def jstatic_TOTAL_MEMORY_KILOBYTES(), do: JR.static_get(__MODULE__, :TOTAL_MEMORY_KILOBYTES, fn -> nil end)
  def jstatic_set_TOTAL_MEMORY_KILOBYTES(value), do: JR.static_put(__MODULE__, :TOTAL_MEMORY_KILOBYTES, value)
def jstatic_TOTAL_MEMORY_MEGABYTES(), do: JR.static_get(__MODULE__, :TOTAL_MEMORY_MEGABYTES, fn -> nil end)
  def jstatic_set_TOTAL_MEMORY_MEGABYTES(value), do: JR.static_put(__MODULE__, :TOTAL_MEMORY_MEGABYTES, value)
def jstatic_FREE_MEMORY_BYTES(), do: JR.static_get(__MODULE__, :FREE_MEMORY_BYTES, fn -> nil end)
  def jstatic_set_FREE_MEMORY_BYTES(value), do: JR.static_put(__MODULE__, :FREE_MEMORY_BYTES, value)
def jstatic_FREE_MEMORY_KILOBYTES(), do: JR.static_get(__MODULE__, :FREE_MEMORY_KILOBYTES, fn -> nil end)
  def jstatic_set_FREE_MEMORY_KILOBYTES(value), do: JR.static_put(__MODULE__, :FREE_MEMORY_KILOBYTES, value)
def jstatic_FREE_MEMORY_MEGABYTES(), do: JR.static_get(__MODULE__, :FREE_MEMORY_MEGABYTES, fn -> nil end)
  def jstatic_set_FREE_MEMORY_MEGABYTES(value), do: JR.static_put(__MODULE__, :FREE_MEMORY_MEGABYTES, value)
def jstatic_MAX_MEMORY_BYTES(), do: JR.static_get(__MODULE__, :MAX_MEMORY_BYTES, fn -> nil end)
  def jstatic_set_MAX_MEMORY_BYTES(value), do: JR.static_put(__MODULE__, :MAX_MEMORY_BYTES, value)
def jstatic_MAX_MEMORY_KILOBYTES(), do: JR.static_get(__MODULE__, :MAX_MEMORY_KILOBYTES, fn -> nil end)
  def jstatic_set_MAX_MEMORY_KILOBYTES(value), do: JR.static_put(__MODULE__, :MAX_MEMORY_KILOBYTES, value)
def jstatic_MAX_MEMORY_MEGABYTES(), do: JR.static_get(__MODULE__, :MAX_MEMORY_MEGABYTES, fn -> nil end)
  def jstatic_set_MAX_MEMORY_MEGABYTES(value), do: JR.static_put(__MODULE__, :MAX_MEMORY_MEGABYTES, value)
def jstatic_NUMBER_OF_THREADS(), do: JR.static_get(__MODULE__, :NUMBER_OF_THREADS, fn -> nil end)
  def jstatic_set_NUMBER_OF_THREADS(value), do: JR.static_put(__MODULE__, :NUMBER_OF_THREADS, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NAME, fn -> jstatic_set_NAME(JR.str(JvmStatisticsData.jstatic_JVM_STATISTICS()) <> "NAME") end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :TOTAL_MEMORY_BYTES, fn -> jstatic_set_TOTAL_MEMORY_BYTES(JR.str(JvmStatisticsData.jstatic_JVM_STATISTICS()) <> "TOTAL_MEMORY_BYTES") end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :TOTAL_MEMORY_KILOBYTES, fn -> jstatic_set_TOTAL_MEMORY_KILOBYTES(JR.str(JvmStatisticsData.jstatic_JVM_STATISTICS()) <> "TOTAL_MEMORY_KILOBYTES") end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :TOTAL_MEMORY_MEGABYTES, fn -> jstatic_set_TOTAL_MEMORY_MEGABYTES(JR.str(JvmStatisticsData.jstatic_JVM_STATISTICS()) <> "TOTAL_MEMORY_MEGABYTES") end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :FREE_MEMORY_BYTES, fn -> jstatic_set_FREE_MEMORY_BYTES(JR.str(JvmStatisticsData.jstatic_JVM_STATISTICS()) <> "FREE_MEMORY_BYTES") end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :FREE_MEMORY_KILOBYTES, fn -> jstatic_set_FREE_MEMORY_KILOBYTES(JR.str(JvmStatisticsData.jstatic_JVM_STATISTICS()) <> "FREE_MEMORY_KILOBYTES") end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :FREE_MEMORY_MEGABYTES, fn -> jstatic_set_FREE_MEMORY_MEGABYTES(JR.str(JvmStatisticsData.jstatic_JVM_STATISTICS()) <> "FREE_MEMORY_MEGABYTES") end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :MAX_MEMORY_BYTES, fn -> jstatic_set_MAX_MEMORY_BYTES(JR.str(JvmStatisticsData.jstatic_JVM_STATISTICS()) <> "MAX_MEMORY_BYTES") end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :MAX_MEMORY_KILOBYTES, fn -> jstatic_set_MAX_MEMORY_KILOBYTES(JR.str(JvmStatisticsData.jstatic_JVM_STATISTICS()) <> "MAX_MEMORY_KILOBYTES") end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :MAX_MEMORY_MEGABYTES, fn -> jstatic_set_MAX_MEMORY_MEGABYTES(JR.str(JvmStatisticsData.jstatic_JVM_STATISTICS()) <> "MAX_MEMORY_MEGABYTES") end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NUMBER_OF_THREADS, fn -> jstatic_set_NUMBER_OF_THREADS(JR.str(JvmStatisticsData.jstatic_JVM_STATISTICS()) <> "NUMBER_OF_THREADS") end)
    end)
    nil
  end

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
        JObject.jinit(this)
        JvmStatisticsData.jinitfields(this)
    end)
  end
end


