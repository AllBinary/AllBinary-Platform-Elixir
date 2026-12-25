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
# package org.allbinary.media.graphics.geography.pathfinding

defmodule PathFinder do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GeographicPathFinderBase
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_init), do: BasicGeographicMap
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :basicArrayListUtil, nil)
    JR.put(this, :mathUtil, nil)
    JR.put(this, :openPriorityQueue, nil)
    JR.put(this, :closedSet, nil)
    JR.put(this, :geographicMapInterface, nil)
    JR.put(this, :costArray, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :basicArrayListUtil, BasicArrayListUtil.jm_getInstance())
        JR.rput(this, :mathUtil, MathUtil.jm_getInstance())
        JR.rput(this, :openPriorityQueue, ABPriorityQueue.jnew())
        JR.rput(this, :closedSet, ABHashSet.jnew())
        JR.rput(this, :geographicMapInterface, JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT))
        JR.rput(this, :costArray, PathFindingNodeCost.jstatic_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY())
    nil
  end

  def jinit(this) do
    GeographicPathFinderBase.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_init(this, p_geographicMapInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.rput(this, :geographicMapInterface, p_geographicMapInterface)
        l_tiledLayer = JR.call(p_geographicMapInterface, :jm_getAllBinaryTiledLayer, [])
        JR.rput(this, :costArray, JR.anew_of(JR.call(l_tiledLayer, :jm_getColumns, []), fn -> JR.anew(JR.call(l_tiledLayer, :jm_getRows, []), nil) end))
        l_basicGeographicMapCellPositionFactory = JR.call(p_geographicMapInterface, :jm_getGeographicMapCellPositionFactory, [])
        JR.lset(f, :node, nil)
        l_sizeX = JR.alength(JR.get(this, :costArray))
        l_sizeY = JR.alength(JR.aget(JR.get(this, :costArray), 0))
        (jloop_n71875 = fn jloop_n71875, l_column ->
          if (l_column < l_sizeX) do
            (jloop_n71883 = fn jloop_n71883, l_row ->
              if (l_row < l_sizeY) do
                l_geographicMapCellType = JR.call(p_geographicMapInterface, :jm_getCellTypeAt, [JR.call(l_basicGeographicMapCellPositionFactory, :jm_getAt, [l_column, l_row])])
                l_raceTrackGeographicMapCellType = l_geographicMapCellType
                JR.lset(f, :node, PathFindingNodeCost.jnew(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT), JR.call(l_basicGeographicMapCellPositionFactory, :jm_getAt, [l_column, l_row]), PathFindingNodeCostInfo.jnew(JR.call(l_raceTrackGeographicMapCellType, :jm_getTravelCost, []), -1)))
                JR.aset(JR.aget(JR.get(this, :costArray), l_column), l_row, JR.lget(f, :node))
                jloop_n71883.(jloop_n71883, JR.int32(l_row + 1))
              end
            end
            jloop_n71883.(jloop_n71883, 0))
            jloop_n71875.(jloop_n71875, JR.int32(l_column + 1))
          end
        end
        jloop_n71875.(jloop_n71875, 0))
    end)
  end


  def jm_searchTotalPath(this, p_startPathFindingNodeList, p_endPathFindingNodeList, p_totalPaths) when is_integer(p_totalPaths) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            throw({:jreturn, JR.call(this, :jm_search, [JR.call(p_startPathFindingNodeList, :jm_get, [0]), JR.call(p_endPathFindingNodeList, :jm_get, [0])])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, "search", JR.lget(f, :e)])
            throw({:jreturn, JR.call(JR.get(this, :basicArrayListUtil), :jm_getImmutableInstance, [])})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_searchTotalPath(this, a1, a2, a3), do: JR.scall(GeographicPathFinderBase, :jm_searchTotalPath, [this, a1, a2, a3])


  def jm_searchTotalPathN(this, p_startPathFindingNodeList, p_endPathFindingNodeList, p_totalPaths, p_multipassState) when is_integer(p_totalPaths) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(p_multipassState, :step) == 0) do
            JR.postinc(p_multipassState, :step, 1, :int32)
        else
            if (JR.get(p_multipassState, :step) == 1) do
            JR.call(this, :jm_searchStart, [JR.call(p_startPathFindingNodeList, :jm_get, [0]), JR.call(p_endPathFindingNodeList, :jm_get, [0]), p_multipassState])
        else
            if (JR.get(p_multipassState, :step) == 2) do
            throw({:jreturn, JR.call(this, :jm_searchN, [JR.call(p_startPathFindingNodeList, :jm_get, [0]), JR.call(p_endPathFindingNodeList, :jm_get, [0]), p_multipassState])})
        end
        end
        end
        throw({:jreturn, JR.call(JR.get(this, :basicArrayListUtil), :jm_getImmutableInstance, [])})
    end)
  end

  def jm_searchTotalPathN(this, a1, a2, a3, a4), do: JR.scall(GeographicPathFinderBase, :jm_searchTotalPathN, [this, a1, a2, a3, a4])


  def jm_search(this, p_startPathFindingNode, p_endPathFindingNode) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_list = JR.call(this, :jm_findPath, [JR.get(p_startPathFindingNode, :geographicMapCellPosition), JR.get(p_endPathFindingNode, :geographicMapCellPosition)])
        l_pathList = BasicArrayListD.jnew()
        JR.call(l_pathList, :jm_add, [l_list])
        throw({:jreturn, l_pathList})
    end)
  end


  def jm_searchStart(this, p_startPathFindingNode, p_endPathFindingNode, p_multipassState) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_findPathStart, [JR.get(p_startPathFindingNode, :geographicMapCellPosition), JR.get(p_endPathFindingNode, :geographicMapCellPosition), p_multipassState])
    end)
  end


  def jm_searchN(this, p_startPathFindingNode, p_endPathFindingNode, p_multipassState) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_list = JR.call(this, :jm_findPathEnd, [JR.get(p_startPathFindingNode, :geographicMapCellPosition), JR.get(p_endPathFindingNode, :geographicMapCellPosition), p_multipassState])
        if (l_list == nil) do
            throw({:jreturn, JR.call(JR.get(this, :basicArrayListUtil), :jm_getImmutableInstance, [])})
        end
        l_pathList = BasicArrayListD.jnew()
        JR.call(l_pathList, :jm_add, [l_list])
        JR.put(p_multipassState, :iteration, 0)
        JR.put(p_multipassState, :step, 0)
        throw({:jreturn, l_pathList})
    end)
  end


  def jm_findPath(this, p_start, p_target) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :openPriorityQueue), :jm_clear, [])
        JR.call(JR.get(this, :closedSet), :jm_clear, [])
        JR.lset(f, :discoveryCalculation, 0)
        JR.lset(f, :node, nil)
        l_targetColumn = JR.call(p_target, :jm_getColumn, [])
        l_targetRow = JR.call(p_target, :jm_getRow, [])
        l_sizeX = JR.alength(JR.get(this, :costArray))
        l_sizeY = JR.alength(JR.aget(JR.get(this, :costArray), 0))
        (jloop_n74439 = fn jloop_n74439, l_column ->
          if (l_column < l_sizeX) do
            (jloop_n74447 = fn jloop_n74447, l_row ->
              if (l_row < l_sizeY) do
                JR.lset(f, :discoveryCalculation, JR.int64(JR.call(JR.get(this, :mathUtil), :jm_abs, [JR.int32(l_column - l_targetColumn)]) + JR.call(JR.get(this, :mathUtil), :jm_abs, [JR.int32(l_row - l_targetRow)])))
                JR.lset(f, :node, JR.aget(JR.aget(JR.get(this, :costArray), l_column), l_row))
                JR.put(JR.get(JR.lget(f, :node), :pathFindingNodeCostInfoP), :totalCostP, 0)
                JR.put(JR.get(JR.lget(f, :node), :pathFindingNodeCostInfoP), :costToEndP, JR.lget(f, :discoveryCalculation))
                jloop_n74447.(jloop_n74447, JR.int32(l_row + 1))
              end
            end
            jloop_n74447.(jloop_n74447, 0))
            jloop_n74439.(jloop_n74439, JR.int32(l_column + 1))
          end
        end
        jloop_n74439.(jloop_n74439, 0))
        l_startNode = JR.aget(JR.aget(JR.get(this, :costArray), JR.call(p_start, :jm_getColumn, [])), JR.call(p_start, :jm_getRow, []))
        JR.call(JR.get(this, :openPriorityQueue), :jm_add, [l_startNode])
        l_geographicMapInterface = JR.get(this, :geographicMapInterface)
        l_basicGeographicMapCellPositionFactory = JR.call(l_geographicMapInterface, :jm_getGeographicMapCellPositionFactory, [])
        l_allBinaryTiledLayer = JR.call(l_geographicMapInterface, :jm_getAllBinaryTiledLayer, [])
        l_targetNode = JR.aget(JR.aget(JR.get(this, :costArray), JR.call(p_target, :jm_getColumn, [])), JR.call(p_target, :jm_getRow, []))
        JR.lset(f, :current, nil)
        JR.jdo(fn ->
            JR.lset(f, :current, JR.call(JR.get(this, :openPriorityQueue), :jm_poll, []))
            JR.call(JR.get(this, :closedSet), :jm_add, [JR.lget(f, :current)])
            if JR.call(JR.lget(f, :current), :jm_equals, [l_targetNode]) do
                throw({:jreturn, __MODULE__.jm_extractPath(this, p_start, JR.lget(f, :current))})
            end
            JR.lset(f, :neighbor, nil)
            JR.lset(f, :neighborInfo, nil)
            JR.lset(f, :calculatedCost, 0)
            JR.lset(f, :column, JR.int32(JR.call(JR.get(JR.lget(f, :current), :geographicMapCellPosition), :jm_getColumn, []) - 1))
            JR.jfor(fn -> (JR.lget(f, :column) < JR.int32(JR.call(JR.get(JR.lget(f, :current), :geographicMapCellPosition), :jm_getColumn, []) + 2)) end, fn -> JR.lpostinc(f, :column, 1, :int32) end, fn ->
                JR.lset(f, :row, JR.int32(JR.call(JR.get(JR.lget(f, :current), :geographicMapCellPosition), :jm_getRow, []) - 1))
                JR.jfor(fn -> (JR.lget(f, :row) < JR.int32(JR.call(JR.get(JR.lget(f, :current), :geographicMapCellPosition), :jm_getRow, []) + 2)) end, fn -> JR.lpostinc(f, :row, 1, :int32) end, fn ->
                    if (((((JR.lget(f, :column) > 0) && (JR.lget(f, :row) > 0)) && (JR.lget(f, :column) < JR.call(l_allBinaryTiledLayer, :jm_getColumns, []))) && (JR.lget(f, :row) < JR.call(l_allBinaryTiledLayer, :jm_getRows, []))) && JR.call(l_geographicMapInterface, :jm_isOnMap, [JR.call(l_basicGeographicMapCellPositionFactory, :jm_getAt, [JR.lget(f, :column), JR.lget(f, :row)])])) do
                        JR.lset(f, :neighbor, JR.aget(JR.aget(JR.get(this, :costArray), JR.lget(f, :column)), JR.lget(f, :row)))
                        if JR.call(JR.get(this, :closedSet), :jm_contains, [JR.lget(f, :neighbor)]) do
                            throw(:jcontinue)
                        end
                        JR.lset(f, :neighborInfo, JR.get(JR.lget(f, :neighbor), :pathFindingNodeCostInfoP))
                        JR.lset(f, :calculatedCost, JR.int64(JR.int64(JR.get(JR.lget(f, :neighborInfo), :costToEndP) + JR.get(JR.lget(f, :neighborInfo), :costFromStartP)) + JR.get(JR.get(JR.lget(f, :current), :pathFindingNodeCostInfoP), :totalCostP)))
                        if ((JR.lget(f, :calculatedCost) < JR.get(JR.lget(f, :neighborInfo), :totalCostP)) || !JR.call(JR.get(this, :openPriorityQueue), :jm_contains, [JR.lget(f, :neighbor)])) do
                            JR.put(JR.lget(f, :neighborInfo), :totalCostP, JR.lget(f, :calculatedCost))
                            JR.rput(JR.lget(f, :neighbor), :parent, JR.lget(f, :current))
                            if !JR.call(JR.get(this, :openPriorityQueue), :jm_contains, [JR.lget(f, :neighbor)]) do
                                if JR.call(l_geographicMapInterface, :jm_isOfFourDirections, [JR.get(JR.lget(f, :current), :geographicMapCellPosition), JR.get(JR.lget(f, :neighbor), :geographicMapCellPosition)]) do
                                    JR.call(JR.get(this, :openPriorityQueue), :jm_add, [JR.lget(f, :neighbor)])
                                end
                            end
                        end
                    end
                end)
            end)
        end, fn -> !JR.call(JR.get(this, :openPriorityQueue), :jm_isEmpty, []) end)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_findPathStart(this, p_start, p_target, p_multipassState) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :openPriorityQueue), :jm_clear, [])
        JR.call(JR.get(this, :closedSet), :jm_clear, [])
        JR.lset(f, :discoveryCalculation, 0)
        JR.lset(f, :node, nil)
        l_targetColumn = JR.call(p_target, :jm_getColumn, [])
        l_targetRow = JR.call(p_target, :jm_getRow, [])
        l_sizeX = JR.alength(JR.get(this, :costArray))
        l_sizeY = JR.alength(JR.aget(JR.get(this, :costArray), 0))
        (jloop_n76814 = fn jloop_n76814, l_column ->
          if (l_column < l_sizeX) do
            (jloop_n76822 = fn jloop_n76822, l_row ->
              if (l_row < l_sizeY) do
                JR.lset(f, :discoveryCalculation, JR.int64(JR.call(JR.get(this, :mathUtil), :jm_abs, [JR.int32(l_column - l_targetColumn)]) + JR.call(JR.get(this, :mathUtil), :jm_abs, [JR.int32(l_row - l_targetRow)])))
                JR.lset(f, :node, JR.aget(JR.aget(JR.get(this, :costArray), l_column), l_row))
                JR.put(JR.get(JR.lget(f, :node), :pathFindingNodeCostInfoP), :totalCostP, 0)
                JR.put(JR.get(JR.lget(f, :node), :pathFindingNodeCostInfoP), :costToEndP, JR.lget(f, :discoveryCalculation))
                jloop_n76822.(jloop_n76822, JR.int32(l_row + 1))
              end
            end
            jloop_n76822.(jloop_n76822, 0))
            jloop_n76814.(jloop_n76814, JR.int32(l_column + 1))
          end
        end
        jloop_n76814.(jloop_n76814, 0))
        l_startNode = JR.aget(JR.aget(JR.get(this, :costArray), JR.call(p_start, :jm_getColumn, [])), JR.call(p_start, :jm_getRow, []))
        JR.call(JR.get(this, :openPriorityQueue), :jm_add, [l_startNode])
        JR.postinc(p_multipassState, :step, 1, :int32)
    end)
  end


  def jm_findPathEnd(this, p_start, p_target, p_multipassState) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_geographicMapInterface = JR.get(this, :geographicMapInterface)
        l_basicGeographicMapCellPositionFactory = JR.call(l_geographicMapInterface, :jm_getGeographicMapCellPositionFactory, [])
        l_allBinaryTiledLayer = JR.call(l_geographicMapInterface, :jm_getAllBinaryTiledLayer, [])
        l_targetNode = JR.aget(JR.aget(JR.get(this, :costArray), JR.call(p_target, :jm_getColumn, [])), JR.call(p_target, :jm_getRow, []))
        JR.lset(f, :current, nil)
        JR.lset(f, :total, 0)
        JR.jdo(fn ->
            JR.lset(f, :current, JR.call(JR.get(this, :openPriorityQueue), :jm_poll, []))
            JR.call(JR.get(this, :closedSet), :jm_add, [JR.lget(f, :current)])
            if JR.call(JR.lget(f, :current), :jm_equals, [l_targetNode]) do
                throw({:jreturn, __MODULE__.jm_extractPath(this, p_start, JR.lget(f, :current))})
            end
            JR.lset(f, :neighbor, nil)
            JR.lset(f, :neighborInfo, nil)
            JR.lset(f, :calculatedCost, 0)
            JR.lset(f, :column, JR.int32(JR.call(JR.get(JR.lget(f, :current), :geographicMapCellPosition), :jm_getColumn, []) - 1))
            JR.jfor(fn -> (JR.lget(f, :column) < JR.int32(JR.call(JR.get(JR.lget(f, :current), :geographicMapCellPosition), :jm_getColumn, []) + 2)) end, fn -> JR.lpostinc(f, :column, 1, :int32) end, fn ->
                JR.lset(f, :row, JR.int32(JR.call(JR.get(JR.lget(f, :current), :geographicMapCellPosition), :jm_getRow, []) - 1))
                JR.jfor(fn -> (JR.lget(f, :row) < JR.int32(JR.call(JR.get(JR.lget(f, :current), :geographicMapCellPosition), :jm_getRow, []) + 2)) end, fn -> JR.lpostinc(f, :row, 1, :int32) end, fn ->
                    if (((((JR.lget(f, :column) > 0) && (JR.lget(f, :row) > 0)) && (JR.lget(f, :column) < JR.call(l_allBinaryTiledLayer, :jm_getColumns, []))) && (JR.lget(f, :row) < JR.call(l_allBinaryTiledLayer, :jm_getRows, []))) && JR.call(l_geographicMapInterface, :jm_isOnMap, [JR.call(l_basicGeographicMapCellPositionFactory, :jm_getAt, [JR.lget(f, :column), JR.lget(f, :row)])])) do
                        JR.lset(f, :neighbor, JR.aget(JR.aget(JR.get(this, :costArray), JR.lget(f, :column)), JR.lget(f, :row)))
                        if JR.call(JR.get(this, :closedSet), :jm_contains, [JR.lget(f, :neighbor)]) do
                            throw(:jcontinue)
                        end
                        JR.lset(f, :neighborInfo, JR.get(JR.lget(f, :neighbor), :pathFindingNodeCostInfoP))
                        JR.lset(f, :calculatedCost, JR.int64(JR.int64(JR.get(JR.lget(f, :neighborInfo), :costToEndP) + JR.get(JR.lget(f, :neighborInfo), :costFromStartP)) + JR.get(JR.get(JR.lget(f, :current), :pathFindingNodeCostInfoP), :totalCostP)))
                        if ((JR.lget(f, :calculatedCost) < JR.get(JR.lget(f, :neighborInfo), :totalCostP)) || !JR.call(JR.get(this, :openPriorityQueue), :jm_contains, [JR.lget(f, :neighbor)])) do
                            JR.put(JR.lget(f, :neighborInfo), :totalCostP, JR.lget(f, :calculatedCost))
                            JR.rput(JR.lget(f, :neighbor), :parent, JR.lget(f, :current))
                            if !JR.call(JR.get(this, :openPriorityQueue), :jm_contains, [JR.lget(f, :neighbor)]) do
                                if JR.call(l_geographicMapInterface, :jm_isOfFourDirections, [JR.get(JR.lget(f, :current), :geographicMapCellPosition), JR.get(JR.lget(f, :neighbor), :geographicMapCellPosition)]) do
                                    JR.call(JR.get(this, :openPriorityQueue), :jm_add, [JR.lget(f, :neighbor)])
                                end
                            end
                        end
                    end
                end)
            end)
            JR.lpostinc(f, :total, 1, :int32)
            if (JR.lget(f, :total) > 10) do
                throw({:jreturn, JR.call(JR.get(this, :basicArrayListUtil), :jm_getImmutableInstance, [])})
            end
        end, fn -> !JR.call(JR.get(this, :openPriorityQueue), :jm_isEmpty, []) end)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_extractPath(this, p_start, p_current) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :current, p_current)
        l_path = BasicArrayListD.jnew()
        JR.jwhile(fn -> (JR.get(JR.lget(f, :current), :parent) != JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end, fn ->
            JR.call(l_path, :jm_add, [JR.get(JR.lget(f, :current), :geographicMapCellPosition)])
            JR.lset(f, :current, JR.get(JR.lget(f, :current), :parent))
        end)
        JR.call(l_path, :jm_add, [p_start])
        JR.call(JR.get(this, :basicArrayListUtil), :jm_reverse, [l_path])
        throw({:jreturn, l_path})
    end)
  end
end


