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
# package org.allbinary.animation.image.sprite

defmodule AdjustedSpriteIndexedAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: SpriteIndexedAnimation
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_paint), do: Graphics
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


  def jnew(p_sprite, p_image, p_basicColorArray, p_dx, p_dy, p_animationBehavior) when is_integer(p_dx) and is_integer(p_dy) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_sprite, p_image, p_basicColorArray, p_dx, p_dy, p_animationBehavior)
    this
  end

  def jinit(this, p_sprite, p_image, p_basicColorArray, p_dx, p_dy, p_animationBehavior) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        SpriteIndexedAnimation.jinit(this, p_sprite, p_image, p_basicColorArray, p_animationBehavior)
        AdjustedSpriteIndexedAnimation.jinitfields(this)
        JR.put(this, :dx, p_dx)
        JR.put(this, :dy, p_dy)
    end)
  end


  def jm_paintFrame(this, p_graphics, p_frame, p_x, p_y) when is_integer(p_frame) and is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setFrame, [p_frame])
        JR.call(JR.get(this, :sprite), :jm_setPosition, [JR.int32(p_x + JR.get(this, :dx)), JR.int32(p_y + JR.get(this, :dy))])
        JR.scall(SpriteIndexedAnimation, :jm_paint, [this, p_graphics])
    end)
  end

  def jm_paintFrame(this, a1, a2, a3, a4), do: JR.scall(SpriteIndexedAnimation, :jm_paintFrame, [this, a1, a2, a3, a4])


  def jm_paintXY(this, p_g, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :sprite), :jm_setPosition, [JR.int32(p_x + JR.get(this, :dx)), JR.int32(p_y + JR.get(this, :dy))])
        JR.scall(SpriteIndexedAnimation, :jm_paint, [this, p_g])
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(SpriteIndexedAnimation, :jm_paintXY, [this, a1, a2, a3])


  def jm_paint(this, p_g) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :sprite), :jm_setPosition, [JR.get(this, :dx), JR.get(this, :dy)])
        JR.scall(SpriteIndexedAnimation, :jm_paint, [this, p_g])
    end)
  end
end


