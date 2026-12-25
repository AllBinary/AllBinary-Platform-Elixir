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

defmodule ImageArrayRotationAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ImageArrayBaseRotationAnimation
  def jstatic_method?(:jm_createAnimation, 2), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :expectedTotalFrames, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jm_createAnimation(p_anyType, p_animationBehavior) do
    JR.method(fn ->
      _ = nil
        l_imageRotationAnimationInfo = p_anyType
        throw({:jreturn, ImageArrayRotationAnimation.jnew(JR.call(l_imageRotationAnimationInfo, :jm_getImageArray, []), JR.call(l_imageRotationAnimationInfo, :jm_getAngleInfoP, []), JR.call(l_imageRotationAnimationInfo, :jm_getTotalAngle, []), p_animationBehavior)})
    end)
  end


  def jnew(p_imageArray, p_angleInfo, p_totalAngle, p_animationBehavior) when is_integer(p_totalAngle) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_imageArray, p_angleInfo, p_totalAngle, p_animationBehavior)
    this
  end

  def jinit(this, p_imageArray, p_angleInfo, p_totalAngle, p_animationBehavior) when is_integer(p_totalAngle) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        ImageArrayBaseRotationAnimation.jinit(this, p_imageArray, p_angleInfo, p_animationBehavior)
        ImageArrayRotationAnimation.jinitfields(this)
        __MODULE__.jm_initImageArray(this, p_imageArray, p_angleInfo, p_totalAngle)
    end)
  end


  def jm_initImageArray(this, p_imageArray, p_angleInfo, p_totalAngle) when is_integer(p_totalAngle) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :expectedTotalFrames, JR.idiv(p_totalAngle, JR.int32(JR.call(JR.call(JR.get(this, :angleInfo), :jm_getAngleIncrementInfo, []), :jm_getAngleIncrement, []))))
        JR.call(JR.get(this, :angleInfo), :jm_adjustAngle, [0])
        if (JR.get(this, :expectedTotalFrames) != JR.call(this, :jm_getSize, [])) do
            throw({:jexception, JR.exception("Exception", "Wrong Number of Frames")})
        end
    end)
  end

  def jm_initImageArray(this, a1, a2, a3), do: JR.scall(ImageArrayBaseRotationAnimation, :jm_initImageArray, [this, a1, a2, a3])


  def jm_setImageArray(this, p_imageArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(ImageArrayBaseRotationAnimation, :jm_setImageArray, [this, p_imageArray])
        JR.call(JR.get(this, :angleInfo), :jm_adjustAngle, [0])
    end)
  end
end


