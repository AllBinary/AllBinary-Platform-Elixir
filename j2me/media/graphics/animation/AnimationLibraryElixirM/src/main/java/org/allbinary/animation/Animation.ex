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

defmodule Animation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [AnimationInterface, OpenGLSurfaceChangedInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setBasicColorP), do: BasicColor
  def jparam_type(:jm_setBackgroundBasicColorP), do: BasicColor
  def jparam_type(:jm_changeBasicColor), do: BasicColor
  def jparam_type(:jm_set), do: GL
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :basicSetColorUtil, nil)
    JR.put(this, :basicColor, nil)
    JR.put(this, :colorP, 0)
    JR.put(this, :changeBasicColorP, nil)
    JR.put(this, :changeColorP, 0)
    JR.put(this, :alphaP, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :basicSetColorUtil, BasicColorSetUtil.jm_getInstance())
        JR.rput(this, :basicColor, JR.get(BasicColorFactory.jm_getInstance(), :WHITE))
        
        JR.rput(this, :changeBasicColorP, JR.get(BasicColorFactory.jm_getInstance(), :NULL_COLOR))
        
        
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
        nil
    end)
  end


  def jm_setAlpha(this, p_alpha) when is_integer(p_alpha) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :alphaP, p_alpha)
    end)
  end


  def jm_nextFrame(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_paintXY(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :basicSetColorUtil), :jm_setBasicColorP3, [p_graphics, JR.call(this, :jm_getBasicColorP, []), JR.call(this, :jm_getColor, [])])
    end)
  end


  def jm_paintThreedXYZ(this, p_graphics, p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_isThreed(this) do
    _ = this
    false
  end


  def jm_getBasicColorP(this) do
    _ = this
    JR.get(this, :basicColor)
  end


  def jm_setBasicColorP(this, p_basicColor) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :basicColor, p_basicColor)
        JR.put(this, :colorP, JR.call(JR.get(this, :basicColor), :jm_intValue, []))
    end)
  end


  def jm_setBackgroundBasicColorP(this, p_basicColor) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getChangeBasicColor(this) do
    _ = this
    JR.get(this, :changeBasicColorP)
  end


  def jm_changeBasicColor(this, p_basicColor) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :changeBasicColorP, p_basicColor)
        JR.put(this, :changeColorP, JR.call(JR.get(this, :changeBasicColorP), :jm_intValue, []))
    end)
  end


  def jm_getChangeColor(this) do
    _ = this
    JR.get(this, :changeColorP)
  end


  def jm_getColor(this) do
    _ = this
    JR.get(this, :colorP)
  end


  def jm_setScale(this, p_scaleX, p_scaleY) when is_number(p_scaleX) and is_number(p_scaleY) do
    p_scaleX = JR.f32(p_scaleX)
    p_scaleY = JR.f32(p_scaleY)
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_setMaxScale(this, p_maxScaleX, p_maxScaleY) when is_number(p_maxScaleX) and is_number(p_maxScaleY) do
    p_maxScaleX = JR.f32(p_maxScaleX)
    p_maxScaleY = JR.f32(p_maxScaleY)
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_set(this, p_gl) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_setDx(this, p_dx) when is_integer(p_dx) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getDx(this) do
    _ = this
    0
  end


  def jm_setDy(this, p_dy) when is_integer(p_dy) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getDy(this) do
    _ = this
    0
  end
end


