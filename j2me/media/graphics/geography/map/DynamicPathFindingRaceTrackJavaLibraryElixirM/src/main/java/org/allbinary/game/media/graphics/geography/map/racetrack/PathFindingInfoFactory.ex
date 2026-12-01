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
# package org.allbinary.game.media.graphics.geography.map.racetrack

defmodule PathFindingInfoFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: BasePathFindingInfoFactory
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(:jm_initMax, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :MAX_DIRECTIONS, 0)
    JR.put(this, :pathFindingInfo, nil)
    JR.put(this, :basicGeographicMapGraph, nil)
    JR.put(this, :basicGeographicMapPathFinder, nil)
    JR.put(this, :pathFinderGraphVisitorFactoryInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :MAX_DIRECTIONS, 4)
        
        
        
        
    nil
  end


  def jm_getInstance() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, PathFindingInfoFactory.jstatic_instance()})
    end)
  end


  def jm_initMax(p_max) when is_integer(p_max) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :max, p_max)
        PathFindingInfoFactory.jstatic_set_instance(PathFindingInfoFactory.jnew(SimplePathFinderGraphVisitorFactory.jnew(1, 1, J.Integer.jstatic_MAX_VALUE()), JR.lget(f, :max)))
    end)
  end

  def jm_initMax(a1), do: JR.scall(BasePathFindingInfoFactory, :jm_initMax, [a1])


  def jnew(p_pathFinderGraphVisitorFactoryInterface, p_max) when is_integer(p_max) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_pathFinderGraphVisitorFactoryInterface, p_max)
    this
  end

  def jinit(this, p_pathFinderGraphVisitorFactoryInterface, p_max) when is_integer(p_max) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :pathFinderGraphVisitorFactoryInterface, p_pathFinderGraphVisitorFactoryInterface)
      JR.lset(f, :max, p_max)
      BasePathFindingInfoFactory.jinit(this)
      jinitfields(this)
        JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
        PreLogUtil.jm_put("Using Dynamic Path Finding", this, JR.get(JR.lget(f, :commonStrings), :GET_INSTANCE))
        JR.put(this, :basicGeographicMapPathFinder, BasicGeographicMapPathFinder.jnew(JR.lget(f, :max)))
        JR.put(this, :pathFindingInfo, PathFindingInfo.jnew(PathFindingNodeCostInfoFactory.jnew(JR.lget(f, :max)), BasicArrayListS.jnew(1), BasicArrayListS.jnew(1)))
        JR.put(this, :basicGeographicMapGraph, BasicGeographicMapGraph.jnew(JR.call(JR.get(this, :pathFindingInfo), :jm_getPathFindingNodeCostInfoFactoryInterface, [])))
        JR.put(this, :pathFinderGraphVisitorFactoryInterface, JR.lget(f, :pathFinderGraphVisitorFactoryInterface))
    end)
  end


  def jm_getInstancePathFindingInfo(this, p_geographicMapInterface, p_mapArray) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
      JR.lset(f, :mapArray, p_mapArray)
        JR.lset(f, :pathFindingInfo, PathFindingInfo.jnew(JR.call(JR.get(this, :pathFindingInfo), :jm_getPathFindingNodeCostInfoFactoryInterface, []), BasicArrayListS.jnew(1), BasicArrayListS.jnew(1)))
        JR.call(RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance(), :jm_init, [])
        JR.call(this, :jm_init, [JR.lget(f, :geographicMapInterface), JR.lget(f, :pathFindingInfo), JR.lget(f, :mapArray)])
        JR.call(JR.get(this, :basicGeographicMapPathFinder), :jm_init, [JR.lget(f, :geographicMapInterface), JR.get(this, :basicGeographicMapGraph), JR.call(JR.get(this, :pathFinderGraphVisitorFactoryInterface), :jm_getInstance, [JR.lget(f, :geographicMapInterface)])])
        JR.call(JR.lget(f, :pathFindingInfo), :jm_setPathFinder, [JR.get(this, :basicGeographicMapPathFinder)])
        throw({:jreturn, JR.lget(f, :pathFindingInfo)})
    end)
  end


  def jm_init(this, p_geographicMapInterface, p_pathFindingInfo, p_mapArray) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
      JR.lset(f, :pathFindingInfo, p_pathFindingInfo)
      JR.lset(f, :mapArray, p_mapArray)
        JR.scall(BasePathFindingInfoFactory, :jm_init, [this, JR.lget(f, :geographicMapInterface), JR.lget(f, :pathFindingInfo), JR.lget(f, :mapArray)])
        JR.call(this, :jm_buildPathFindingNodes, [JR.lget(f, :geographicMapInterface), JR.lget(f, :pathFindingInfo), JR.lget(f, :mapArray)])
    end)
  end


  def jm_buildPathFindingNodesForCellPosition(this, p_geographicMapInterface, p_pathFindingInfo, p_mapArray, p_cellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
      JR.lset(f, :pathFindingInfo, p_pathFindingInfo)
      JR.lset(f, :mapArray, p_mapArray)
      JR.lset(f, :cellPosition, p_cellPosition)
        JR.lset(f, :geographicMapCellPositionFactory, JR.call(JR.lget(f, :geographicMapInterface), :jm_getGeographicMapCellPositionFactory, []))
        JR.lset(f, :cellTypeId, JR.aget(JR.aget(JR.lget(f, :mapArray), JR.call(JR.lget(f, :cellPosition), :jm_getRow, [])), JR.call(JR.lget(f, :cellPosition), :jm_getColumn, [])))
        JR.lset(f, :geographicMapCellType, JR.call(GeographicMapCellTypeFactory.jm_getInstance(), :jm_get, [JR.call(JR.lget(f, :geographicMapInterface), :jm_getCellTypeFromMapCellTypeInt, [JR.lget(f, :cellTypeId)])]))
        JR.lset(f, :raceTrackGeographicMapCellType, JR.lget(f, :geographicMapCellType))
        JR.lset(f, :allBinaryTiledLayer, JR.call(JR.lget(f, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []))
        JR.lset(f, :pathFindingNodeCostInfoFactoryInterface, JR.call(JR.lget(f, :pathFindingInfo), :jm_getPathFindingNodeCostInfoFactoryInterface, []))
        JR.lset(f, :basicGeographicMapUtil, BasicGeographicMapUtil.jm_getInstance())
        JR.lset(f, :row, 0)
        JR.lset(f, :column, 0)
        JR.lset(f, :goingToGeographicMapCellPosition, nil)
        JR.lset(f, :costFromStart, 0)
        JR.lset(f, :costToEnd, 0)
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.get(this, :MAX_DIRECTIONS)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
            JR.lset(f, :row, JR.call(JR.lget(f, :basicGeographicMapUtil), :jm_getBorderingRow, [JR.lget(f, :index), JR.lget(f, :cellPosition)]))
            JR.lset(f, :column, JR.call(JR.lget(f, :basicGeographicMapUtil), :jm_getBorderingColumn, [JR.lget(f, :index), JR.lget(f, :cellPosition)]))
            if ((((JR.lget(f, :row) < JR.call(JR.lget(f, :allBinaryTiledLayer), :jm_getRows, [])) && (JR.lget(f, :column) < JR.call(JR.lget(f, :allBinaryTiledLayer), :jm_getColumns, []))) && (JR.lget(f, :row) >= 0)) && (JR.lget(f, :column) >= 0)) do
                JR.lset(f, :goingToGeographicMapCellPosition, JR.call(JR.lget(f, :geographicMapCellPositionFactory), :jm_getAt, [JR.lget(f, :column), JR.lget(f, :row)]))
                JR.lset(f, :costFromStart, JR.call(JR.lget(f, :raceTrackGeographicMapCellType), :jm_getTravelCost, []))
                JR.lset(f, :costToEnd, JR.lget(f, :costFromStart))
                JR.call(JR.lget(f, :pathFindingNodeCostInfoFactoryInterface), :jm_create, [JR.lget(f, :geographicMapInterface), JR.lget(f, :goingToGeographicMapCellPosition), JR.lget(f, :cellPosition), JR.lget(f, :costFromStart), JR.lget(f, :costToEnd)])
            end
        end)
    end)
  end


  def jm_buildPathFindingNodes(this, p_geographicMapInterface, p_pathFindingInfo, p_mapArray) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
      JR.lset(f, :pathFindingInfo, p_pathFindingInfo)
      JR.lset(f, :mapArray, p_mapArray)
        JR.lset(f, :geographicMapCellPositionFactory, JR.call(JR.lget(f, :geographicMapInterface), :jm_getGeographicMapCellPositionFactory, []))
        JR.lset(f, :allBinaryTiledLayer, JR.call(JR.lget(f, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []))
        JR.lset(f, :totalColumns, JR.call(JR.lget(f, :allBinaryTiledLayer), :jm_getColumns, []))
        JR.lset(f, :totalRows, JR.call(JR.lget(f, :allBinaryTiledLayer), :jm_getRows, []))
        JR.lset(f, :column, 0)
        JR.jfor(fn -> (JR.lget(f, :column) < JR.lget(f, :totalColumns)) end, fn -> JR.lpostinc(f, :column, 1) end, fn ->
            JR.lset(f, :row, 0)
            JR.jfor(fn -> (JR.lget(f, :row) < JR.lget(f, :totalRows)) end, fn -> JR.lpostinc(f, :row, 1) end, fn ->
                JR.call(this, :jm_buildPathFindingNodesForCellPosition, [JR.lget(f, :geographicMapInterface), JR.lget(f, :pathFindingInfo), JR.lget(f, :mapArray), JR.call(JR.lget(f, :geographicMapCellPositionFactory), :jm_getAt, [JR.lget(f, :column), JR.lget(f, :row)])])
            end)
        end)
    end)
  end
end


