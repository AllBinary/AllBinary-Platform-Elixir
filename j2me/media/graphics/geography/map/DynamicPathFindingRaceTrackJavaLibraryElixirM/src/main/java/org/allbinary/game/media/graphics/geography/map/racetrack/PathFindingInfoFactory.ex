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

  def jrc(), do: 1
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
    PathFindingInfoFactory.jstatic_instance()
  end


  def jm_initMax(p_max) when is_integer(p_max) do
    JR.method(fn ->
      _ = nil
        PathFindingInfoFactory.jstatic_set_instance(PathFindingInfoFactory.jnew(SimplePathFinderGraphVisitorFactory.jnew(1, 1, J.Integer.jstatic_MAX_VALUE()), p_max))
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
      BasePathFindingInfoFactory.jinit(this)
      jinitfields(this)
        l_commonStrings = CommonStrings.jm_getInstance()
        PreLogUtil.jm_put("Using Dynamic Path Finding", this, JR.get(l_commonStrings, :GET_INSTANCE))
        JR.rput(this, :basicGeographicMapPathFinder, BasicGeographicMapPathFinder.jnew(p_max))
        JR.rput(this, :pathFindingInfo, PathFindingInfo.jnew(PathFindingNodeCostInfoFactory.jnew(p_max), BasicArrayListS.jnew(1), BasicArrayListS.jnew(1)))
        JR.rput(this, :basicGeographicMapGraph, BasicGeographicMapGraph.jnew(JR.call(JR.get(this, :pathFindingInfo), :jm_getPathFindingNodeCostInfoFactoryInterface, [])))
        JR.rput(this, :pathFinderGraphVisitorFactoryInterface, p_pathFinderGraphVisitorFactoryInterface)
    end)
  end


  def jm_getInstancePathFindingInfo(this, p_geographicMapInterface, p_mapArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_pathFindingInfo = PathFindingInfo.jnew(JR.call(JR.get(this, :pathFindingInfo), :jm_getPathFindingNodeCostInfoFactoryInterface, []), BasicArrayListS.jnew(1), BasicArrayListS.jnew(1))
        JR.call(RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance(), :jm_init, [])
        JR.call(this, :jm_init, [p_geographicMapInterface, l_pathFindingInfo, p_mapArray])
        JR.call(JR.get(this, :basicGeographicMapPathFinder), :jm_init, [p_geographicMapInterface, JR.get(this, :basicGeographicMapGraph), JR.call(JR.get(this, :pathFinderGraphVisitorFactoryInterface), :jm_getInstance, [p_geographicMapInterface])])
        JR.call(l_pathFindingInfo, :jm_setPathFinder, [JR.get(this, :basicGeographicMapPathFinder)])
        throw({:jreturn, l_pathFindingInfo})
    end)
  end


  def jm_init(this, p_geographicMapInterface, p_pathFindingInfo, p_mapArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(BasePathFindingInfoFactory, :jm_init, [this, p_geographicMapInterface, p_pathFindingInfo, p_mapArray])
        __MODULE__.jm_buildPathFindingNodes(this, p_geographicMapInterface, p_pathFindingInfo, p_mapArray)
    end)
  end


  def jm_buildPathFindingNodesForCellPosition(this, p_geographicMapInterface, p_pathFindingInfo, p_mapArray, p_cellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_geographicMapCellPositionFactory = JR.call(p_geographicMapInterface, :jm_getGeographicMapCellPositionFactory, [])
        l_cellTypeId = JR.aget(JR.aget(p_mapArray, JR.call(p_cellPosition, :jm_getRow, [])), JR.call(p_cellPosition, :jm_getColumn, []))
        l_geographicMapCellType = JR.call(GeographicMapCellTypeFactory.jm_getInstance(), :jm_get, [JR.call(p_geographicMapInterface, :jm_getCellTypeFromMapCellTypeInt, [l_cellTypeId])])
        l_raceTrackGeographicMapCellType = l_geographicMapCellType
        l_allBinaryTiledLayer = JR.call(p_geographicMapInterface, :jm_getAllBinaryTiledLayer, [])
        l_pathFindingNodeCostInfoFactoryInterface = JR.call(p_pathFindingInfo, :jm_getPathFindingNodeCostInfoFactoryInterface, [])
        l_basicGeographicMapUtil = BasicGeographicMapUtil.jm_getInstance()
        JR.lset(f, :row, 0)
        JR.lset(f, :column, 0)
        JR.lset(f, :goingToGeographicMapCellPosition, nil)
        JR.lset(f, :costFromStart, 0)
        JR.lset(f, :costToEnd, 0)
        (jloop_n72939 = fn jloop_n72939, l_index ->
          if (l_index < JR.get(this, :MAX_DIRECTIONS)) do
            JR.lset(f, :row, JR.call(l_basicGeographicMapUtil, :jm_getBorderingRow, [l_index, p_cellPosition]))
            JR.lset(f, :column, JR.call(l_basicGeographicMapUtil, :jm_getBorderingColumn, [l_index, p_cellPosition]))
            if ((((JR.lget(f, :row) < JR.call(l_allBinaryTiledLayer, :jm_getRows, [])) && (JR.lget(f, :column) < JR.call(l_allBinaryTiledLayer, :jm_getColumns, []))) && (JR.lget(f, :row) >= 0)) && (JR.lget(f, :column) >= 0)) do
                JR.lset(f, :goingToGeographicMapCellPosition, JR.call(l_geographicMapCellPositionFactory, :jm_getAt, [JR.lget(f, :column), JR.lget(f, :row)]))
                JR.lset(f, :costFromStart, JR.call(l_raceTrackGeographicMapCellType, :jm_getTravelCost, []))
                JR.lset(f, :costToEnd, JR.lget(f, :costFromStart))
                JR.call(l_pathFindingNodeCostInfoFactoryInterface, :jm_create, [p_geographicMapInterface, JR.lget(f, :goingToGeographicMapCellPosition), p_cellPosition, JR.lget(f, :costFromStart), JR.lget(f, :costToEnd)])
            end
            jloop_n72939.(jloop_n72939, JR.int32(l_index + 1))
          end
        end
        jloop_n72939.(jloop_n72939, 0))
    end)
  end


  def jm_buildPathFindingNodes(this, p_geographicMapInterface, p_pathFindingInfo, p_mapArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_geographicMapCellPositionFactory = JR.call(p_geographicMapInterface, :jm_getGeographicMapCellPositionFactory, [])
        l_allBinaryTiledLayer = JR.call(p_geographicMapInterface, :jm_getAllBinaryTiledLayer, [])
        l_totalColumns = JR.call(l_allBinaryTiledLayer, :jm_getColumns, [])
        l_totalRows = JR.call(l_allBinaryTiledLayer, :jm_getRows, [])
        (jloop_n73768 = fn jloop_n73768, l_column ->
          if (l_column < l_totalColumns) do
            (jloop_n73776 = fn jloop_n73776, l_row ->
              if (l_row < l_totalRows) do
                __MODULE__.jm_buildPathFindingNodesForCellPosition(this, p_geographicMapInterface, p_pathFindingInfo, p_mapArray, JR.call(l_geographicMapCellPositionFactory, :jm_getAt, [l_column, l_row]))
                jloop_n73776.(jloop_n73776, JR.int32(l_row + 1))
              end
            end
            jloop_n73776.(jloop_n73776, 0))
            jloop_n73768.(jloop_n73768, JR.int32(l_column + 1))
          end
        end
        jloop_n73768.(jloop_n73768, 0))
    end)
  end
end


