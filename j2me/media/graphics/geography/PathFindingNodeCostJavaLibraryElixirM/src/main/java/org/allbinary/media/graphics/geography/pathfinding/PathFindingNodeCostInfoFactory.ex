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
    JR.put(this, :pathFindingNodeCostInfoAdjacencyList, nil)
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
        JR.rput(this, :pathFindingNodeCostInfoAdjacencyList, JR.anew_of(p_max, fn -> JR.anew(p_max, nil) end))
    end)
  end


  def jm_create(this, p_geographicMapInterface, p_goingToGeographicMapCellPosition, p_geographicMapCellPosition, p_costFromStart, p_costToEnd) when is_integer(p_costFromStart) and is_integer(p_costToEnd) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_getInstance, [p_goingToGeographicMapCellPosition, p_geographicMapCellPosition, p_costFromStart, p_costToEnd])
    end)
  end

  def jm_create(this, a1, a2, a3, a4, a5), do: JR.scall(PathFindingNodeCostInfoFactoryBase, :jm_create, [this, a1, a2, a3, a4, a5])


  def jm_getInstance(this, p_goingToGeographicMapCellPosition, p_geographicMapCellPosition, p_costFromStart, p_costToEnd) when is_integer(p_costFromStart) and is_integer(p_costToEnd) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :pathFindingNodeCostInfo, JR.call(this, :jm_getInstance, [p_goingToGeographicMapCellPosition, p_geographicMapCellPosition]))
        if (JR.lget(f, :pathFindingNodeCostInfo) == nil) do
            JR.lset(f, :pathFindingNodeCostInfo, PathFindingNodeCostInfo.jnew(p_costFromStart, p_costToEnd))
            JR.call(JR.lget(f, :pathFindingNodeCostInfo), :jm_setCalculatedTotalCost, [])
            JR.aset(JR.aget(JR.get(this, :pathFindingNodeCostInfoAdjacencyList), JR.call(p_geographicMapCellPosition, :jm_getId, [])), JR.call(p_goingToGeographicMapCellPosition, :jm_getId, []), JR.lget(f, :pathFindingNodeCostInfo))
        else
            JR.call(JR.lget(f, :pathFindingNodeCostInfo), :jm_setCostFromStart, [p_costFromStart])
            JR.call(JR.lget(f, :pathFindingNodeCostInfo), :jm_setCostToEnd, [p_costToEnd])
            JR.call(JR.lget(f, :pathFindingNodeCostInfo), :jm_setCalculatedTotalCost, [])
        end
        throw({:jreturn, JR.lget(f, :pathFindingNodeCostInfo)})
    end)
  end

  def jm_getInstance(this, a1, a2, a3, a4), do: JR.scall(PathFindingNodeCostInfoFactoryBase, :jm_getInstance, [this, a1, a2, a3, a4])


  def jm_getInstance(this, p_goingToFromGeographicMapCellPosition, p_geographicMapCellPosition) do
    _ = this
    JR.aget(JR.aget(JR.get(this, :pathFindingNodeCostInfoAdjacencyList), JR.call(p_geographicMapCellPosition, :jm_getId, [])), JR.call(p_goingToFromGeographicMapCellPosition, :jm_getId, []))
  end


  def jm_getTotalCost(this, p_geographicMapInterface, p_comingFromGeographicMapCellPosition, p_geographicMapCellPosition) do
    _ = this
    JR.get(JR.call(this, :jm_getInstance, [p_comingFromGeographicMapCellPosition, p_geographicMapCellPosition]), :totalCostP)
  end
end


