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

  def jrc(), do: 1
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
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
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
        BasePathFinderGraphVisitor.jinit(this, p_geographicMapInterface, p_edgeMinimum, p_minPathWeight, p_maxPathWeight)
        PathFinderGraphHackVisitor.jinitfields(this)
    end)
  end


  def jm_visit(this, p_graph, p_startPathFindingNodeList, p_endPathFindingNodeList) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_fixStart(this, p_graph, p_startPathFindingNodeList)
        __MODULE__.jm_fixEnd(this, p_graph, p_endPathFindingNodeList)
        __MODULE__.jm_fixOverPassEdges(this, p_graph)
    end)
  end


  def jm_fixStart(this, p_graph, p_startPathFindingNodeList) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_geographicMapCellPositionFactory = JR.call(JR.get(this, :geographicMapInterface), :jm_getGeographicMapCellPositionFactory, [])
        l_tiledLayer = JR.call(JR.get(this, :geographicMapInterface), :jm_getAllBinaryTiledLayer, [])
        (jloop_n73045 = fn jloop_n73045, l_index ->
          if (l_index >= 0) do
            l_startPathFindingNode = JR.call(p_startPathFindingNodeList, :jm_get, [l_index])
            l_geographicMapCellPosition = JR.get(l_startPathFindingNode, :geographicMapCellPosition)
            l_column = JR.call(l_geographicMapCellPosition, :jm_getColumn, [])
            l_row = JR.call(l_geographicMapCellPosition, :jm_getRow, [])
            l_nextRow = JR.int32(l_row + 1)
            if JR.call(l_tiledLayer, :jm_isOnTileLayer, [l_column, l_nextRow]) do
                l_geographicMapCellPositionNeighbor = JR.call(l_geographicMapCellPositionFactory, :jm_getAt, [l_column, l_nextRow])
                JR.call(p_graph, :jm_removeEdge, [l_geographicMapCellPosition, l_geographicMapCellPositionNeighbor])
            end
            jloop_n73045.(jloop_n73045, JR.int32(l_index - 1))
          end
        end
        jloop_n73045.(jloop_n73045, JR.int32(JR.call(p_startPathFindingNodeList, :jm_size, []) - 1)))
    end)
  end


  def jm_fixEnd(this, p_graph, p_endPathFindingNodeList) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_geographicMapCellPositionFactory = JR.call(JR.get(this, :geographicMapInterface), :jm_getGeographicMapCellPositionFactory, [])
        l_tiledLayer = JR.call(JR.get(this, :geographicMapInterface), :jm_getAllBinaryTiledLayer, [])
        (jloop_n73702 = fn jloop_n73702, l_index ->
          if (l_index >= 0) do
            l_endPathFindingNode = JR.call(p_endPathFindingNodeList, :jm_get, [l_index])
            l_geographicMapCellPosition = JR.get(l_endPathFindingNode, :geographicMapCellPosition)
            JR.call(p_graph, :jm_addVertex, [l_geographicMapCellPosition])
            l_column = JR.call(l_geographicMapCellPosition, :jm_getColumn, [])
            l_row = JR.call(l_geographicMapCellPosition, :jm_getRow, [])
            l_nextRow = JR.int32(l_row + 1)
            if JR.call(l_tiledLayer, :jm_isOnTileLayer, [l_column, l_nextRow]) do
                l_geographicMapCellPositionNeighbor = JR.call(l_geographicMapCellPositionFactory, :jm_getAt, [l_column, l_nextRow])
                JR.call(p_graph, :jm_addEdge, [l_geographicMapCellPosition, l_geographicMapCellPositionNeighbor])
            end
            jloop_n73702.(jloop_n73702, JR.int32(l_index - 1))
          end
        end
        jloop_n73702.(jloop_n73702, JR.int32(JR.call(p_endPathFindingNodeList, :jm_size, []) - 1)))
    end)
  end


  def jm_fixOverPassEdges(this, p_graph) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_geographicMapCellPositionFactory = JR.call(JR.get(this, :geographicMapInterface), :jm_getGeographicMapCellPositionFactory, [])
        l_raceTrackGeographicMap = JR.get(this, :geographicMapInterface)
        l_CellPositionArray = JR.call(JR.call(l_raceTrackGeographicMap, :jm_getRaceTrackData, []), :jm_getOverPassGeographicMapCellPositionArray, [])
        (jloop_n74450 = fn jloop_n74450, l_index ->
          if (l_index >= 0) do
            l_overPassGeographicMapCellPosition = JR.aget(l_CellPositionArray, l_index)
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Fixing Over Pass: " <> JR.str(JR.call(l_overPassGeographicMapCellPosition, :jm_getColumn, [])) <> ", " <> JR.str(JR.call(l_overPassGeographicMapCellPosition, :jm_getRow, [])), this, "fixOverPassEdges"])
            l_underPassGeographicMapCellPosition = JR.call(l_geographicMapCellPositionFactory, :jm_getAt, [JR.call(l_overPassGeographicMapCellPosition, :jm_getColumn, []), JR.call(l_overPassGeographicMapCellPosition, :jm_getRow, [])])
            l_rightUnderPassGeographicMapCellPosition = JR.call(l_geographicMapCellPositionFactory, :jm_getAt, [JR.int32(JR.call(l_overPassGeographicMapCellPosition, :jm_getColumn, []) + 1), JR.call(l_overPassGeographicMapCellPosition, :jm_getRow, [])])
            l_leftUnderPassGeographicMapCellPosition = JR.call(l_geographicMapCellPositionFactory, :jm_getAt, [JR.int32(JR.call(l_overPassGeographicMapCellPosition, :jm_getColumn, []) - 1), JR.call(l_overPassGeographicMapCellPosition, :jm_getRow, [])])
            JR.call(p_graph, :jm_removeEdge, [l_underPassGeographicMapCellPosition, l_rightUnderPassGeographicMapCellPosition])
            JR.call(p_graph, :jm_removeEdge, [l_underPassGeographicMapCellPosition, l_leftUnderPassGeographicMapCellPosition])
            JR.call(p_graph, :jm_addVertex, [l_overPassGeographicMapCellPosition])
            JR.call(p_graph, :jm_addEdge, [l_overPassGeographicMapCellPosition, l_rightUnderPassGeographicMapCellPosition])
            JR.call(p_graph, :jm_addEdge, [l_overPassGeographicMapCellPosition, l_leftUnderPassGeographicMapCellPosition])
            jloop_n74450.(jloop_n74450, JR.int32(l_index - 1))
          end
        end
        jloop_n74450.(jloop_n74450, JR.int32(JR.alength(l_CellPositionArray) - 1)))
    end)
  end


  def jm_fixPath(this, p_startPathFindingNodeList, p_endPathFindingNodeList, p_pathList) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n75194 = fn jloop_n75194, l_index ->
          if (l_index >= 0) do
            l_endPathFindingNode = JR.call(p_endPathFindingNodeList, :jm_get, [l_index])
            l_startPathFindingNode = JR.call(p_startPathFindingNodeList, :jm_get, [l_index])
            if JR.call(BasicGeographicMapUtil.jm_getInstance(), :jm_isSameCellPosition, [JR.get(l_startPathFindingNode, :geographicMapCellPosition), JR.get(l_endPathFindingNode, :geographicMapCellPosition)]) do
                if JR.call(p_pathList, :jm_remove, [JR.get(l_endPathFindingNode, :geographicMapCellPosition)]) do
                    JR.call(p_pathList, :jm_remove, [JR.get(l_startPathFindingNode, :geographicMapCellPosition)])
                    JR.call(p_pathList, :jm_addAt, [0, JR.get(l_startPathFindingNode, :geographicMapCellPosition)])
                end
            end
            jloop_n75194.(jloop_n75194, JR.int32(l_index - 1))
          end
        end
        jloop_n75194.(jloop_n75194, JR.int32(JR.call(p_startPathFindingNodeList, :jm_size, []) - 1)))
        __MODULE__.jm_removeOverPassEdges(this, p_pathList)
    end)
  end


  def jm_removeOverPassEdges(this, p_pathList) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_geographicMapCellPositionFactory = JR.call(JR.get(this, :geographicMapInterface), :jm_getGeographicMapCellPositionFactory, [])
        l_raceTrackGeographicMap = JR.get(this, :geographicMapInterface)
        l_CellPositionArray = JR.call(JR.call(l_raceTrackGeographicMap, :jm_getRaceTrackData, []), :jm_getOverPassGeographicMapCellPositionArray, [])
        (jloop_n75895 = fn jloop_n75895, l_index ->
          if (l_index >= 0) do
            l_overPassGeographicMapCellPosition = JR.aget(l_CellPositionArray, l_index)
            l_underPassGeographicMapCellPosition = JR.call(l_geographicMapCellPositionFactory, :jm_getAt, [JR.call(l_overPassGeographicMapCellPosition, :jm_getColumn, []), JR.call(l_overPassGeographicMapCellPosition, :jm_getRow, [])])
            l_indexOf = JR.call(p_pathList, :jm_indexOf, [l_overPassGeographicMapCellPosition])
            if (l_indexOf != -1) do
                JR.call(p_pathList, :jm_set, [l_indexOf, l_underPassGeographicMapCellPosition])
            end
            jloop_n75895.(jloop_n75895, JR.int32(l_index - 1))
          end
        end
        jloop_n75895.(jloop_n75895, JR.int32(JR.alength(l_CellPositionArray) - 1)))
    end)
  end


  def jm_isValid(this, p_graphPath) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (((JR.call(JR.call(p_graphPath, :jm_getEdgeList, []), :jm_size, []) > JR.get(this, :edgeMinimum)) && (JR.call(p_graphPath, :jm_getWeight, []) < JR.get(this, :maxPathWeight))) && (JR.call(p_graphPath, :jm_getWeight, []) > JR.get(this, :minPathWeight))) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end
end


