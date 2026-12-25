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

#TWB - Adjustments should be done in the resource creation and not at the animation level
defmodule AdjustedImageArrayRotationAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ImageArrayRotationAnimation
  def jstatic_method?(:jm_createAdjustedImageArrayRotationAnimationInfo, 2), do: true
  def jstatic_method?(:jm_createAnimation, 4), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :dx, 0)
    JR.put(this, :dy, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jm_createAdjustedImageArrayRotationAnimationInfo(p_anyType, p_animationBehavior) do
    JR.method(fn ->
      _ = nil
        l_imageRotationAnimationInfo = p_anyType
        throw({:jreturn, AdjustedImageArrayRotationAnimation.jnew(JR.call(l_imageRotationAnimationInfo, :jm_getImageArray, []), JR.call(l_imageRotationAnimationInfo, :jm_getAngleInfoP, []), JR.call(l_imageRotationAnimationInfo, :jm_getTotalAngle, []), JR.call(l_imageRotationAnimationInfo, :jm_getDx, []), JR.call(l_imageRotationAnimationInfo, :jm_getDy, []), p_animationBehavior)})
    end)
  end


  def jm_createAnimation(p_imageArray, p_angleInfo, p_totalAngle, p_animationBehavior) when is_integer(p_totalAngle) do
    AdjustedImageArrayRotationAnimation.jnew(p_imageArray, p_angleInfo, p_totalAngle, JR.int32(-(Bitwise.bsr(JR.call(JR.aget(p_imageArray, 0), :jm_getWidth, []), 2))), JR.int32(-(Bitwise.bsr(JR.call(JR.aget(p_imageArray, 0), :jm_getHeight, []), 2))), p_animationBehavior)
  end

  def jm_createAnimation(a1, a2, a3, a4), do: JR.scall(ImageArrayRotationAnimation, :jm_createAnimation, [a1, a2, a3, a4])


  def jnew(p_imageArray, p_angleInfo, p_totalAngle, p_dx, p_dy, p_animationBehavior) when is_integer(p_totalAngle) and is_integer(p_dx) and is_integer(p_dy) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_imageArray, p_angleInfo, p_totalAngle, p_dx, p_dy, p_animationBehavior)
    this
  end

  def jinit(this, p_imageArray, p_angleInfo, p_totalAngle, p_dx, p_dy, p_animationBehavior) when is_integer(p_totalAngle) and is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        ImageArrayRotationAnimation.jinit(this, p_imageArray, p_angleInfo, p_totalAngle, p_animationBehavior)
        AdjustedImageArrayRotationAnimation.jinitfields(this)
        JR.call(this, :jm_init, [p_dx, p_dy])
    end)
  end


  def jm_init(this, p_dx, p_dy) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setDx, [p_dx])
        JR.call(this, :jm_setDy, [p_dy])
    end)
  end

  def jm_init(this, a1, a2), do: JR.scall(ImageArrayRotationAnimation, :jm_init, [this, a1, a2])


  def jm_paintXY(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(ImageArrayRotationAnimation, :jm_paintXY, [this, p_graphics, JR.int32(p_x + JR.get(this, :dx)), JR.int32(p_y + JR.get(this, :dy))])
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(ImageArrayRotationAnimation, :jm_paintXY, [this, a1, a2, a3])


  def jm_setDx(this, p_dx) when is_integer(p_dx) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :dx, p_dx)
    end)
  end

  def jm_setDx(this, a1), do: JR.scall(ImageArrayRotationAnimation, :jm_setDx, [this, a1])


  def jm_getDx(this) do
    _ = this
    JR.get(this, :dx)
  end


  def jm_setDy(this, p_dy) when is_integer(p_dy) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :dy, p_dy)
    end)
  end

  def jm_setDy(this, a1), do: JR.scall(ImageArrayRotationAnimation, :jm_setDy, [this, a1])


  def jm_getDy(this) do
    _ = this
    JR.get(this, :dy)
  end
end


