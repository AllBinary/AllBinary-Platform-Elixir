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

defmodule PathFinderGraphHackVisitor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: BasePathFinderGraphVisitor
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_fixOverPassEdges), do: SimpleWeightedGraph
  def jparam_type(:jm_removeOverPassEdges), do: BasicArrayList
  def jparam_type(:jm_isValid), do: GraphPath
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
    nil
  end


  def jnew(p_geographicMapInterface, p_edgeMinimum, p_minPathWeight, p_maxPathWeight) when is_integer(p_edgeMinimum) and is_integer(p_minPathWeight) and is_integer(p_maxPathWeight) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_geographicMapInterface, p_edgeMinimum, p_minPathWeight, p_maxPathWeight)
    this
  end

  def jinit(this, p_geographicMapInterface, p_edgeMinimum, p_minPathWeight, p_maxPathWeight) when is_integer(p_edgeMinimum) and is_integer(p_minPathWeight) and is_integer(p_maxPathWeight) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
      JR.lset(f, :edgeMinimum, p_edgeMinimum)
      JR.lset(f, :minPathWeight, p_minPathWeight)
      JR.lset(f, :maxPathWeight, p_maxPathWeight)
        BasePathFinderGraphVisitor.jinit(this, JR.lget(f, :geographicMapInterface), JR.lget(f, :edgeMinimum), JR.lget(f, :minPathWeight), JR.lget(f, :maxPathWeight))
        PathFinderGraphHackVisitor.jinitfields(this)
    end)
  end


  def jm_visit(this, p_graph, p_startPathFindingNodeList, p_endPathFindingNodeList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graph, p_graph)
      JR.lset(f, :startPathFindingNodeList, p_startPathFindingNodeList)
      JR.lset(f, :endPathFindingNodeList, p_endPathFindingNodeList)
        JR.call(this, :jm_fixStart, [JR.lget(f, :graph), JR.lget(f, :startPathFindingNodeList)])
        JR.call(this, :jm_fixEnd, [JR.lget(f, :graph), JR.lget(f, :endPathFindingNodeList)])
        JR.call(this, :jm_fixOverPassEdges, [JR.lget(f, :graph)])
    end)
  end


  def jm_fixStart(this, p_graph, p_startPathFindingNodeList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graph, p_graph)
      JR.lset(f, :startPathFindingNodeList, p_startPathFindingNodeList)
        JR.lset(f, :geographicMapCellPositionFactory, JR.call(JR.get(this, :geographicMapInterface), :jm_getGeographicMapCellPositionFactory, []))
        JR.lset(f, :tiledLayer, JR.call(JR.get(this, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []))
        JR.lset(f, :index, JR.int32(JR.call(JR.lget(f, :startPathFindingNodeList), :jm_size, []) - 1))
        JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
            JR.lset(f, :startPathFindingNode, JR.call(JR.lget(f, :startPathFindingNodeList), :jm_get, [JR.lget(f, :index)]))
            JR.lset(f, :geographicMapCellPosition, JR.get(JR.lget(f, :startPathFindingNode), :geographicMapCellPosition))
            JR.lset(f, :column, JR.call(JR.lget(f, :geographicMapCellPosition), :jm_getColumn, []))
            JR.lset(f, :row, JR.call(JR.lget(f, :geographicMapCellPosition), :jm_getRow, []))
            JR.lset(f, :nextRow, JR.int32(JR.lget(f, :row) + 1))
            if JR.call(JR.lget(f, :tiledLayer), :jm_isOnTileLayer, [JR.lget(f, :column), JR.lget(f, :nextRow)]) do
                JR.lset(f, :geographicMapCellPositionNeighbor, JR.call(JR.lget(f, :geographicMapCellPositionFactory), :jm_getAt, [JR.lget(f, :column), JR.lget(f, :nextRow)]))
                JR.call(JR.lget(f, :graph), :jm_removeEdge, [JR.lget(f, :geographicMapCellPosition), JR.lget(f, :geographicMapCellPositionNeighbor)])
            end
        end)
    end)
  end


  def jm_fixEnd(this, p_graph, p_endPathFindingNodeList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graph, p_graph)
      JR.lset(f, :endPathFindingNodeList, p_endPathFindingNodeList)
        JR.lset(f, :geographicMapCellPositionFactory, JR.call(JR.get(this, :geographicMapInterface), :jm_getGeographicMapCellPositionFactory, []))
        JR.lset(f, :tiledLayer, JR.call(JR.get(this, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []))
        JR.lset(f, :index, JR.int32(JR.call(JR.lget(f, :endPathFindingNodeList), :jm_size, []) - 1))
        JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
            JR.lset(f, :endPathFindingNode, JR.call(JR.lget(f, :endPathFindingNodeList), :jm_get, [JR.lget(f, :index)]))
            JR.lset(f, :geographicMapCellPosition, JR.get(JR.lget(f, :endPathFindingNode), :geographicMapCellPosition))
            JR.call(JR.lget(f, :graph), :jm_addVertex, [JR.lget(f, :geographicMapCellPosition)])
            JR.lset(f, :column, JR.call(JR.lget(f, :geographicMapCellPosition), :jm_getColumn, []))
            JR.lset(f, :row, JR.call(JR.lget(f, :geographicMapCellPosition), :jm_getRow, []))
            JR.lset(f, :nextRow, JR.int32(JR.lget(f, :row) + 1))
            if JR.call(JR.lget(f, :tiledLayer), :jm_isOnTileLayer, [JR.lget(f, :column), JR.lget(f, :nextRow)]) do
                JR.lset(f, :geographicMapCellPositionNeighbor, JR.call(JR.lget(f, :geographicMapCellPositionFactory), :jm_getAt, [JR.lget(f, :column), JR.lget(f, :nextRow)]))
                JR.call(JR.lget(f, :graph), :jm_addEdge, [JR.lget(f, :geographicMapCellPosition), JR.lget(f, :geographicMapCellPositionNeighbor)])
            end
        end)
    end)
  end


  def jm_fixOverPassEdges(this, p_graph) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graph, p_graph)
        JR.lset(f, :geographicMapCellPositionFactory, JR.call(JR.get(this, :geographicMapInterface), :jm_getGeographicMapCellPositionFactory, []))
        JR.lset(f, :raceTrackGeographicMap, JR.get(this, :geographicMapInterface))
        JR.lset(f, :CellPositionArray, JR.call(JR.call(JR.lget(f, :raceTrackGeographicMap), :jm_getRaceTrackData, []), :jm_getOverPassGeographicMapCellPositionArray, []))
        JR.lset(f, :index, JR.int32(JR.alength(JR.lget(f, :CellPositionArray)) - 1))
        JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
            JR.lset(f, :overPassGeographicMapCellPosition, JR.aget(JR.lget(f, :CellPositionArray), JR.lget(f, :index)))
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Fixing Over Pass: " <> JR.str(JR.call(JR.lget(f, :overPassGeographicMapCellPosition), :jm_getColumn, [])) <> ", " <> JR.str(JR.call(JR.lget(f, :overPassGeographicMapCellPosition), :jm_getRow, [])), this, "fixOverPassEdges"])
            JR.lset(f, :underPassGeographicMapCellPosition, JR.call(JR.lget(f, :geographicMapCellPositionFactory), :jm_getAt, [JR.call(JR.lget(f, :overPassGeographicMapCellPosition), :jm_getColumn, []), JR.call(JR.lget(f, :overPassGeographicMapCellPosition), :jm_getRow, [])]))
            JR.lset(f, :rightUnderPassGeographicMapCellPosition, JR.call(JR.lget(f, :geographicMapCellPositionFactory), :jm_getAt, [JR.add(JR.call(JR.lget(f, :overPassGeographicMapCellPosition), :jm_getColumn, []), 1), JR.call(JR.lget(f, :overPassGeographicMapCellPosition), :jm_getRow, [])]))
            JR.lset(f, :leftUnderPassGeographicMapCellPosition, JR.call(JR.lget(f, :geographicMapCellPositionFactory), :jm_getAt, [(JR.call(JR.lget(f, :overPassGeographicMapCellPosition), :jm_getColumn, []) - 1), JR.call(JR.lget(f, :overPassGeographicMapCellPosition), :jm_getRow, [])]))
            JR.call(JR.lget(f, :graph), :jm_removeEdge, [JR.lget(f, :underPassGeographicMapCellPosition), JR.lget(f, :rightUnderPassGeographicMapCellPosition)])
            JR.call(JR.lget(f, :graph), :jm_removeEdge, [JR.lget(f, :underPassGeographicMapCellPosition), JR.lget(f, :leftUnderPassGeographicMapCellPosition)])
            JR.call(JR.lget(f, :graph), :jm_addVertex, [JR.lget(f, :overPassGeographicMapCellPosition)])
            JR.call(JR.lget(f, :graph), :jm_addEdge, [JR.lget(f, :overPassGeographicMapCellPosition), JR.lget(f, :rightUnderPassGeographicMapCellPosition)])
            JR.call(JR.lget(f, :graph), :jm_addEdge, [JR.lget(f, :overPassGeographicMapCellPosition), JR.lget(f, :leftUnderPassGeographicMapCellPosition)])
        end)
    end)
  end


  def jm_fixPath(this, p_startPathFindingNodeList, p_endPathFindingNodeList, p_pathList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :startPathFindingNodeList, p_startPathFindingNodeList)
      JR.lset(f, :endPathFindingNodeList, p_endPathFindingNodeList)
      JR.lset(f, :pathList, p_pathList)
        JR.lset(f, :index, JR.int32(JR.call(JR.lget(f, :startPathFindingNodeList), :jm_size, []) - 1))
        JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
            JR.lset(f, :endPathFindingNode, JR.call(JR.lget(f, :endPathFindingNodeList), :jm_get, [JR.lget(f, :index)]))
            JR.lset(f, :startPathFindingNode, JR.call(JR.lget(f, :startPathFindingNodeList), :jm_get, [JR.lget(f, :index)]))
            if JR.call(BasicGeographicMapUtil.jm_getInstance(), :jm_isSameCellPosition, [JR.get(JR.lget(f, :startPathFindingNode), :geographicMapCellPosition), JR.get(JR.lget(f, :endPathFindingNode), :geographicMapCellPosition)]) do
                if JR.call(JR.lget(f, :pathList), :jm_remove, [JR.get(JR.lget(f, :endPathFindingNode), :geographicMapCellPosition)]) do
                    JR.call(JR.lget(f, :pathList), :jm_remove, [JR.get(JR.lget(f, :startPathFindingNode), :geographicMapCellPosition)])
                    JR.call(JR.lget(f, :pathList), :jm_addAt, [0, JR.get(JR.lget(f, :startPathFindingNode), :geographicMapCellPosition)])
                end
            end
        end)
        JR.call(this, :jm_removeOverPassEdges, [JR.lget(f, :pathList)])
    end)
  end


  def jm_removeOverPassEdges(this, p_pathList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pathList, p_pathList)
        JR.lset(f, :geographicMapCellPositionFactory, JR.call(JR.get(this, :geographicMapInterface), :jm_getGeographicMapCellPositionFactory, []))
        JR.lset(f, :raceTrackGeographicMap, JR.get(this, :geographicMapInterface))
        JR.lset(f, :CellPositionArray, JR.call(JR.call(JR.lget(f, :raceTrackGeographicMap), :jm_getRaceTrackData, []), :jm_getOverPassGeographicMapCellPositionArray, []))
        JR.lset(f, :index, JR.int32(JR.alength(JR.lget(f, :CellPositionArray)) - 1))
        JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
            JR.lset(f, :overPassGeographicMapCellPosition, JR.aget(JR.lget(f, :CellPositionArray), JR.lget(f, :index)))
            JR.lset(f, :underPassGeographicMapCellPosition, JR.call(JR.lget(f, :geographicMapCellPositionFactory), :jm_getAt, [JR.call(JR.lget(f, :overPassGeographicMapCellPosition), :jm_getColumn, []), JR.call(JR.lget(f, :overPassGeographicMapCellPosition), :jm_getRow, [])]))
            JR.lset(f, :indexOf, JR.call(JR.lget(f, :pathList), :jm_indexOf, [JR.lget(f, :overPassGeographicMapCellPosition)]))
            if (JR.lget(f, :indexOf) != -1) do
                JR.call(JR.lget(f, :pathList), :jm_set, [JR.lget(f, :indexOf), JR.lget(f, :underPassGeographicMapCellPosition)])
            end
        end)
    end)
  end


  def jm_isValid(this, p_graphPath) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphPath, p_graphPath)
        if (((JR.call(JR.call(JR.lget(f, :graphPath), :jm_getEdgeList, []), :jm_size, []) > JR.get(this, :edgeMinimum)) && (JR.call(JR.lget(f, :graphPath), :jm_getWeight, []) < JR.get(this, :maxPathWeight))) && (JR.call(JR.lget(f, :graphPath), :jm_getWeight, []) > JR.get(this, :minPathWeight))) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end
end


