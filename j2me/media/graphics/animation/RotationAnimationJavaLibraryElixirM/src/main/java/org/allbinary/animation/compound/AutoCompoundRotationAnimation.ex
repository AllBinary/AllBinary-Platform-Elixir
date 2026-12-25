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
# package org.allbinary.animation.compound

defmodule AutoCompoundRotationAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: RotationAnimation
  def jinterfaces(), do: [CompoundAnimationInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setFrameByDirection), do: Direction
  def jparam_type(:jm_setFrameToAngle), do: Angle
  def jparam_type(:jm_adjustFrameToAngle), do: Angle
  def jparam_type(:jm_set), do: GL
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :animationInterfaceArray, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_animationInterfaceArray, p_animationBehavior) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_animationInterfaceArray, p_animationBehavior)
    this
  end

  def jinit(this, p_animationInterfaceArray, p_animationBehavior) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        RotationAnimation.jinit(this, AngleInfo.jm_getInstance(JR.get(AngleFactory.jm_getInstance(), :QUARTER_TOTAL_ANGLE)), CircularIndexUtil.jm_createInstance(4), p_animationBehavior)
        AutoCompoundRotationAnimation.jinitfields(this)
        JR.rput(this, :animationInterfaceArray, p_animationInterfaceArray)
        JR.rput(this, :circularIndexUtil, CircularIndexUtil.jm_createInstance(JR.alength(JR.get(this, :animationInterfaceArray))))
    end)
  end


  def jm_setFrame(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.aget(JR.get(this, :animationInterfaceArray), JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])), :jm_setFrame, [p_index])
    end)
  end

  def jm_setFrame(this, a1), do: JR.scall(RotationAnimation, :jm_setFrame, [this, a1])


  def jm_getFrame(this) do
    _ = this
    JR.call(JR.aget(JR.get(this, :animationInterfaceArray), JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])), :jm_getFrame, [])
  end


  def jm_getAnimationSize(this) do
    _ = this
    JR.call(JR.aget(JR.get(this, :animationInterfaceArray), JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])), :jm_getAnimationSize, [])
  end


  def jm_getSize(this) do
    _ = this
    JR.call(JR.aget(JR.get(this, :animationInterfaceArray), JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])), :jm_getSize, [])
  end


  def jm_previousFrame(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :circularIndexUtil), :jm_previous, [])
        JR.call(JR.aget(JR.get(this, :animationInterfaceArray), JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])), :jm_previousFrame, [])
    end)
  end


  def jm_nextFrame(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :circularIndexUtil), :jm_next, [])
        JR.call(JR.aget(JR.get(this, :animationInterfaceArray), JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])), :jm_nextFrame, [])
    end)
  end


  def jm_previousRotation(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.aget(JR.get(this, :animationInterfaceArray), JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])), :jm_previousRotation, [])
    end)
  end


  def jm_nextRotation(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.aget(JR.get(this, :animationInterfaceArray), JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])), :jm_nextRotation, [])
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


  def jm_paintXY(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.aget(JR.get(this, :animationInterfaceArray), JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])), :jm_paintXY, [p_graphics, p_x, p_y])
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(RotationAnimation, :jm_paintXY, [this, a1, a2, a3])


  def jm_paintThreedXYZ(this, p_graphics, p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.aget(JR.get(this, :animationInterfaceArray), JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])), :jm_paintThreedXYZ, [p_graphics, p_x, p_y, p_z])
    end)
  end

  def jm_paintThreedXYZ(this, a1, a2, a3, a4), do: JR.scall(RotationAnimation, :jm_paintThreedXYZ, [this, a1, a2, a3, a4])


  def jm_getCurrentAnimation(this) do
    _ = this
    JR.aget(JR.get(this, :animationInterfaceArray), JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, []))
  end


  def jm_nextAnimation(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_frame = JR.call(this, :jm_getFrame, [])
        JR.call(JR.get(this, :circularIndexUtil), :jm_next, [])
        JR.call(this, :jm_setFrame, [l_frame])
    end)
  end


  def jm_previousAnimation(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_frame = JR.call(this, :jm_getFrame, [])
        JR.call(JR.get(this, :circularIndexUtil), :jm_previous, [])
        JR.call(this, :jm_setFrame, [l_frame])
    end)
  end


  def jm_setAnimation(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_frame = JR.call(this, :jm_getFrame, [])
        JR.call(JR.get(this, :circularIndexUtil), :jm_setIndex, [p_index])
        JR.call(this, :jm_setFrame, [l_frame])
    end)
  end

  def jm_setAnimation(this, a1), do: JR.scall(RotationAnimation, :jm_setAnimation, [this, a1])


  def jm_setFrameByDirection(this, p_direction) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.aget(JR.get(this, :animationInterfaceArray), JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])), :jm_setFrameByDirection, [p_direction])
    end)
  end


  def jm_setFrameToAngle(this, p_angle) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.aget(JR.get(this, :animationInterfaceArray), JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])), :jm_setFrameToAngle, [p_angle])
    end)
  end


  def jm_adjustFrameToAngle(this, p_newAngle) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_adjustFrame, [JR.call(p_newAngle, :jm_getValue, [])])
    end)
  end


  def jm_adjustFrame(this, p_angle) when is_integer(p_angle) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.aget(JR.get(this, :animationInterfaceArray), JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])), :jm_adjustFrame, [p_angle])
    end)
  end

  def jm_adjustFrame(this, a1), do: JR.scall(RotationAnimation, :jm_adjustFrame, [this, a1])


  def jm_getAngleInfoP(this) do
    _ = this
    JR.call(JR.aget(JR.get(this, :animationInterfaceArray), JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])), :jm_getAngleInfoP, [])
  end


  def jm_getAnimationInterfaceArray(this) do
    _ = this
    JR.get(this, :animationInterfaceArray)
  end


  def jm_setAnimationInterfaceArray(this, p_animationInterfaceArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :animationInterfaceArray, p_animationInterfaceArray)
    end)
  end


  def jm_set(this, p_gl) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :index, JR.alength(JR.get(this, :animationInterfaceArray)))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            JR.call(JR.aget(JR.get(this, :animationInterfaceArray), JR.lget(f, :index)), :jm_set, [p_gl])
        end)
    end)
  end
end


