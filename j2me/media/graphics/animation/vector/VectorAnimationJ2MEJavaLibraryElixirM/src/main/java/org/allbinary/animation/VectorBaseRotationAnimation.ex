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

defmodule VectorBaseRotationAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: RotationAnimation
  def jinterfaces(), do: [VectorAnimationInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setBasicColorP), do: BasicColor
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :currentPoints, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :currentPoints, JR.get(NullUtil.jm_getInstance(), :NULL_INT_ARRAY_ARRAY_ARRAY))
    nil
  end


  def jnew(p_angleInfo, p_currentPoints, p_basicColor, p_animationBehavior) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_angleInfo, p_currentPoints, p_basicColor, p_animationBehavior)
    this
  end

  def jinit(this, p_angleInfo, p_currentPoints, p_basicColor, p_animationBehavior) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        RotationAnimation.jinit(this, p_angleInfo, CircularIndexUtil.jm_createInstance(JR.idiv(360, JR.int32(JR.call(JR.call(p_angleInfo, :jm_getAngleIncrementInfo, []), :jm_getAngleIncrement, [])))), p_animationBehavior)
        VectorBaseRotationAnimation.jinitfields(this)
        JR.call(this, :jm_setPoints, [p_currentPoints])
        JR.call(this, :jm_setBasicColorP, [p_basicColor])
    end)
  end


  def jm_getAnimationSize(this) do
    _ = this
    JR.call(this, :jm_getSize, [])
  end


  def jm_getFrame(this) do
    _ = this
    JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])
  end


  def jm_setFrame(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :circularIndexUtil), :jm_setIndex, [p_index])
    end)
  end

  def jm_setFrame(this, a1), do: JR.scall(RotationAnimation, :jm_setFrame, [this, a1])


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


  def jm_getSize(this) do
    _ = this
    JR.alength(JR.get(this, :currentPoints))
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
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :basicSetColorUtil), :jm_setBasicColorP, [p_graphics, JR.get(this, :basicColor)])
        try do
            JR.lset(f, :nextPointX, 0)
            JR.lset(f, :nextPointY, 0)
            JR.lset(f, :nextPoint, nil)
            JR.lset(f, :point, nil)
            l_currentPointsFrame = JR.aget(JR.get(this, :currentPoints), JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, []))
            l_size = JR.alength(l_currentPointsFrame)
            JR.lset(f, :index, JR.int32(l_size - 2))
            JR.jwhile(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn ->
                JR.lset(f, :nextPoint, JR.aget(l_currentPointsFrame, JR.lget(f, :index)))
                JR.lset(f, :point, JR.aget(l_currentPointsFrame, JR.int32(JR.lget(f, :index) + 1)))
                JR.lset(f, :nextPointX, JR.aget(JR.lget(f, :nextPoint), 0))
                JR.lset(f, :nextPointY, JR.aget(JR.lget(f, :nextPoint), 1))
                if (JR.lget(f, :nextPointX) != 1000) do
                    JR.call(p_graphics, :jm_drawLine, [JR.int32(JR.aget(JR.lget(f, :point), 0) + p_x), JR.int32(JR.aget(JR.lget(f, :point), 1) + p_y), JR.int32(JR.lget(f, :nextPointX) + p_x), JR.int32(JR.lget(f, :nextPointY) + p_y)])
                else
                    JR.lpostinc(f, :index, -1, :int32)
                end
            end)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "paintVectors", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(RotationAnimation, :jm_paintXY, [this, a1, a2, a3])


  def jm_getPoints(this, p_frame) when is_integer(p_frame) do
    _ = this
    JR.aget(JR.get(this, :currentPoints), p_frame)
  end

  def jm_getPoints(this, a1), do: JR.scall(RotationAnimation, :jm_getPoints, [this, a1])


  def jm_setPoints(this, p_currentPoints) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :currentPoints, p_currentPoints)
        JR.rput(this, :circularIndexUtil, CircularIndexUtil.jm_createInstance(JR.alength(JR.get(this, :currentPoints))))
    end)
  end


  def jm_getBasicColorP(this) do
    _ = this
    JR.scall(RotationAnimation, :jm_getBasicColorP, [this])
  end


  def jm_setBasicColorP(this, p_basicColor) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(RotationAnimation, :jm_setBasicColorP, [this, p_basicColor])
    end)
  end
end


