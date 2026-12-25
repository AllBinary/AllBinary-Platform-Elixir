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
# package org.allbinary.input

defmodule AllBinarySensor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [AllBinarySensorListener]
  def jstatic_method?(:jm_setMax, 1), do: true
  def jstatic_method?(:jm_getMax, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NULL_ALLBINARY_SENSOR(), do: JR.static_get(__MODULE__, :NULL_ALLBINARY_SENSOR, fn -> nil end)
  def jstatic_set_NULL_ALLBINARY_SENSOR(value), do: JR.static_put(__MODULE__, :NULL_ALLBINARY_SENSOR, value)
def jstatic_max(), do: JR.static_get(__MODULE__, :max, fn -> 100 end)
  def jstatic_set_max(value), do: JR.static_put(__MODULE__, :max, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_ALLBINARY_SENSOR, fn -> jstatic_set_NULL_ALLBINARY_SENSOR(AllBinarySensor.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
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
        nil
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_setMax(p_max) when is_integer(p_max) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        AllBinarySensor.jstatic_set_max(p_max)
    end)
  end


  def jm_getMax() do
    JR.class_init(__MODULE__)
    AllBinarySensor.jstatic_max()
  end


  def jm_getId(this) do
    _ = this
    AllBinarySensor.jm_getMax()
  end


  def jm_shutdown(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "shutdown"])
    end)
  end


  def jm_onSensorChange(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        ForcedLogUtil.jm_log(JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED), this)
    end)
  end
end


