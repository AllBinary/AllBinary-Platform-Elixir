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
# package org.allbinary.game.physics.velocity

defmodule DragVelocityBehavior do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: VelocityBehaviorBase
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(DragVelocityBehavior.jnew()) end)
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

  def jinit(this) do
    VelocityBehaviorBase.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_reduce(this, p_velocityProperties, p_nominator, p_denominator) when is_integer(p_nominator) and is_integer(p_denominator) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (JR.call(JR.call(p_velocityProperties, :jm_getVelocityXBasicDecimalP, []), :jm_getUnscaled, []) != 0) do
            JR.lset(f, :basicDecimal, JR.call(p_velocityProperties, :jm_getVelocityXBasicDecimalP, []))
            JR.call(JR.lget(f, :basicDecimal), :jm_multiplyint, [p_nominator])
            JR.call(JR.lget(f, :basicDecimal), :jm_divideint, [p_denominator])
        end
        if (JR.call(JR.call(p_velocityProperties, :jm_getVelocityYBasicDecimalP, []), :jm_getUnscaled, []) != 0) do
            JR.lset(f, :basicDecimal, JR.call(p_velocityProperties, :jm_getVelocityYBasicDecimalP, []))
            JR.call(JR.lget(f, :basicDecimal), :jm_multiplyint, [p_nominator])
            JR.call(JR.lget(f, :basicDecimal), :jm_divideint, [p_denominator])
        end
    end)
  end

  def jm_reduce(this, a1, a2, a3), do: JR.scall(VelocityBehaviorBase, :jm_reduce, [this, a1, a2, a3])


  def jm_reduceX(this, p_velocityProperties, p_nominator, p_denominator) when is_integer(p_nominator) and is_integer(p_denominator) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_basicDecimal = JR.call(p_velocityProperties, :jm_getVelocityXBasicDecimalP, [])
        if (JR.call(l_basicDecimal, :jm_getUnscaled, []) != 0) do
            JR.call(l_basicDecimal, :jm_multiplyint, [p_nominator])
            JR.call(l_basicDecimal, :jm_divideint, [p_denominator])
        end
    end)
  end

  def jm_reduceX(this, a1, a2, a3), do: JR.scall(VelocityBehaviorBase, :jm_reduceX, [this, a1, a2, a3])


  def jm_reduceY(this, p_velocityProperties, p_nominator, p_denominator) when is_integer(p_nominator) and is_integer(p_denominator) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(JR.call(p_velocityProperties, :jm_getVelocityYBasicDecimalP, []), :jm_getUnscaled, []) != 0) do
            l_basicDecimal = JR.call(p_velocityProperties, :jm_getVelocityYBasicDecimalP, [])
            JR.call(l_basicDecimal, :jm_multiplyint, [p_nominator])
            JR.call(l_basicDecimal, :jm_divideint, [p_denominator])
        end
    end)
  end

  def jm_reduceY(this, a1, a2, a3), do: JR.scall(VelocityBehaviorBase, :jm_reduceY, [this, a1, a2, a3])
end


