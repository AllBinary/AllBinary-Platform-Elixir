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

defmodule BasicMenuInputProcessor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: PlayerGameInput
  def jinterfaces(), do: [BaseMotionGestureEventListener]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onMotionGestureEvent), do: MotionGestureEvent
  def jparam_type(:jm_onScrolledMotionGestureEvent), do: MotionGestureEvent
  def jparam_type(:jm_setCanvas), do: MyCanvas
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :motionGestureEventList, nil)
    JR.put(this, :canvas, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :motionGestureEventList, BasicArrayListD.jnew())
        JR.rput(this, :canvas, NullCanvas.jstatic_NULL_CANVAS())
    nil
  end


  def jnew(p_gameKeyEventList, p_playerInputId, p_gameCanvas) when is_integer(p_playerInputId) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_gameKeyEventList, p_playerInputId, p_gameCanvas)
    this
  end

  def jinit(this, p_gameKeyEventList, p_playerInputId, p_gameCanvas) when is_integer(p_playerInputId) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        PlayerGameInput.jinit(this, p_gameKeyEventList, BasicArrayListD.jnew(), p_playerInputId)
        BasicMenuInputProcessor.jinitfields(this)
        JR.rput(this, :canvas, p_gameCanvas)
    end)
  end


  def jm_onMotionGestureEvent(this, p_motionGestureEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :motionGestureEventList), :jm_add, [p_motionGestureEvent])
    end)
  end


  def jm_onScrolledMotionGestureEvent(this, p_motionGestureEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_setCanvas(this, p_canvas) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :canvas, p_canvas)
    end)
  end


  def jm_getCanvas(this) do
    _ = this
    JR.get(this, :canvas)
  end


  def jm_processInputList(this) do
    _ = this
    -1
  end
end


