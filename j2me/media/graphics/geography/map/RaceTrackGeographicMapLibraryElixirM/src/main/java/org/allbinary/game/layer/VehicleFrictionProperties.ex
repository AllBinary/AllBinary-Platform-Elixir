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

defmodule VehicleFrictionProperties do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: FrictionProperties
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :TIRE_FRICTION_NOMINATOR, 0)
    JR.put(this, :BRAKE_FRICTION_NOMINATOR, 0)
    JR.put(this, :AIR_FRICTION_NOMINATOR, 0)
    JR.put(this, :CRASH_FRICTION_NOMINATOR, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_tireFriction, p_brakeFriction, p_airFriction, p_crashFriction) when is_integer(p_tireFriction) and is_integer(p_brakeFriction) and is_integer(p_airFriction) and is_integer(p_crashFriction) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_tireFriction, p_brakeFriction, p_airFriction, p_crashFriction)
    this
  end

  def jinit(this, p_tireFriction, p_brakeFriction, p_airFriction, p_crashFriction) when is_integer(p_tireFriction) and is_integer(p_brakeFriction) and is_integer(p_airFriction) and is_integer(p_crashFriction) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      FrictionProperties.jinit(this)
      jinitfields(this)
        JR.put(this, :TIRE_FRICTION_NOMINATOR, JR.int32(FrictionData.jm_getFrictionDenominator() - p_tireFriction))
        JR.put(this, :BRAKE_FRICTION_NOMINATOR, JR.int32(FrictionData.jm_getFrictionDenominator() - p_brakeFriction))
        JR.put(this, :AIR_FRICTION_NOMINATOR, JR.int32(FrictionData.jm_getFrictionDenominator() - p_airFriction))
        JR.put(this, :CRASH_FRICTION_NOMINATOR, JR.int32(FrictionData.jm_getFrictionDenominator() - p_crashFriction))
    end)
  end


  def jm_getTireFrictionNominator(this) do
    _ = this
    JR.get(this, :TIRE_FRICTION_NOMINATOR)
  end


  def jm_getBrakeFrictionNominator(this) do
    _ = this
    JR.get(this, :BRAKE_FRICTION_NOMINATOR)
  end


  def jm_getAirFrictionNominator(this) do
    _ = this
    JR.get(this, :AIR_FRICTION_NOMINATOR)
  end


  def jm_getCrashFrictionNominator(this) do
    _ = this
    JR.get(this, :CRASH_FRICTION_NOMINATOR)
  end
end


