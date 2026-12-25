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

defmodule TweenedImageAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: IndexedAnimation
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :image, nil)
    JR.put(this, :dx, 0)
    JR.put(this, :dy, 0)
    JR.put(this, :totalFrames, 0)
    JR.put(this, :circularIndexUtil, nil)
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


  def jnew(p_image, p_dx, p_dy, p_totalFrames, p_animationBehavior) when is_integer(p_dx) and is_integer(p_dy) and is_integer(p_totalFrames) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_image, p_dx, p_dy, p_totalFrames, p_animationBehavior)
    this
  end

  def jinit(this, p_image, p_dx, p_dy, p_totalFrames, p_animationBehavior) when is_integer(p_dx) and is_integer(p_dy) and is_integer(p_totalFrames) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        IndexedAnimation.jinit(this, p_animationBehavior)
        TweenedImageAnimation.jinitfields(this)
        JR.rput(this, :image, p_image)
        JR.put(this, :dx, p_dx)
        JR.put(this, :dy, p_dy)
        JR.put(this, :totalFrames, p_totalFrames)
        JR.rput(this, :circularIndexUtil, CircularIndexUtil.jm_createInstance(JR.get(this, :totalFrames)))
    end)
  end


  def jm_getAnimationSize(this) do
    _ = this
    JR.call(this, :jm_getSize, [])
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

  def jm_setFrame(this, a1), do: JR.scall(IndexedAnimation, :jm_setFrame, [this, a1])


  def jm_getFrame(this) do
    _ = this
    JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])
  end


  def jm_getSize(this) do
    _ = this
    JR.get(this, :totalFrames)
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
        l_frame = JR.call(this, :jm_getFrame, [])
        l_currentX = JR.int32(JR.get(this, :dx) * l_frame)
        l_currentY = JR.int32(JR.get(this, :dy) * l_frame)
        JR.call(p_graphics, :jm_drawImage, [JR.get(this, :image), JR.int32(p_x + l_currentX), JR.int32(p_y + l_currentY), JR.get(this, :anchor)])
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(IndexedAnimation, :jm_paintXY, [this, a1, a2, a3])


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


