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
# package org.allbinary.animation.special

defmodule SpecialAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: IndexedAnimation
  def jinterfaces(), do: [SpecialAnimationInterface]
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NULL_SPECIAL_ANIMATION(), do: JR.static_get(__MODULE__, :NULL_SPECIAL_ANIMATION, fn -> nil end)
  def jstatic_set_NULL_SPECIAL_ANIMATION(value), do: JR.static_put(__MODULE__, :NULL_SPECIAL_ANIMATION, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_SPECIAL_ANIMATION, fn -> jstatic_set_NULL_SPECIAL_ANIMATION(SpecialAnimation.jnew(IndexedAnimationBehavior.jnew(1, 250))) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    SpecialAnimation.jstatic_NULL_SPECIAL_ANIMATION()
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
        IndexedAnimation.jinit(this, p_animationBehavior)
        SpecialAnimation.jinitfields(this)
    end)
  end


  def jm_nextFrame(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_indexedAnimationBehavior = (JR.get(this, :animationBehaviorP))
        JR.postinc(l_indexedAnimationBehavior, :loopIndex, 1, :int32)
    end)
  end


  def jm_setLastFrame(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_isComplete(this) do
    _ = this
    false
  end


  def jm_open(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_close(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_process(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


