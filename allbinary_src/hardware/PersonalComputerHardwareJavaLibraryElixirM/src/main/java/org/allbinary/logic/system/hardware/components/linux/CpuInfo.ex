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
# package org.allbinary.logic.system.hardware.components.linux

defmodule CpuInfo do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_PROCESSOR(), do: JR.static_get(__MODULE__, :PROCESSOR, fn -> nil end)
  def jstatic_set_PROCESSOR(value), do: JR.static_put(__MODULE__, :PROCESSOR, value)
def jstatic_VENDORID(), do: JR.static_get(__MODULE__, :VENDORID, fn -> nil end)
  def jstatic_set_VENDORID(value), do: JR.static_put(__MODULE__, :VENDORID, value)
def jstatic_CPUFAMILY(), do: JR.static_get(__MODULE__, :CPUFAMILY, fn -> nil end)
  def jstatic_set_CPUFAMILY(value), do: JR.static_put(__MODULE__, :CPUFAMILY, value)
def jstatic_MODEL(), do: JR.static_get(__MODULE__, :MODEL, fn -> nil end)
  def jstatic_set_MODEL(value), do: JR.static_put(__MODULE__, :MODEL, value)
def jstatic_MODELNAME(), do: JR.static_get(__MODULE__, :MODELNAME, fn -> nil end)
  def jstatic_set_MODELNAME(value), do: JR.static_put(__MODULE__, :MODELNAME, value)
def jstatic_STEPPING(), do: JR.static_get(__MODULE__, :STEPPING, fn -> nil end)
  def jstatic_set_STEPPING(value), do: JR.static_put(__MODULE__, :STEPPING, value)
def jstatic_CPUMHZ(), do: JR.static_get(__MODULE__, :CPUMHZ, fn -> nil end)
  def jstatic_set_CPUMHZ(value), do: JR.static_put(__MODULE__, :CPUMHZ, value)
def jstatic_CACHESIZE(), do: JR.static_get(__MODULE__, :CACHESIZE, fn -> nil end)
  def jstatic_set_CACHESIZE(value), do: JR.static_put(__MODULE__, :CACHESIZE, value)
def jstatic_FDIVBUG(), do: JR.static_get(__MODULE__, :FDIVBUG, fn -> nil end)
  def jstatic_set_FDIVBUG(value), do: JR.static_put(__MODULE__, :FDIVBUG, value)
def jstatic_HLTBUG(), do: JR.static_get(__MODULE__, :HLTBUG, fn -> nil end)
  def jstatic_set_HLTBUG(value), do: JR.static_put(__MODULE__, :HLTBUG, value)
def jstatic_F00FBUG(), do: JR.static_get(__MODULE__, :F00FBUG, fn -> nil end)
  def jstatic_set_F00FBUG(value), do: JR.static_put(__MODULE__, :F00FBUG, value)
def jstatic_COMABUG(), do: JR.static_get(__MODULE__, :COMABUG, fn -> nil end)
  def jstatic_set_COMABUG(value), do: JR.static_put(__MODULE__, :COMABUG, value)
def jstatic_FPU(), do: JR.static_get(__MODULE__, :FPU, fn -> nil end)
  def jstatic_set_FPU(value), do: JR.static_put(__MODULE__, :FPU, value)
def jstatic_FPUEXCEPTION(), do: JR.static_get(__MODULE__, :FPUEXCEPTION, fn -> nil end)
  def jstatic_set_FPUEXCEPTION(value), do: JR.static_put(__MODULE__, :FPUEXCEPTION, value)
def jstatic_CPUIDLEVEL(), do: JR.static_get(__MODULE__, :CPUIDLEVEL, fn -> nil end)
  def jstatic_set_CPUIDLEVEL(value), do: JR.static_put(__MODULE__, :CPUIDLEVEL, value)
def jstatic_WP(), do: JR.static_get(__MODULE__, :WP, fn -> nil end)
  def jstatic_set_WP(value), do: JR.static_put(__MODULE__, :WP, value)
def jstatic_FLAGS(), do: JR.static_get(__MODULE__, :FLAGS, fn -> nil end)
  def jstatic_set_FLAGS(value), do: JR.static_put(__MODULE__, :FLAGS, value)
def jstatic_BOGOMIPS(), do: JR.static_get(__MODULE__, :BOGOMIPS, fn -> nil end)
  def jstatic_set_BOGOMIPS(value), do: JR.static_put(__MODULE__, :BOGOMIPS, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :PROCESSOR, fn -> jstatic_set_PROCESSOR(CpuInfo.jnew("processor")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :VENDORID, fn -> jstatic_set_VENDORID(CpuInfo.jnew("vendor_id")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :CPUFAMILY, fn -> jstatic_set_CPUFAMILY(CpuInfo.jnew("cpu family")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :MODEL, fn -> jstatic_set_MODEL(CpuInfo.jnew("model")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :MODELNAME, fn -> jstatic_set_MODELNAME(CpuInfo.jnew("model name")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :STEPPING, fn -> jstatic_set_STEPPING(CpuInfo.jnew("stepping")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :CPUMHZ, fn -> jstatic_set_CPUMHZ(CpuInfo.jnew("cpu MHz")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :CACHESIZE, fn -> jstatic_set_CACHESIZE(CpuInfo.jnew("cache size")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :FDIVBUG, fn -> jstatic_set_FDIVBUG(CpuInfo.jnew("fdiv_bug")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :HLTBUG, fn -> jstatic_set_HLTBUG(CpuInfo.jnew("hlt_bug")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :F00FBUG, fn -> jstatic_set_F00FBUG(CpuInfo.jnew("f00f_bug")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :COMABUG, fn -> jstatic_set_COMABUG(CpuInfo.jnew("coma_bug")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :FPU, fn -> jstatic_set_FPU(CpuInfo.jnew("fpu")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :FPUEXCEPTION, fn -> jstatic_set_FPUEXCEPTION(CpuInfo.jnew("fpu_exception")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :CPUIDLEVEL, fn -> jstatic_set_CPUIDLEVEL(CpuInfo.jnew("cache size")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :WP, fn -> jstatic_set_WP(CpuInfo.jnew("yes")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :FLAGS, fn -> jstatic_set_FLAGS(CpuInfo.jnew("flags")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :BOGOMIPS, fn -> jstatic_set_BOGOMIPS(CpuInfo.jnew("bogomips")) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :name, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_name) when (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name)
    this
  end

  def jinit(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :name, p_name)
    end)
  end


  def jm_toString(this) do
    _ = this
    JR.get(this, :name)
  end
end


