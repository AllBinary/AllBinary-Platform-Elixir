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

defmodule RaceTrackGeographicMapCellType do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: GeographicMapCellType
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :name, nil)
    JR.put(this, :travelCost, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_name, p_type, p_travelCost, p_reset) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_type) and is_integer(p_travelCost) and is_integer(p_reset) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_type, p_travelCost, p_reset)
    this
  end

  def jinit(this, p_name, p_type, p_travelCost, p_reset) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_type) and is_integer(p_travelCost) and is_integer(p_reset) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :name, p_name)
      JR.lset(f, :type, p_type)
      JR.lset(f, :travelCost, p_travelCost)
      JR.lset(f, :reset, p_reset)
        GeographicMapCellType.jinit(this, JR.lget(f, :type), JR.lget(f, :reset))
        RaceTrackGeographicMapCellType.jinitfields(this)
        JR.put(this, :name, JR.lget(f, :name))
        JR.put(this, :travelCost, JR.lget(f, :travelCost))
    end)
  end


  def jm_getTravelCost(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :travelCost)})
    end)
  end
end


