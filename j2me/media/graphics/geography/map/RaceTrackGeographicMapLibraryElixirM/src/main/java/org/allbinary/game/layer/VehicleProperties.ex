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
# package org.allbinary.game.layer

defmodule VehicleProperties do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setVehicleFrictionProperties), do: VehicleFrictionProperties
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :velocityProperties, nil)
    JR.put(this, :vehicleFrictionProperties, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_velocityProperties, p_vehicleFrictionProperties) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_velocityProperties, p_vehicleFrictionProperties)
    this
  end

  def jinit(this, p_velocityProperties, p_vehicleFrictionProperties) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :velocityProperties, p_velocityProperties)
      JR.lset(f, :vehicleFrictionProperties, p_vehicleFrictionProperties)
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :velocityProperties, JR.lget(f, :velocityProperties))
        JR.put(this, :vehicleFrictionProperties, JR.lget(f, :vehicleFrictionProperties))
    end)
  end


  def jm_getVehicleFrictionProperties(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :vehicleFrictionProperties)})
    end)
  end


  def jm_setVehicleFrictionProperties(this, p_vehicleFrictionProperties) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :vehicleFrictionProperties, p_vehicleFrictionProperties)
        JR.put(this, :vehicleFrictionProperties, JR.lget(f, :vehicleFrictionProperties))
    end)
  end


  def jm_getVelocityProperties(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :velocityProperties)})
    end)
  end
end


