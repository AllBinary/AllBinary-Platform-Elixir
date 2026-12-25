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

defmodule ImageArrayRotationAnimationInfo do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :imageArray, nil)
    JR.put(this, :angleIncrement, 0)
    JR.put(this, :totalAngle, 0)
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


  def jnew(p_imageArray, p_angleIncrement, p_totalAngle, p_dx, p_dy) when is_integer(p_angleIncrement) and is_integer(p_totalAngle) and is_integer(p_dx) and is_integer(p_dy) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_imageArray, p_angleIncrement, p_totalAngle, p_dx, p_dy)
    this
  end

  def jinit(this, p_imageArray, p_angleIncrement, p_totalAngle, p_dx, p_dy) when is_integer(p_angleIncrement) and is_integer(p_totalAngle) and is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :imageArray, p_imageArray)
        JR.put(this, :angleIncrement, p_angleIncrement)
        JR.put(this, :totalAngle, p_totalAngle)
        JR.put(this, :dx, p_dx)
        JR.put(this, :dy, p_dy)
    end)
  end


  def jm_setImageArray(this, p_imageArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :imageArray, p_imageArray)
    end)
  end


  def jm_getImageArray(this) do
    _ = this
    JR.get(this, :imageArray)
  end


  def jm_getAngleInfoP(this) do
    _ = this
    AngleInfo.jm_getInstance(JR.int16(JR.get(this, :angleIncrement)))
  end


  def jm_setTotalAngle(this, p_totalAngle) when is_integer(p_totalAngle) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :totalAngle, p_totalAngle)
    end)
  end


  def jm_getTotalAngle(this) do
    _ = this
    JR.get(this, :totalAngle)
  end


  def jm_setDx(this, p_dx) when is_integer(p_dx) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :dx, p_dx)
    end)
  end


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


  def jm_getDy(this) do
    _ = this
    JR.get(this, :dy)
  end
end


