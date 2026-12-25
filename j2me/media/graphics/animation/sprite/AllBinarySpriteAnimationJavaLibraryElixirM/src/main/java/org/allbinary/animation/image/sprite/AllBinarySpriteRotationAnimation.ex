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
# package org.allbinary.animation.image.sprite

defmodule AllBinarySpriteRotationAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: HackRotationSpriteIndexedAnimation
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


  def jnew(p_sprite, p_image, p_animationBehavior) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_sprite, p_image, p_animationBehavior)
    this
  end

  def jinit(this, p_sprite, p_image, p_animationBehavior) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        HackRotationSpriteIndexedAnimation.jinit(this, p_sprite, p_image, AngleInfo.jm_getInstance(JR.int16((JR.idiv(JR.int32(JR.get(AngleFactory.jm_getInstance(), :TOTAL_ANGLE)), JR.call(p_sprite, :jm_getRawFrameCount, []))))), p_animationBehavior)
        AllBinarySpriteRotationAnimation.jinitfields(this)
        JR.call(JR.get(this, :angleInfo), :jm_adjustAngle, [JR.call(JR.get(this, :sprite), :jm_getFrame, [])])
    end)
  end


  def jm_nextRotation(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :sprite), :jm_nextFrame, [])
        JR.call(JR.get(this, :angleInfo), :jm_adjustAngle, [JR.call(JR.get(this, :sprite), :jm_getFrame, [])])
    end)
  end


  def jm_previousRotation(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :sprite), :jm_prevFrame, [])
        JR.call(JR.get(this, :angleInfo), :jm_adjustAngle, [JR.call(JR.get(this, :sprite), :jm_getFrame, [])])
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
        JR.call(JR.get(this, :sprite), :jm_setFrame, [p_index])
        JR.call(JR.get(this, :angleInfo), :jm_adjustAngle, [JR.call(this, :jm_getFrame, [])])
    end)
  end

  def jm_setFrame(this, a1), do: JR.scall(HackRotationSpriteIndexedAnimation, :jm_setFrame, [this, a1])


  def jm_adjustFrameToAngle(this, p_angle) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_adjustFrame, [JR.call(p_angle, :jm_getValue, [])])
    end)
  end


  def jm_adjustFrame(this, p_angle) when is_integer(p_angle) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setFrame, [JR.call(JR.get(this, :frameUtil), :jm_getFrameForAngle, [p_angle, JR.int32(JR.call(JR.call(JR.get(this, :angleInfo), :jm_getAngleIncrementInfo, []), :jm_getAngleIncrement, []))])])
    end)
  end

  def jm_adjustFrame(this, a1), do: JR.scall(HackRotationSpriteIndexedAnimation, :jm_adjustFrame, [this, a1])
end


