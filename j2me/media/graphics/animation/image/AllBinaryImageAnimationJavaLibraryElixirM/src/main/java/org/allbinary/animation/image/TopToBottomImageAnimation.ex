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

defmodule TopToBottomImageAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ImageSegmentAnimation
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :currentHeight, 0)
    JR.put(this, :anchor_pTopToBottomImageAnimation, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.put(this, :anchor_pTopToBottomImageAnimation, Anchor.jstatic_TOP_LEFT())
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
        ImageSegmentAnimation.jinit(this, p_image, p_sequenceArray, p_animationBehavior)
        TopToBottomImageAnimation.jinitfields(this)
        JR.put(this, :currentHeight, 0)
        if (JR.aget(JR.call(this, :jm_getSequence, []), 0) == -1) do
            JR.call(this, :jm_setFrame, [JR.int32(JR.call(this, :jm_getSize, []) - 1)])
        end
    end)
  end


  def jm_nextFrame(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.aget(JR.call(this, :jm_getSequence, []), 0) == -1) do
            JR.scall(ImageSegmentAnimation, :jm_previousFrame, [this])
        else
            JR.scall(ImageSegmentAnimation, :jm_nextFrame, [this])
        end
        __MODULE__.jm_update(this)
    end)
  end


  def jm_previousFrame(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.aget(JR.call(this, :jm_getSequence, []), 0) == -1) do
            JR.scall(ImageSegmentAnimation, :jm_nextFrame, [this])
        else
            JR.scall(ImageSegmentAnimation, :jm_previousFrame, [this])
        end
        __MODULE__.jm_update(this)
    end)
  end


  def jm_setFrame(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(ImageSegmentAnimation, :jm_setFrame, [this, p_index])
        __MODULE__.jm_update(this)
    end)
  end

  def jm_setFrame(this, a1), do: JR.scall(ImageSegmentAnimation, :jm_setFrame, [this, a1])


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :currentHeight, JR.idiv(JR.int32(JR.call(this, :jm_getDrawHeight, []) * JR.call(this, :jm_getFrame, [])), JR.call(this, :jm_getSize, [])))
    end)
  end


  def jm_paintXY(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_graphics, :jm_drawRegion, [JR.call(this, :jm_getImage, []), JR.call(this, :jm_getStartX, []), JR.call(this, :jm_getStartY, []), JR.call(this, :jm_getDrawWidth, []), JR.get(this, :currentHeight), Sprite.jstatic_TRANS_NONE(), p_x, p_y, JR.get(this, :anchor_pTopToBottomImageAnimation)])
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(ImageSegmentAnimation, :jm_paintXY, [this, a1, a2, a3])
end


