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
# package org.allbinary.logic.math.vector

defmodule AxisMathVectorUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(AxisMathVectorUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :noDecimalTrigTable, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :noDecimalTrigTable, NoDecimalTrigTable.jm_getInstance())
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


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    AxisMathVectorUtil.jstatic_instance()
  end


  def jm_calculateX(this, p_magnitude, p_angle) when is_integer(p_magnitude) and is_integer(p_angle) do
    _ = this
    div(JR.int64(p_magnitude * JR.call(JR.get(this, :noDecimalTrigTable), :jm_cos, [p_angle])), 10)
  end


  def jm_calculateY(this, p_magnitude, p_angle) when is_integer(p_magnitude) and is_integer(p_angle) do
    _ = this
    div(JR.int64(p_magnitude * JR.call(JR.get(this, :noDecimalTrigTable), :jm_sin, [p_angle])), 10)
  end


  def jm_calculateZ(this, p_magnitude, p_otherAngle) when is_integer(p_magnitude) and is_integer(p_otherAngle) do
    _ = this
    div(JR.int64(p_magnitude * JR.call(JR.get(this, :noDecimalTrigTable), :jm_sin, [p_otherAngle])), 10)
  end
end


