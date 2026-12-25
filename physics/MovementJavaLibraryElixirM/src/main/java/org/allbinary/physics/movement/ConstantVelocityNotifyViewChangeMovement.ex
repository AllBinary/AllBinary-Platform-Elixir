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
# package org.allbinary.physics.movement

defmodule ConstantVelocityNotifyViewChangeMovement do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Movement
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_process), do: AllBinaryGameLayer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :basicVelocityProperties, nil)
    JR.put(this, :speedBasicDecimal, nil)
    JR.put(this, :axisMathVectorUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        JR.rput(this, :axisMathVectorUtil, AxisMathVectorUtil.jm_getInstance())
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
      Movement.jinit(this)
      jinitfields(this)
        JR.rput(this, :speedBasicDecimal, BasicDecimal.jstatic_ZERO_BIGDECIMAL())
        JR.rput(this, :basicVelocityProperties, BasicVelocityProperties.jnew())
    end)
  end


  def jm_init(this, p_speedBasicDecimal, p_angle, p_otherAngle) when is_integer(p_angle) and is_integer(p_otherAngle) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :speedBasicDecimal, p_speedBasicDecimal)
        l_angleFactory = AngleFactory.jm_getInstance()
        JR.call(JR.get(this, :basicVelocityProperties), :jm_setVelocityWithBigDecimal, [p_speedBasicDecimal, JR.call(l_angleFactory, :jm_getAt, [p_angle]), JR.call(l_angleFactory, :jm_getAt, [p_otherAngle])])
    end)
  end

  def jm_init(this, a1, a2, a3), do: JR.scall(Movement, :jm_init, [this, a1, a2, a3])


  def jm_moveOutsideRadius(this, p_layer, p_radius, p_angle, p_otherAngle) when is_integer(p_radius) and is_integer(p_angle) and is_integer(p_otherAngle) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_scaleFactorValue = JR.call(JR.get(this, :speedBasicDecimal), :jm_getScaledFactorValue, [])
        l_xVector = JR.int32((JR.ldiv(JR.call(JR.get(this, :axisMathVectorUtil), :jm_calculateX, [p_radius, p_angle]), l_scaleFactorValue)))
        l_yVector = JR.int32((JR.ldiv(JR.call(JR.get(this, :axisMathVectorUtil), :jm_calculateY, [p_radius, p_angle]), l_scaleFactorValue)))
        l_zVector = JR.int32((JR.ldiv(JR.call(JR.get(this, :axisMathVectorUtil), :jm_calculateZ, [p_radius, p_otherAngle]), l_scaleFactorValue)))
        JR.call(p_layer, :jm_moveDXYZ, [l_xVector, l_yVector, l_zVector])
    end)
  end

  def jm_moveOutsideRadius(this, a1, a2, a3, a4), do: JR.scall(Movement, :jm_moveOutsideRadius, [this, a1, a2, a3, a4])


  def jm_process(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_x = JR.call(JR.call(JR.get(this, :basicVelocityProperties), :jm_getVelocityXBasicDecimalP, []), :jm_getScaled, [])
        l_y = JR.call(JR.call(JR.get(this, :basicVelocityProperties), :jm_getVelocityYBasicDecimalP, []), :jm_getScaled, [])
        l_z = JR.call(JR.call(JR.get(this, :basicVelocityProperties), :jm_getVelocityZBasicDecimalP, []), :jm_getScaled, [])
        JR.call(p_layer, :jm_moveDXYZ, [l_x, l_y, l_z])
        if (((l_x != 0) || (l_y != 0)) || (l_z != 0)) do
            JR.call(p_layer, :jm_onViewPositionChangeEvent, [])
        end
    end)
  end


  def jm_stop(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :basicVelocityProperties), :jm_zero, [])
    end)
  end
end


