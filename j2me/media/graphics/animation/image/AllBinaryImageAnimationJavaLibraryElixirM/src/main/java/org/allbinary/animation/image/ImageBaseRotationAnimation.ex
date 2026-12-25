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
# package org.allbinary.animation.image

defmodule ImageBaseRotationAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: RotationAnimation
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :image, nil)
    JR.put(this, :anchor, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.put(this, :anchor, Anchor.jstatic_TOP_LEFT())
    nil
  end


  def jnew(p_image, p_angleInfo, p_totalAngle, p_animationBehavior) when is_integer(p_totalAngle) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_image, p_angleInfo, p_totalAngle, p_animationBehavior)
    this
  end

  def jinit(this, p_image, p_angleInfo, p_totalAngle, p_animationBehavior) when is_integer(p_totalAngle) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        RotationAnimation.jinit(this, p_angleInfo, CircularIndexUtil.jm_createInstance(JR.idiv(p_totalAngle, JR.call(JR.call(p_angleInfo, :jm_getAngleIncrementInfo, []), :jm_getAngleIncrement, []))), p_animationBehavior)
        ImageBaseRotationAnimation.jinitfields(this)
        JR.rput(this, :image, p_image)
    end)
  end


  def jm_getAnimationSize(this) do
    _ = this
    JR.call(this, :jm_getSize, [])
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


  def jm_paintXY(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_graphics, :jm_drawImage, [JR.get(this, :image), p_x, p_y, JR.get(this, :anchor)])
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(RotationAnimation, :jm_paintXY, [this, a1, a2, a3])


  def jm_getImage(this) do
    _ = this
    JR.get(this, :image)
  end


  def jm_getWidth(this) do
    _ = this
    JR.call(JR.get(this, :image), :jm_getWidth, [])
  end


  def jm_getHeight(this) do
    _ = this
    JR.call(JR.get(this, :image), :jm_getHeight, [])
  end


  def jm_close(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(DisposalUtil.jm_getInstance(), :jm_disposeImage, [JR.get(this, :image)])
    end)
  end


  def jm_finalize(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(DisposalUtil.jm_getInstance(), :jm_disposeImage, [JR.get(this, :image)])
    end)
  end
end


