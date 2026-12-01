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
# package org.allbinary.media.graphics.geography.map.racetrack

defmodule RaceTrackFrictionProperties do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :ROAD_FRICTION_NOMINATOR, 0)
    JR.put(this, :GROUND_FRICTION_NOMINATOR, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_roadFriction, p_groundFriction) when is_integer(p_roadFriction) and is_integer(p_groundFriction) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_roadFriction, p_groundFriction)
    this
  end

  def jinit(this, p_roadFriction, p_groundFriction) when is_integer(p_roadFriction) and is_integer(p_groundFriction) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :roadFriction, p_roadFriction)
      JR.lset(f, :groundFriction, p_groundFriction)
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :ROAD_FRICTION_NOMINATOR, (FrictionData.jm_getFrictionDenominator() - JR.lget(f, :roadFriction)))
        JR.put(this, :GROUND_FRICTION_NOMINATOR, (FrictionData.jm_getFrictionDenominator() - JR.lget(f, :groundFriction)))
    end)
  end


  def jm_getRoadFrictionNominator(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :ROAD_FRICTION_NOMINATOR)})
    end)
  end


  def jm_getGroundFrictionNominator(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :GROUND_FRICTION_NOMINATOR)})
    end)
  end
end


