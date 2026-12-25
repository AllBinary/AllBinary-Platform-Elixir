# Generated Code Do Not Modify
# package org.allbinary.animation

defmodule NullRotationAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: RotationAnimation
  def jstatic_method?(:jm_createTotalAngle, 3), do: true
  def jstatic_method?(:jm_createQuarter, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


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


  def jm_createTotalAngle(p_angleInfo, p_totalAngle, p_animationBehavior) when is_integer(p_totalAngle) do
    NullRotationAnimation.jnew(p_angleInfo, CircularIndexUtil.jm_createInstance(JR.idiv(p_totalAngle, JR.call(JR.call(p_angleInfo, :jm_getAngleIncrementInfo, []), :jm_getAngleIncrement, []))), p_animationBehavior)
  end

  def jm_createTotalAngle(a1, a2, a3), do: JR.scall(RotationAnimation, :jm_createTotalAngle, [a1, a2, a3])


  def jm_createQuarter(p_animationBehavior) do
    NullRotationAnimation.jnew(AngleInfo.jm_getInstance(JR.get(AngleFactory.jm_getInstance(), :QUARTER_TOTAL_ANGLE)), CircularIndexUtil.jm_createInstance(4), p_animationBehavior)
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
        RotationAnimation.jinit(this, p_angleInfo, p_circularIndexUtil, p_animationBehavior)
        NullRotationAnimation.jinitfields(this)
    end)
  end


  def jm_getAnimationSize(this) do
    _ = this
    0
  end
end


