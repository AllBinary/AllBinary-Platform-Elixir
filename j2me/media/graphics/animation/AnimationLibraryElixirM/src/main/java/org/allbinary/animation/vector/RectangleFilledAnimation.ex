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
# package org.allbinary.animation.vector

defmodule RectangleFilledAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Animation
  def jinterfaces(), do: [ColorCompositeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setBasicColorP), do: BasicColor
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :widthP, 0)
    JR.put(this, :heightP, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_width, p_height, p_basicColor) when is_integer(p_width) and is_integer(p_height) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_width, p_height, p_basicColor)
    this
  end

  def jinit(this, p_width, p_height, p_basicColor) when is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      Animation.jinit(this)
      jinitfields(this)
        JR.put(this, :widthP, p_width)
        JR.put(this, :heightP, p_height)
        JR.call(this, :jm_setBasicColorP, [p_basicColor])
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
        JR.call(p_graphics, :jm_fillRect, [p_x, p_y, JR.get(this, :widthP), JR.get(this, :heightP)])
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(Animation, :jm_paintXY, [this, a1, a2, a3])


  def jm_setWidth(this, p_width) when is_integer(p_width) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :widthP, p_width)
    end)
  end

  def jm_setWidth(this, a1), do: JR.scall(Animation, :jm_setWidth, [this, a1])


  def jm_setHeight(this, p_height) when is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :heightP, p_height)
    end)
  end

  def jm_setHeight(this, a1), do: JR.scall(Animation, :jm_setHeight, [this, a1])


  def jm_getBasicColorP(this) do
    _ = this
    JR.scall(Animation, :jm_getBasicColorP, [this])
  end


  def jm_setBasicColorP(this, p_basicColor) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(Animation, :jm_setBasicColorP, [this, p_basicColor])
    end)
  end
end


