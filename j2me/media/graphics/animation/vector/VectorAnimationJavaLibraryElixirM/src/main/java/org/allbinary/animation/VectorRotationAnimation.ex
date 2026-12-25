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
# package org.allbinary.animation

defmodule VectorRotationAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: VectorBaseRotationAnimation
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setFrameByDirection), do: Direction
  def jparam_type(:jm_setFrameToAngle), do: Angle
  def jparam_type(:jm_adjustFrameToAngle), do: Angle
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


  def jnew(p_currentPoints, p_basicColor, p_animationBehavior) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_currentPoints, p_basicColor, p_animationBehavior)
    this
  end

  def jinit(this, p_currentPoints, p_basicColor, p_animationBehavior) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        VectorBaseRotationAnimation.jinit(this, AngleInfo.jm_getInstance(JR.int16((JR.idiv(JR.int32(JR.get(AngleFactory.jm_getInstance(), :TOTAL_ANGLE)), JR.alength(p_currentPoints))))), p_currentPoints, p_basicColor, p_animationBehavior)
        VectorRotationAnimation.jinitfields(this)
        JR.call(JR.get(this, :angleInfo), :jm_adjustAngle, [JR.call(this, :jm_getFrame, [])])
    end)
  end


  def jm_setFrameByDirection(this, p_direction) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_angle = JR.call(JR.get(this, :directionUtil), :jm_getFrameAngle, [p_direction])
        JR.call(this, :jm_adjustFrameToAngle, [l_angle])
    end)
  end


  def jm_setFrameToAngle(this, p_angle) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_adjustFrameToAngle, [p_angle])
    end)
  end


  def jm_setFrame(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(VectorBaseRotationAnimation, :jm_setFrame, [this, p_index])
        JR.call(JR.get(this, :angleInfo), :jm_adjustAngle, [JR.call(this, :jm_getFrame, [])])
    end)
  end

  def jm_setFrame(this, a1), do: JR.scall(VectorBaseRotationAnimation, :jm_setFrame, [this, a1])


  def jm_adjustFrame(this, p_newAngle) when is_integer(p_newAngle) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setFrame, [JR.call(JR.get(this, :frameUtil), :jm_getFrameForAngle, [p_newAngle, JR.int32(JR.call(JR.call(JR.get(this, :angleInfo), :jm_getAngleIncrementInfo, []), :jm_getAngleIncrement, []))])])
    end)
  end

  def jm_adjustFrame(this, a1), do: JR.scall(VectorBaseRotationAnimation, :jm_adjustFrame, [this, a1])


  def jm_adjustFrameToAngle(this, p_newAngle) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_adjustFrame, [JR.call(p_newAngle, :jm_getValue, [])])
    end)
  end
end


