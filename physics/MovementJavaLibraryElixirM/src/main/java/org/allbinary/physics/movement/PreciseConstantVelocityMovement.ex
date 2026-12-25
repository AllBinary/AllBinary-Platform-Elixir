# Generated Code Do Not Modify
# package org.allbinary.physics.movement

defmodule PreciseConstantVelocityMovement do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicConstantVelocityMovement
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_process), do: AllBinaryGameLayer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :accumulatedX, 0)
    JR.put(this, :accumulatedY, 0)
    JR.put(this, :accumulatedZ, 0)
    JR.put(this, :factorValue, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        JR.put(this, :factorValue, JR.get(ScaleFactorFactory.jm_getInstance(), :DEFAULT_SCALE_VALUE))
    nil
  end


  def jnew(p_basicDecimal, p_velocityProperties) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_basicDecimal, p_velocityProperties)
    this
  end

  def jinit(this, p_basicDecimal, p_velocityProperties) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicConstantVelocityMovement.jinit(this, p_basicDecimal, p_velocityProperties)
        PreciseConstantVelocityMovement.jinitfields(this)
    end)
  end


  def jm_init(this, p_speedBasicDecimal, p_angle, p_otherAngle) when is_integer(p_angle) and is_integer(p_otherAngle) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_init(this, a1, a2, a3), do: JR.scall(BasicConstantVelocityMovement, :jm_init, [this, a1, a2, a3])


  def jm_process(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_mathUtil = MathUtil.jm_getInstance()
        l_velocityProperties = JR.call(this, :jm_getVelocityProperties, [])
        JR.put(this, :accumulatedX, JR.int32((JR.int64(JR.get(this, :accumulatedX) + JR.call(JR.call(l_velocityProperties, :jm_getVelocityXBasicDecimalP, []), :jm_getUnscaled, [])))))
        JR.put(this, :accumulatedY, JR.int32((JR.int64(JR.get(this, :accumulatedY) + JR.call(JR.call(l_velocityProperties, :jm_getVelocityYBasicDecimalP, []), :jm_getUnscaled, [])))))
        JR.put(this, :accumulatedZ, JR.int32((JR.int64(JR.get(this, :accumulatedZ) + JR.call(JR.call(l_velocityProperties, :jm_getVelocityZBasicDecimalP, []), :jm_getUnscaled, [])))))
        JR.call(p_layer, :jm_moveDXYZ, [JR.idiv(JR.get(this, :accumulatedX), JR.get(this, :factorValue)), JR.idiv(JR.get(this, :accumulatedY), JR.get(this, :factorValue)), JR.idiv(JR.get(this, :accumulatedZ), JR.get(this, :factorValue))])
        if (JR.call(l_mathUtil, :jm_abs, [JR.get(this, :accumulatedX)]) > JR.get(this, :factorValue)) do
            JR.put(this, :accumulatedX, 0)
        end
        if (JR.call(l_mathUtil, :jm_abs, [JR.get(this, :accumulatedY)]) > JR.get(this, :factorValue)) do
            JR.put(this, :accumulatedY, 0)
        end
        if (JR.call(l_mathUtil, :jm_abs, [JR.get(this, :accumulatedZ)]) > JR.get(this, :factorValue)) do
            JR.put(this, :accumulatedZ, 0)
        end
    end)
  end
end


