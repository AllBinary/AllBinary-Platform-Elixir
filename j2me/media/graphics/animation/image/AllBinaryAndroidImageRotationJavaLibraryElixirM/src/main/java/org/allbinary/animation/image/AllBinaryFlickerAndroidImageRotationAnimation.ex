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

defmodule AllBinaryFlickerAndroidImageRotationAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ImageBaseRotationAnimation
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setBasicColorP), do: BasicColor
  def jparam_type(:jm_changeBasicColor), do: BasicColor
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :imageModifierUtil, nil)
    JR.put(this, :androidImageUtil, nil)
    JR.put(this, :matrix, nil)
    JR.put(this, :halfWidth, 0)
    JR.put(this, :halfHeight, 0)
    JR.put(this, :increment, 0)
    JR.put(this, :originalImage, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :imageModifierUtil, ImageModifierUtil.jm_getInstanceOrCreate())
        JR.rput(this, :androidImageUtil, AndroidImageUtil.jm_getInstance())
        JR.rput(this, :matrix, Matrix.jnew())
        
        
        
        
    nil
  end


  def jnew(p_originalImage, p_image, p_angleInfo, p_totalAngle, p_animationBehavior) when is_integer(p_totalAngle) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_originalImage, p_image, p_angleInfo, p_totalAngle, p_animationBehavior)
    this
  end

  def jinit(this, p_originalImage, p_image, p_angleInfo, p_totalAngle, p_animationBehavior) when is_integer(p_totalAngle) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        ImageBaseRotationAnimation.jinit(this, p_image, p_angleInfo, p_totalAngle, p_animationBehavior)
        AllBinaryFlickerAndroidImageRotationAnimation.jinitfields(this)
        JR.rput(this, :originalImage, p_originalImage)
        JR.put(this, :halfWidth, (Bitwise.bsr(JR.call(p_image, :jm_getWidth, []), 1)))
        JR.put(this, :halfHeight, (Bitwise.bsr(JR.call(p_image, :jm_getHeight, []), 1)))
        JR.put(this, :increment, (JR.call(JR.call(JR.get(this, :angleInfo), :jm_getAngleIncrementInfo, []), :jm_getAngleIncrement, [])))
    end)
  end


  def jm_setBasicColorP(this, p_basicColor) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :changed, false)
        if ((JR.call(this, :jm_getBasicColorP, []) == nil) || (JR.call(JR.call(this, :jm_getBasicColorP, []), :jm_intValue, []) != JR.call(p_basicColor, :jm_intValue, []))) do
            JR.call(JR.get(this, :imageModifierUtil), :jm_setColor, [JR.get(this, :originalImage), JR.call(this, :jm_getImage, []), 0, p_basicColor])
            JR.lset(f, :changed, true)
        end
        JR.scall(ImageBaseRotationAnimation, :jm_setBasicColorP, [this, p_basicColor])
        if JR.lget(f, :changed) do
            JR.call(JR.get(this, :matrix), :jm_setRotate, [0.0, JR.i2f(JR.get(this, :halfWidth)), JR.i2f(JR.get(this, :halfHeight))])
            __MODULE__.jm_updateImage(this)
        end
    end)
  end


  def jm_changeBasicColor(this, p_basicColor) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setBasicColorP, [p_basicColor])
    end)
  end


  def jm_setAlpha(this, p_alpha) when is_integer(p_alpha) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :changed, false)
        if (JR.get(this, :alphaP) != p_alpha) do
            JR.lset(f, :changed, true)
        end
        JR.scall(ImageBaseRotationAnimation, :jm_setAlpha, [this, p_alpha])
        JR.call(JR.get(this, :imageModifierUtil), :jm_setAlpha, [JR.get(this, :originalImage), JR.call(this, :jm_getImage, []), 0, JR.get(this, :alphaP)])
        if JR.lget(f, :changed) do
            JR.call(JR.get(this, :matrix), :jm_setRotate, [0.0, JR.i2f(JR.get(this, :halfWidth)), JR.i2f(JR.get(this, :halfHeight))])
            __MODULE__.jm_updateImage(this)
        end
    end)
  end

  def jm_setAlpha(this, a1), do: JR.scall(ImageBaseRotationAnimation, :jm_setAlpha, [this, a1])


  def jm_nextRotation(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(ImageBaseRotationAnimation, :jm_nextRotation, [this])
        JR.call(JR.get(this, :matrix), :jm_setRotate, [(JR.get(this, :increment) * 1.0), JR.i2f(JR.get(this, :halfWidth)), JR.i2f(JR.get(this, :halfHeight))])
        __MODULE__.jm_updateImage(this)
    end)
  end


  def jm_previousRotation(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(ImageBaseRotationAnimation, :jm_previousRotation, [this])
        JR.call(JR.get(this, :matrix), :jm_setRotate, [JR.i2f(JR.int32(-JR.get(this, :increment))), JR.i2f(JR.get(this, :halfWidth)), JR.i2f(JR.get(this, :halfHeight))])
        __MODULE__.jm_updateImage(this)
    end)
  end


  def jm_updateImage(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :androidImageUtil), :jm_rotate, [JR.call(this, :jm_getImage, []), JR.get(this, :originalImage), JR.get(this, :matrix), JR.get(JR.get(this, :imageModifierUtil), :paint)])
    end)
  end


  def jm_setFrame(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_currentFrame = JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])
        JR.call(JR.get(this, :circularIndexUtil), :jm_setIndex, [p_index])
        l_newFrame = JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])
        JR.call(JR.get(this, :angleInfo), :jm_adjustAngle, [l_newFrame])
        JR.call(JR.get(this, :matrix), :jm_setRotate, [(JR.i2f((JR.int32(l_newFrame - l_currentFrame))) * (JR.get(this, :increment) * 1.0)), JR.i2f(JR.get(this, :halfWidth)), JR.i2f(JR.get(this, :halfHeight))])
        __MODULE__.jm_updateImage(this)
    end)
  end

  def jm_setFrame(this, a1), do: JR.scall(ImageBaseRotationAnimation, :jm_setFrame, [this, a1])
end


