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
# package org.allbinary.physics.movement

defmodule DelayedConstantVelocityMovement do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicConstantVelocityMovement
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_process), do: AllBinaryGameLayer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :timeDelayHelper, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :timeDelayHelper, TimeDelayHelper.jnew(60))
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
        DelayedConstantVelocityMovement.jinitfields(this)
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
        if JR.call(JR.get(this, :timeDelayHelper), :jm_isTime, [JR.get(GameTickTimeDelayHelperFactory.jm_getInstance(), :startTime)]) do
            JR.scall(BasicConstantVelocityMovement, :jm_process, [this, p_layer])
        end
    end)
  end
end


