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

defmodule IndexedAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Animation
  def jinterfaces(), do: [IndexedAnimationInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setState), do: IndexedAnimation
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :animationBehaviorP, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        
    nil
  end


  def jnew(p_animationBehavior) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_animationBehavior)
    this
  end

  def jinit(this, p_animationBehavior) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      Animation.jinit(this)
      jinitfields(this)
        JR.rput(this, :animationBehaviorP, p_animationBehavior)
    end)
  end


  def jm_getAnimationBehavior(this) do
    _ = this
    JR.get(this, :animationBehaviorP)
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :animationBehaviorP), :jm_reset, [])
        JR.call(this, :jm_setFrame, [0])
    end)
  end


  def jm_setFrame(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_setFrame(this, a1), do: JR.scall(Animation, :jm_setFrame, [this, a1])


  def jm_getFrame(this) do
    _ = this
    0
  end


  def jm_getAnimationSize(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED))})
    end)
  end


  def jm_getSize(this) do
    _ = this
    0
  end


  def jm_previousFrame(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_isLastFrame(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(this, :jm_getFrame, []) == JR.int32(JR.call(this, :jm_getSize, []) - 1)) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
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


  def jm_setState(this, p_indexedAnimation) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setFrame, [JR.call(p_indexedAnimation, :jm_getFrame, [])])
        JR.call(this, :jm_setDx, [JR.call(p_indexedAnimation, :jm_getDx, [])])
        JR.call(this, :jm_setDy, [JR.call(p_indexedAnimation, :jm_getDy, [])])
    end)
  end


  def jm_getWidth(this) do
    _ = this
    0
  end


  def jm_getHeight(this) do
    _ = this
    0
  end
end


