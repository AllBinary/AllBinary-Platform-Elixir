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

defmodule AllBinaryAdjustedAndroidImageRotationAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AllBinaryFlickerAndroidImageRotationAnimation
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


  def jnew(p_originalImage, p_image, p_angleInfo, p_totalAngle, p_dx, p_dy, p_animationBehavior) when is_integer(p_totalAngle) and is_integer(p_dx) and is_integer(p_dy) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_originalImage, p_image, p_angleInfo, p_totalAngle, p_dx, p_dy, p_animationBehavior)
    this
  end

  def jinit(this, p_originalImage, p_image, p_angleInfo, p_totalAngle, p_dx, p_dy, p_animationBehavior) when is_integer(p_totalAngle) and is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AllBinaryFlickerAndroidImageRotationAnimation.jinit(this, p_originalImage, p_image, p_angleInfo, p_totalAngle, p_animationBehavior)
        AllBinaryAdjustedAndroidImageRotationAnimation.jinitfields(this)
        JR.call(this, :jm_init, [p_dx, p_dy])
    end)
  end


  def jm_init(this, p_dx, p_dy) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :dx, p_dx)
        JR.put(this, :dy, p_dy)
    end)
  end

  def jm_init(this, a1, a2), do: JR.scall(AllBinaryFlickerAndroidImageRotationAnimation, :jm_init, [this, a1, a2])


  def jm_setDx(this, p_dx) when is_integer(p_dx) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :dx, p_dx)
    end)
  end

  def jm_setDx(this, a1), do: JR.scall(AllBinaryFlickerAndroidImageRotationAnimation, :jm_setDx, [this, a1])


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

  def jm_setDy(this, a1), do: JR.scall(AllBinaryFlickerAndroidImageRotationAnimation, :jm_setDy, [this, a1])


  def jm_getDy(this) do
    _ = this
    JR.get(this, :dy)
  end


  def jm_paintXY(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(AllBinaryFlickerAndroidImageRotationAnimation, :jm_paintXY, [this, p_graphics, JR.int32(p_x + JR.get(this, :dx)), JR.int32(p_y + JR.get(this, :dy))])
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(AllBinaryFlickerAndroidImageRotationAnimation, :jm_paintXY, [this, a1, a2, a3])
end


