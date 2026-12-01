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

  def jsuper(), do: BasicConstantVelocityMovement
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
        
        JR.put(this, :gravityUtil, GravityUtil.jm_getInstance())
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
      JR.lset(f, :speedBasicDecimal, p_speedBasicDecimal)
      JR.lset(f, :customGravity, p_customGravity)
        BasicConstantVelocityMovement.jinit(this, JR.lget(f, :speedBasicDecimal), VelocityProperties.jnew(JR.int32(JR.call(JR.lget(f, :speedBasicDecimal), :jm_getUnscaled, [])), JR.int32(JR.call(JR.lget(f, :speedBasicDecimal), :jm_getUnscaled, []))))
        CustomGravityConstantVelocityMovement.jinitfields(this)
        JR.put(this, :customGravity, JR.lget(f, :customGravity))
    end)
  end


  def jm_process(this, p_layer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :layer, p_layer)
        JR.scall(BasicConstantVelocityMovement, :jm_process, [this, JR.lget(f, :layer)])
        JR.call(JR.get(this, :gravityUtil), :jm_process, [JR.call(this, :jm_getVelocityProperties, []), JR.get(this, :customGravity)])
        JR.lset(f, :velocityProperties, JR.call(this, :jm_getVelocityProperties, []))
        JR.call(JR.lget(f, :velocityProperties), :jm_limitMaxYForwardVelocity, [])
    end)
  end
end


