# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.physics.velocity

defmodule VelocityBehaviorBase do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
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

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_reduce(this, p_velocityProperties, p_nominator, p_denominator) when is_integer(p_nominator) and is_integer(p_denominator) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :velocityProperties, p_velocityProperties)
      JR.lset(f, :nominator, p_nominator)
      JR.lset(f, :denominator, p_denominator)
        nil
    end)
  end


  def jm_reduceX(this, p_velocityProperties, p_nominator, p_denominator) when is_integer(p_nominator) and is_integer(p_denominator) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :velocityProperties, p_velocityProperties)
      JR.lset(f, :nominator, p_nominator)
      JR.lset(f, :denominator, p_denominator)
        nil
    end)
  end


  def jm_reduceY(this, p_velocityProperties, p_nominator, p_denominator) when is_integer(p_nominator) and is_integer(p_denominator) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :velocityProperties, p_velocityProperties)
      JR.lset(f, :nominator, p_nominator)
      JR.lset(f, :denominator, p_denominator)
        nil
    end)
  end
end


