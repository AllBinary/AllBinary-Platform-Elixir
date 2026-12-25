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
# package org.allbinary.media.graphics.geography.pathfinding

defmodule PathFindingNodeCostInfoFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: PathFindingNodeCostInfoFactoryBase
  def jstatic_method?(_, _), do: false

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


  def jnew(p_max) when is_integer(p_max) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_max)
    this
  end

  def jinit(this, p_max) when is_integer(p_max) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      PathFindingNodeCostInfoFactoryBase.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_create(this, p_geographicMapInterface, p_goingToGeographicMapCellPosition, p_geographicMapCellPosition, p_costFromStart, p_costToEnd) when is_integer(p_costFromStart) and is_integer(p_costToEnd) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_create(this, a1, a2, a3, a4, a5), do: JR.scall(PathFindingNodeCostInfoFactoryBase, :jm_create, [this, a1, a2, a3, a4, a5])


  def jm_getTotalCost(this, p_geographicMapInterface, p_comingFromGeographicMapCellPosition, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_geographicMapCellType = JR.call(p_geographicMapInterface, :jm_getCellTypeAt, [p_comingFromGeographicMapCellPosition])
        l_geographicMapCellType2 = JR.call(p_geographicMapInterface, :jm_getCellTypeAt, [p_geographicMapCellPosition])
        l_raceTrackGeographicMapCellType = l_geographicMapCellType
        l_raceTrackGeographicMapCellType2 = l_geographicMapCellType2
        throw({:jreturn, JR.int64(JR.call(l_raceTrackGeographicMapCellType, :jm_getTravelCost, []) + JR.call(l_raceTrackGeographicMapCellType2, :jm_getTravelCost, []))})
    end)
  end
end


