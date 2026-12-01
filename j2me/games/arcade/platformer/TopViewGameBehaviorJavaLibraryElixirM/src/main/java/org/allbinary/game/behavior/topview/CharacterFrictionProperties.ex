# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.behavior.topview

defmodule CharacterFrictionProperties do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: FrictionProperties
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :WATER_FRICTION_NOMINATOR, 0)
    JR.put(this, :AIR_FRICTION_NOMINATOR, 0)
    JR.put(this, :COLLISION_FRICTION_NOMINATOR, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_airFriction, p_waterFriction, p_collisionFriction) when is_integer(p_airFriction) and is_integer(p_waterFriction) and is_integer(p_collisionFriction) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_airFriction, p_waterFriction, p_collisionFriction)
    this
  end

  def jinit(this, p_airFriction, p_waterFriction, p_collisionFriction) when is_integer(p_airFriction) and is_integer(p_waterFriction) and is_integer(p_collisionFriction) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :airFriction, p_airFriction)
      JR.lset(f, :waterFriction, p_waterFriction)
      JR.lset(f, :collisionFriction, p_collisionFriction)
      FrictionProperties.jinit(this)
      jinitfields(this)
        JR.put(this, :AIR_FRICTION_NOMINATOR, (FrictionData.jm_getFrictionDenominator() - JR.lget(f, :airFriction)))
        JR.put(this, :COLLISION_FRICTION_NOMINATOR, (FrictionData.jm_getFrictionDenominator() - JR.lget(f, :collisionFriction)))
        JR.put(this, :WATER_FRICTION_NOMINATOR, (FrictionData.jm_getFrictionDenominator() - JR.lget(f, :waterFriction)))
    end)
  end


  def jm_getWATER_FRICTION_NOMINATOR(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :WATER_FRICTION_NOMINATOR)})
    end)
  end


  def jm_getAIR_FRICTION_NOMINATOR(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :AIR_FRICTION_NOMINATOR)})
    end)
  end


  def jm_getCOLLISION_FRICTION_NOMINATOR(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :COLLISION_FRICTION_NOMINATOR)})
    end)
  end
end


