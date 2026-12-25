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

defmodule ImageSegmentAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ImageAnimation
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :startX, 0)
    JR.put(this, :startY, 0)
    JR.put(this, :drawWidth, 0)
    JR.put(this, :drawHeight, 0)
    JR.put(this, :circularIndexUtil, nil)
    JR.put(this, :sequenceArray, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
    nil
  end


  def jnew(p_image, p_sequenceArray, p_animationBehavior) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_image, p_sequenceArray, p_animationBehavior)
    this
  end

  def jinit(this, p_image, p_sequenceArray, p_animationBehavior) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        ImageAnimation.jinit(this, p_image, p_animationBehavior)
        ImageSegmentAnimation.jinitfields(this)
        JR.put(this, :startX, 0)
        JR.put(this, :startY, 0)
        JR.put(this, :drawWidth, JR.call(JR.call(this, :jm_getImage, []), :jm_getWidth, []))
        JR.put(this, :drawHeight, JR.call(JR.call(this, :jm_getImage, []), :jm_getHeight, []))
        JR.rput(this, :circularIndexUtil, CircularIndexUtil.jm_createInstance(JR.get(this, :drawHeight)))
        JR.rput(this, :sequenceArray, p_sequenceArray)
    end)
  end


  def jm_nextFrame(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :circularIndexUtil), :jm_next, [])
    end)
  end


  def jm_previousFrame(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :circularIndexUtil), :jm_previous, [])
    end)
  end


  def jm_setFrame(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :circularIndexUtil), :jm_setIndex, [p_index])
    end)
  end

  def jm_setFrame(this, a1), do: JR.scall(ImageAnimation, :jm_setFrame, [this, a1])


  def jm_getFrame(this) do
    _ = this
    JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])
  end


  def jm_getSize(this) do
    _ = this
    JR.call(JR.get(this, :circularIndexUtil), :jm_getSize, [])
  end


  def jm_setSequence(this, p_sequenceArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :sequenceArray, p_sequenceArray)
    end)
  end


  def jm_getSequence(this) do
    _ = this
    JR.get(this, :sequenceArray)
  end


  def jm_paintXY(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(ImageAnimation, :jm_paintXY, [this, a1, a2, a3])


  def jm_getStartX(this) do
    _ = this
    JR.get(this, :startX)
  end


  def jm_setStartX(this, p_startX) when is_integer(p_startX) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :startX, p_startX)
    end)
  end

  def jm_setStartX(this, a1), do: JR.scall(ImageAnimation, :jm_setStartX, [this, a1])


  def jm_getStartY(this) do
    _ = this
    JR.get(this, :startY)
  end


  def jm_setStartY(this, p_startY) when is_integer(p_startY) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :startY, p_startY)
    end)
  end

  def jm_setStartY(this, a1), do: JR.scall(ImageAnimation, :jm_setStartY, [this, a1])


  def jm_getDrawWidth(this) do
    _ = this
    JR.get(this, :drawWidth)
  end


  def jm_setDrawWidth(this, p_drawWidth) when is_integer(p_drawWidth) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :drawWidth, p_drawWidth)
    end)
  end

  def jm_setDrawWidth(this, a1), do: JR.scall(ImageAnimation, :jm_setDrawWidth, [this, a1])


  def jm_getDrawHeight(this) do
    _ = this
    JR.get(this, :drawHeight)
  end


  def jm_setDrawHeight(this, p_drawHeight) when is_integer(p_drawHeight) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :drawHeight, p_drawHeight)
    end)
  end

  def jm_setDrawHeight(this, a1), do: JR.scall(ImageAnimation, :jm_setDrawHeight, [this, a1])
end


