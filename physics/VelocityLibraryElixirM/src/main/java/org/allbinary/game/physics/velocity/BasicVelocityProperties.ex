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

defmodule BasicVelocityProperties do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [BasicVelocityInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :velocityXBasicDecimal, nil)
    JR.put(this, :velocityYBasicDecimal, nil)
    JR.put(this, :velocityZBasicDecimal, nil)
    JR.put(this, :axisMathVectorUtil, nil)
    JR.put(this, :directionUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
        JR.rput(this, :axisMathVectorUtil, AxisMathVectorUtil.jm_getInstance())
        JR.rput(this, :directionUtil, DirectionUtil.jm_getInstance())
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
        JR.rput(this, :velocityXBasicDecimal, BasicDecimal.jnew(0))
        JR.rput(this, :velocityYBasicDecimal, BasicDecimal.jnew(0))
        JR.rput(this, :velocityZBasicDecimal, BasicDecimal.jnew(0))
    end)
  end


  def jm_zero(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :velocityXBasicDecimal), :jm_setint, [0])
        JR.call(JR.get(this, :velocityYBasicDecimal), :jm_setint, [0])
        JR.call(JR.get(this, :velocityZBasicDecimal), :jm_setint, [0])
    end)
  end


  def jm_getVelocityXBasicDecimalP(this) do
    _ = this
    JR.get(this, :velocityXBasicDecimal)
  end


  def jm_getVelocityYBasicDecimalP(this) do
    _ = this
    JR.get(this, :velocityYBasicDecimal)
  end


  def jm_getVelocityZBasicDecimalP(this) do
    _ = this
    JR.get(this, :velocityZBasicDecimal)
  end


  def jm_setVelocityWithBigDecimalAndDirection(this, p_magnitudeBasicDecimal, p_direction, p_otherDirection) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_angle = JR.call(JR.get(this, :directionUtil), :jm_getAngle, [p_direction])
        l_otherAngle = JR.call(JR.get(this, :directionUtil), :jm_getAngle, [p_otherDirection])
        JR.call(this, :jm_setVelocityWithBigDecimal, [p_magnitudeBasicDecimal, l_angle, l_otherAngle])
    end)
  end


  def jm_setVelocityWithDirection(this, p_magnitude, p_direction, p_otherDirection) when is_integer(p_magnitude) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_angle = JR.call(JR.get(this, :directionUtil), :jm_getAngle, [p_direction])
        l_otherAngle = JR.call(JR.get(this, :directionUtil), :jm_getAngle, [p_otherDirection])
        JR.call(this, :jm_setVelocity, [p_magnitude, l_angle, l_otherAngle])
    end)
  end


  def jm_addVelocityWithBigDecimalAndDirection(this, p_magnitudeBasicDecimal, p_direction, p_otherDirection) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_angle = JR.call(JR.get(this, :directionUtil), :jm_getAngle, [p_direction])
        l_otherAngle = JR.call(JR.get(this, :directionUtil), :jm_getAngle, [p_otherDirection])
        JR.call(this, :jm_addVelocityWithBigDecimal, [p_magnitudeBasicDecimal, l_angle, l_otherAngle])
    end)
  end


  def jm_addVelocityWithDirection(this, p_magnitude, p_direction, p_otherDirection) when is_integer(p_magnitude) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_angle = JR.call(JR.get(this, :directionUtil), :jm_getAngle, [p_direction])
        l_otherAngle = JR.call(JR.get(this, :directionUtil), :jm_getAngle, [p_otherDirection])
        JR.call(this, :jm_addVelocity, [p_magnitude, l_angle, l_otherAngle])
    end)
  end


  def jm_setVelocityWithBigDecimal(this, p_magnitudeBasicDecimal, p_angle, p_otherAngle) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_magnitude = JR.call(p_magnitudeBasicDecimal, :jm_getUnscaled, [])
        JR.call(this, :jm_setVelocity, [l_magnitude, p_angle, p_otherAngle])
    end)
  end


  def jm_addVelocityWithBigDecimal(this, p_magnitudeBasicDecimal, p_angle, p_otherAngle) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_magnitude = JR.call(p_magnitudeBasicDecimal, :jm_getUnscaled, [])
        JR.call(this, :jm_addVelocity, [l_magnitude, p_angle, p_otherAngle])
    end)
  end


  def jm_setVelocity(this, p_magnitude, p_angle, p_otherAngle) when is_integer(p_magnitude) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setVelocityi, [p_magnitude, JR.int32(JR.call(p_angle, :jm_getValue, [])), JR.int32(JR.call(p_otherAngle, :jm_getValue, []))])
    end)
  end


  def jm_addVelocity(this, p_magnitude, p_angle, p_otherAngle) when is_integer(p_magnitude) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_addVelocityi, [p_magnitude, JR.int32(JR.call(p_angle, :jm_getValue, [])), JR.int32(JR.call(p_otherAngle, :jm_getValue, []))])
    end)
  end


  def jm_setVelocityi(this, p_magnitude, p_angle, p_otherAngle) when is_integer(p_magnitude) and is_integer(p_angle) and is_integer(p_otherAngle) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_xVector = (JR.ldiv(JR.call(JR.get(this, :axisMathVectorUtil), :jm_calculateX, [p_magnitude, p_angle]), JR.call(JR.get(this, :velocityXBasicDecimal), :jm_getScaledFactorValue, [])))
        l_yVector = (JR.ldiv(JR.call(JR.get(this, :axisMathVectorUtil), :jm_calculateY, [p_magnitude, p_angle]), JR.call(JR.get(this, :velocityYBasicDecimal), :jm_getScaledFactorValue, [])))
        l_zVector = (JR.ldiv(JR.call(JR.get(this, :axisMathVectorUtil), :jm_calculateZ, [p_magnitude, p_otherAngle]), JR.call(JR.get(this, :velocityZBasicDecimal), :jm_getScaledFactorValue, [])))
        JR.call(JR.get(this, :velocityXBasicDecimal), :jm_setlong, [l_xVector])
        JR.call(JR.get(this, :velocityYBasicDecimal), :jm_setlong, [l_yVector])
        JR.call(JR.get(this, :velocityZBasicDecimal), :jm_setlong, [l_zVector])
    end)
  end


  def jm_addVelocityi(this, p_magnitude, p_angle, p_otherAngle) when is_integer(p_magnitude) and is_integer(p_angle) and is_integer(p_otherAngle) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_xVector = (JR.ldiv(JR.call(JR.get(this, :axisMathVectorUtil), :jm_calculateX, [p_magnitude, p_angle]), JR.call(JR.get(this, :velocityXBasicDecimal), :jm_getScaledFactorValue, [])))
        l_yVector = (JR.ldiv(JR.call(JR.get(this, :axisMathVectorUtil), :jm_calculateY, [p_magnitude, p_angle]), JR.call(JR.get(this, :velocityYBasicDecimal), :jm_getScaledFactorValue, [])))
        l_zVector = (JR.ldiv(JR.call(JR.get(this, :axisMathVectorUtil), :jm_calculateZ, [p_magnitude, p_otherAngle]), JR.call(JR.get(this, :velocityZBasicDecimal), :jm_getScaledFactorValue, [])))
        JR.call(JR.get(this, :velocityXBasicDecimal), :jm_addlong, [l_xVector])
        JR.call(JR.get(this, :velocityYBasicDecimal), :jm_addlong, [l_yVector])
        JR.call(JR.get(this, :velocityZBasicDecimal), :jm_addlong, [l_zVector])
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_commonSeps = CommonSeps.jm_getInstance()
        l_positionStrings = PositionStrings.jm_getInstance()
        l_stringBuffer = StringMaker.jnew()
        l_stringUtil = StringUtil.jm_getInstance()
        JR.call(l_stringBuffer, :jm_append, ["Velocity "])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_positionStrings, :X_LABEL)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(l_stringUtil, :jm_toString, [JR.get(this, :velocityXBasicDecimal)])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :SPACE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_positionStrings, :Y_LABEL)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(l_stringUtil, :jm_toString, [JR.get(this, :velocityYBasicDecimal)])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :SPACE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_positionStrings, :Z_LABEL)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(l_stringUtil, :jm_toString, [JR.get(this, :velocityZBasicDecimal)])])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


