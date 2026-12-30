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
# package org.allbinary.game.displayable.canvas

defmodule NoMenuInputProcessor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicMenuInputProcessor
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onDownGameKeyEvent), do: GameKeyEvent
  def jparam_type(:jm_onUpGameKeyEvent), do: GameKeyEvent
  def jparam_type(:jm_onMotionGestureEvent), do: MotionGestureEvent
  def jparam_type(_), do: nil

def jstatic_SINGLETON(), do: JR.static_get(__MODULE__, :SINGLETON, fn -> nil end)
  def jstatic_set_SINGLETON(value), do: JR.static_put(__MODULE__, :SINGLETON, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SINGLETON, fn -> jstatic_set_SINGLETON(NoMenuInputProcessor.jnew()) end)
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
    NoMenuInputProcessor.jstatic_SINGLETON()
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
        BasicMenuInputProcessor.jinit(this, JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getImmutableInstance, []), -1, NullCanvas.jstatic_NULL_CANVAS())
        NoMenuInputProcessor.jinitfields(this)
    end)
  end


  def jm_onDownGameKeyEvent(this, p_gameKeyEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            nil
        end)
    end)
  end


  def jm_onUpGameKeyEvent(this, p_gameKeyEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            nil
        end)
    end)
  end


  def jm_onMotionGestureEvent(this, p_motionGestureEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


