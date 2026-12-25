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

  def jrc(), do: 1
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
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :ROAD_FRICTION_NOMINATOR, JR.int32(FrictionData.jm_getFrictionDenominator() - p_roadFriction))
        JR.put(this, :GROUND_FRICTION_NOMINATOR, JR.int32(FrictionData.jm_getFrictionDenominator() - p_groundFriction))
    end)
  end


  def jm_getRoadFrictionNominator(this) do
    _ = this
    JR.get(this, :ROAD_FRICTION_NOMINATOR)
  end


  def jm_getGroundFrictionNominator(this) do
    _ = this
    JR.get(this, :GROUND_FRICTION_NOMINATOR)
  end
end


