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

defmodule SpriteIndexedAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: IndexedAnimation
  def jinterfaces(), do: [ColorCompositeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setBasicColorP), do: BasicColor
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :sprite, nil)
    JR.put(this, :image, nil)
    JR.put(this, :basicColorArray, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_sprite, p_image, p_basicColorArray, p_animationBehavior) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_sprite, p_image, p_basicColorArray, p_animationBehavior)
    this
  end

  def jinit(this, p_sprite, p_image, p_basicColorArray, p_animationBehavior) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        IndexedAnimation.jinit(this, p_animationBehavior)
        SpriteIndexedAnimation.jinitfields(this)
        JR.rput(this, :sprite, p_sprite)
        JR.rput(this, :image, p_image)
        JR.rput(this, :basicColorArray, p_basicColorArray)
        if ((JR.alength(JR.get(this, :basicColorArray)) != 0) && (JR.call(this, :jm_getSize, []) != JR.alength(JR.get(this, :basicColorArray)))) do
            throw({:jexception, JR.exception("Exception", JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(CommonLabels.jm_getInstance(), :TOTAL_LABEL)]), :jm_appendint, [JR.call(this, :jm_getSize, [])]), :jm_append, ["!="]), :jm_appendint, [JR.alength(JR.get(this, :basicColorArray))]), :jm_toString, []))})
        end
    end)
  end


  def jm_getAnimationSize(this) do
    _ = this
    JR.call(this, :jm_getSize, [])
  end


  def jm_setBasicColorP(this, p_basicColor) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.alength(JR.get(this, :basicColorArray))) end, fn -> JR.lpostinc(f, :index, 1, :int32) end, fn ->
            if (p_basicColor == JR.aget(JR.get(this, :basicColorArray), JR.lget(f, :index))) do
                JR.call(this, :jm_setFrame, [JR.lget(f, :index)])
                throw(:jbreak)
            end
        end)
    end)
  end


  def jm_getBasicColorP(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.alength(JR.get(this, :basicColorArray)) < JR.call(this, :jm_getFrame, [])) do
            throw({:jreturn, JR.aget(JR.get(this, :basicColorArray), JR.call(this, :jm_getFrame, []))})
        else
            throw({:jreturn, JR.get(BasicColorFactory.jm_getInstance(), :WHITE)})
        end
    end)
  end


  def jm_paintFrame(this, p_graphics, p_frame, p_x, p_y) when is_integer(p_frame) and is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setFrame, [p_frame])
        JR.call(JR.get(this, :sprite), :jm_setPosition, [p_x, p_y])
        JR.call(JR.get(this, :sprite), :jm_paint, [p_graphics])
    end)
  end

  def jm_paintFrame(this, a1, a2, a3, a4), do: JR.scall(IndexedAnimation, :jm_paintFrame, [this, a1, a2, a3, a4])


  def jm_paintXY(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :sprite), :jm_setPosition, [p_x, p_y])
        JR.call(JR.get(this, :sprite), :jm_paint, [p_graphics])
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(IndexedAnimation, :jm_paintXY, [this, a1, a2, a3])


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :sprite), :jm_paint, [p_graphics])
    end)
  end


  def jm_nextFrame(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :sprite), :jm_nextFrame, [])
    end)
  end


  def jm_previousFrame(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :sprite), :jm_prevFrame, [])
    end)
  end


  def jm_getSize(this) do
    _ = this
    JR.call(JR.get(this, :sprite), :jm_getRawFrameCount, [])
  end


  def jm_setFrame(this, p_frame) when is_integer(p_frame) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :sprite), :jm_setFrame, [p_frame])
    end)
  end

  def jm_setFrame(this, a1), do: JR.scall(IndexedAnimation, :jm_setFrame, [this, a1])


  def jm_getFrame(this) do
    _ = this
    JR.call(JR.get(this, :sprite), :jm_getFrame, [])
  end


  def jm_isLastFrame(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(JR.get(this, :sprite), :jm_getFrame, []) == JR.int32(JR.call(this, :jm_getSize, []) - 1)) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_getLastFrame(this) do
    _ = this
    JR.call(this, :jm_getSize, [])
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


  def jm_close(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_finalize(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


