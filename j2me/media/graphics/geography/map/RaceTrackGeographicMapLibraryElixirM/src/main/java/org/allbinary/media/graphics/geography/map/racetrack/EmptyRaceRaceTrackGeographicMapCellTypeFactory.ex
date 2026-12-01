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

defmodule EmptyRaceRaceTrackGeographicMapCellTypeFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: RaceTrackGeographicMapCellTypeFactory
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instanceC(), do: JR.static_get(__MODULE__, :instanceC, fn -> EmptyRaceRaceTrackGeographicMapCellTypeFactory.jnew() end)
  def jstatic_set_instanceC(value), do: JR.static_put(__MODULE__, :instanceC, value)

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


  def jm_getInstance() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, EmptyRaceRaceTrackGeographicMapCellTypeFactory.jstatic_instanceC()})
    end)
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      RaceTrackGeographicMapCellTypeFactory.jinit(this)
      jinitfields(this)
        JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
        JR.put(this, :EMPTY_CELL_TYPE, RaceTrackGeographicMapCellType.jnew(JR.get(JR.lget(f, :commonStrings), :EMPTY), 0, JR.get(PathFindingNodeCostInfoData.jm_getInstance(), :MAX_NODE_COST), 1))
        JR.put(this, :EASY_CELL_TYPE, RaceTrackGeographicMapCellType.jnew("Easy", 19, 1, 0))
        JR.put(this, :FINISH_LINE_ROAD_CELL_TYPE, JR.get(this, :DEFAULT_FINISH_LINE_ROAD_CELL_TYPE))
    end)
  end
end


