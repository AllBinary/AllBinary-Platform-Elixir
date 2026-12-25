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

defmodule YAxisMathVector do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: MathVector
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


  def jnew(p_magnitudeBasicDecimal, p_direction) when is_integer(p_direction) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_magnitudeBasicDecimal, p_direction)
    this
  end

  def jinit(this, p_magnitudeBasicDecimal, p_direction) when is_integer(p_direction) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        MathVector.jinit(this, p_magnitudeBasicDecimal, p_direction)
        YAxisMathVector.jinitfields(this)
        __MODULE__.jm_calculate(this)
    end)
  end


  def jm_getResult(this) do
    _ = this
    JR.get(this, :resultBasicDecimal)
  end


  def jm_calculate(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_result = YAxisMathVectorUtil.jm_calculate(JR.call(JR.call(this, :jm_getMagnitude, []), :jm_getUnscaled, []), JR.call(this, :jm_getDirection, []))
        JR.rput(this, :resultBasicDecimal, BasicDecimal.jnew(l_result))
    end)
  end
end


