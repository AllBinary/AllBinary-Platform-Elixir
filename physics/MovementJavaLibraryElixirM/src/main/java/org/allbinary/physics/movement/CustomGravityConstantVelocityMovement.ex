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

defmodule CustomGravityConstantVelocityMovement do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicConstantVelocityMovement
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_process), do: AllBinaryGameLayer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :customGravity, 0)
    JR.put(this, :gravityUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :gravityUtil, GravityUtil.jm_getInstance())
    nil
  end


  def jnew(p_speedBasicDecimal, p_customGravity) when is_integer(p_customGravity) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_speedBasicDecimal, p_customGravity)
    this
  end

  def jinit(this, p_speedBasicDecimal, p_customGravity) when is_integer(p_customGravity) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicConstantVelocityMovement.jinit(this, p_speedBasicDecimal, VelocityProperties.jnew(JR.int32(JR.call(p_speedBasicDecimal, :jm_getUnscaled, [])), JR.int32(JR.call(p_speedBasicDecimal, :jm_getUnscaled, []))))
        CustomGravityConstantVelocityMovement.jinitfields(this)
        JR.put(this, :customGravity, p_customGravity)
    end)
  end


  def jm_process(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(BasicConstantVelocityMovement, :jm_process, [this, p_layer])
        JR.call(JR.get(this, :gravityUtil), :jm_process, [JR.call(this, :jm_getVelocityProperties, []), JR.get(this, :customGravity)])
        l_velocityProperties = JR.call(this, :jm_getVelocityProperties, [])
        JR.call(l_velocityProperties, :jm_limitMaxYForwardVelocity, [])
    end)
  end
end


