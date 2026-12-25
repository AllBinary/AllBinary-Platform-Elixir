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

defmodule HackRotationSpriteIndexedAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: RotationAnimation
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :sprite, nil)
    JR.put(this, :image, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_sprite, p_image, p_angleInfo, p_animationBehavior) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_sprite, p_image, p_angleInfo, p_animationBehavior)
    this
  end

  def jinit(this, p_sprite, p_image, p_angleInfo, p_animationBehavior) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        RotationAnimation.jinit(this, p_angleInfo, CircularIndexUtil.jm_createInstance(JR.idiv(360, JR.int32(JR.call(JR.call(p_angleInfo, :jm_getAngleIncrementInfo, []), :jm_getAngleIncrement, [])))), p_animationBehavior)
        HackRotationSpriteIndexedAnimation.jinitfields(this)
        JR.rput(this, :sprite, p_sprite)
        JR.rput(this, :image, p_image)
    end)
  end


  def jm_getAnimationSize(this) do
    _ = this
    JR.call(this, :jm_getSize, [])
  end


  def jm_paintFrame(this, p_g, p_frame, p_x, p_y) when is_integer(p_frame) and is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setFrame, [p_frame])
        JR.call(this, :jm_paintXY, [p_g, p_x, p_y])
    end)
  end

  def jm_paintFrame(this, a1, a2, a3, a4), do: JR.scall(RotationAnimation, :jm_paintFrame, [this, a1, a2, a3, a4])


  def jm_paintXY(this, p_g, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :sprite), :jm_setPosition, [p_x, p_y])
        JR.call(this, :jm_paint, [p_g])
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(RotationAnimation, :jm_paintXY, [this, a1, a2, a3])


  def jm_paint(this, p_g) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :sprite), :jm_paint, [p_g])
    end)
  end


  def jm_nextRotation(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :sprite), :jm_nextFrame, [])
    end)
  end


  def jm_previousRotation(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :sprite), :jm_prevFrame, [])
    end)
  end


  def jm_getSize(this) do
    _ = this
    JR.call(JR.get(this, :sprite), :jm_getRawFrameCount, [])
  end


  def jm_setFrame(this, p_frame) when is_integer(p_frame) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :sprite), :jm_setFrame, [p_frame])
    end)
  end

  def jm_setFrame(this, a1), do: JR.scall(RotationAnimation, :jm_setFrame, [this, a1])


  def jm_getFrame(this) do
    _ = this
    JR.call(JR.get(this, :sprite), :jm_getFrame, [])
  end


  def jm_setSequence(this, p_sequence) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getSequence(this) do
    _ = this
    PrimitiveIntUtil.jm_getArrayInstance()
  end
end


