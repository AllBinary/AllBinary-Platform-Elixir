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

defmodule RotationAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: IndexedAnimation
  def jinterfaces(), do: [RotationAnimationInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setFrameByDirection), do: Direction
  def jparam_type(:jm_setFrameToAngle), do: Angle
  def jparam_type(:jm_adjustFrameToAngle), do: Angle
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :frameUtil, nil)
    JR.put(this, :directionUtil, nil)
    JR.put(this, :angleInfo, nil)
    JR.put(this, :circularIndexUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :frameUtil, FrameUtil.jm_getInstance())
        JR.rput(this, :directionUtil, DirectionUtil.jm_getInstance())
        
        
    nil
  end


  def jnew(p_angleInfo, p_circularIndexUtil, p_animationBehavior) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_angleInfo, p_circularIndexUtil, p_animationBehavior)
    this
  end

  def jinit(this, p_angleInfo, p_circularIndexUtil, p_animationBehavior) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        IndexedAnimation.jinit(this, p_animationBehavior)
        RotationAnimation.jinitfields(this)
        JR.rput(this, :angleInfo, p_angleInfo)
        JR.rput(this, :circularIndexUtil, p_circularIndexUtil)
    end)
  end


  def jm_nextRotationX(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_previousRotationX(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_nextRotation(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :angleInfo), :jm_adjustAngle, [JR.call(JR.get(this, :circularIndexUtil), :jm_next, [])])
    end)
  end


  def jm_previousRotation(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :angleInfo), :jm_adjustAngle, [JR.call(JR.get(this, :circularIndexUtil), :jm_previous, [])])
    end)
  end


  def jm_nextRotationZ(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_previousRotationZ(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_setFrame(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :circularIndexUtil), :jm_setIndex, [p_index])
        l_newFrame = JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])
        JR.call(JR.get(this, :angleInfo), :jm_adjustAngle, [l_newFrame])
    end)
  end

  def jm_setFrame(this, a1), do: JR.scall(IndexedAnimation, :jm_setFrame, [this, a1])


  def jm_setFrameByDirection(this, p_direction) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_angle = JR.call(JR.get(this, :directionUtil), :jm_getFrameAngle, [p_direction])
        JR.call(this, :jm_adjustFrameToAngle, [l_angle])
    end)
  end


  def jm_setFrameToAngle(this, p_angle) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_adjustFrameToAngle, [p_angle])
    end)
  end


  def jm_adjustFrameToAngle(this, p_angle) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_adjustFrame, [JR.call(p_angle, :jm_getValue, [])])
    end)
  end


  def jm_adjustFrame(this, p_angle) when is_integer(p_angle) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setFrame, [JR.call(JR.get(this, :frameUtil), :jm_getFrameForAngle, [p_angle, JR.int32(JR.call(JR.call(JR.get(this, :angleInfo), :jm_getAngleIncrementInfo, []), :jm_getAngleIncrement, []))])])
    end)
  end

  def jm_adjustFrame(this, a1), do: JR.scall(IndexedAnimation, :jm_adjustFrame, [this, a1])


  def jm_getFrame(this) do
    _ = this
    JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])
  end


  def jm_getSize(this) do
    _ = this
    JR.call(JR.get(this, :circularIndexUtil), :jm_getSize, [])
  end


  def jm_getAngleInfoP(this) do
    _ = this
    JR.get(this, :angleInfo)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.scall(IndexedAnimation, :jm_toString, [this])]), :jm_append, ["circularIndexUtil: "]), :jm_append, [JR.call(JR.get(this, :circularIndexUtil), :jm_toString, [])]), :jm_append, ["angleInfo: "]), :jm_append, [JR.call(JR.get(this, :angleInfo), :jm_toString, [])]), :jm_toString, [])})
    end)
  end
end


