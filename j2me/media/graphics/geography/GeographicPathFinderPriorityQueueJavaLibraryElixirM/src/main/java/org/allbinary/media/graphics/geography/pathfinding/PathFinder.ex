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
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :basicArrayListUtil, BasicArrayListUtil.jm_getInstance())
        JR.put(this, :mathUtil, MathUtil.jm_getInstance())
        JR.put(this, :openPriorityQueue, ABPriorityQueue.jnew())
        JR.put(this, :closedSet, ABHashSet.jnew())
        JR.put(this, :geographicMapInterface, JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT))
        JR.put(this, :costArray, PathFindingNodeCost.jstatic_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY())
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
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
        JR.put(this, :geographicMapInterface, JR.lget(f, :geographicMapInterface))
        JR.lset(f, :tiledLayer, JR.call(JR.lget(f, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []))
        JR.put(this, :costArray, JR.anew_of(JR.call(JR.lget(f, :tiledLayer), :jm_getColumns, []), fn -> JR.anew(JR.call(JR.lget(f, :tiledLayer), :jm_getRows, []), nil) end))
        JR.lset(f, :basicGeographicMapCellPositionFactory, JR.call(JR.lget(f, :geographicMapInterface), :jm_getGeographicMapCellPositionFactory, []))
        JR.lset(f, :node, nil)
        JR.lset(f, :sizeX, JR.alength(JR.get(this, :costArray)))
        JR.lset(f, :sizeY, JR.alength(JR.aget(JR.get(this, :costArray), 0)))
        JR.lset(f, :column, 0)
        JR.jfor(fn -> (JR.lget(f, :column) < JR.lget(f, :sizeX)) end, fn -> JR.lpostinc(f, :column, 1) end, fn ->
            JR.lset(f, :row, 0)
            JR.jfor(fn -> (JR.lget(f, :row) < JR.lget(f, :sizeY)) end, fn -> JR.lpostinc(f, :row, 1) end, fn ->
                JR.lset(f, :geographicMapCellType, JR.call(JR.lget(f, :geographicMapInterface), :jm_getCellTypeAt, [JR.call(JR.lget(f, :basicGeographicMapCellPositionFactory), :jm_getAt, [JR.lget(f, :column), JR.lget(f, :row)])]))
                JR.lset(f, :raceTrackGeographicMapCellType, JR.lget(f, :geographicMapCellType))
                JR.lset(f, :node, PathFindingNodeCost.jnew(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT), JR.call(JR.lget(f, :basicGeographicMapCellPositionFactory), :jm_getAt, [JR.lget(f, :column), JR.lget(f, :row)]), PathFindingNodeCostInfo.jnew(JR.call(JR.lget(f, :raceTrackGeographicMapCellType), :jm_getTravelCost, []), -1)))
                JR.aset(JR.aget(JR.get(this, :costArray), JR.lget(f, :column)), JR.lget(f, :row), JR.lget(f, :node))
            end)
        end)
    end)
  end


  def jm_searchTotalPath(this, p_startPathFindingNodeList, p_endPathFindingNodeList, p_totalPaths) when is_integer(p_totalPaths) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :startPathFindingNodeList, p_startPathFindingNodeList)
      JR.lset(f, :endPathFindingNodeList, p_endPathFindingNodeList)
      JR.lset(f, :totalPaths, p_totalPaths)
        try do
            throw({:jreturn, JR.call(this, :jm_search, [JR.call(JR.lget(f, :startPathFindingNodeList), :jm_get, [0]), JR.call(JR.lget(f, :endPathFindingNodeList), :jm_get, [0])])})
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.lget(f, :commonStrings), :EXCEPTION), this, "search", JR.lget(f, :e)])
            throw({:jreturn, JR.call(JR.get(this, :basicArrayListUtil), :jm_getImmutableInstance, [])})
        end
    end)
  end

  def jm_searchTotalPath(this, a1, a2, a3), do: JR.scall(GeographicPathFinderBase, :jm_searchTotalPath, [this, a1, a2, a3])


  def jm_searchTotalPathN(this, p_startPathFindingNodeList, p_endPathFindingNodeList, p_totalPaths, p_multipassState) when is_integer(p_totalPaths) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :startPathFindingNodeList, p_startPathFindingNodeList)
      JR.lset(f, :endPathFindingNodeList, p_endPathFindingNodeList)
      JR.lset(f, :totalPaths, p_totalPaths)
      JR.lset(f, :multipassState, p_multipassState)
        if (JR.get(JR.lget(f, :multipassState), :step) == 0) do
            JR.postinc(JR.lget(f, :multipassState), :step, 1)
        else
            if (JR.get(JR.lget(f, :multipassState), :step) == 1) do
            JR.call(this, :jm_searchStart, [JR.call(JR.lget(f, :startPathFindingNodeList), :jm_get, [0]), JR.call(JR.lget(f, :endPathFindingNodeList), :jm_get, [0]), JR.lget(f, :multipassState)])
        else
            if (JR.get(JR.lget(f, :multipassState), :step) == 2) do
            throw({:jreturn, JR.call(this, :jm_searchN, [JR.call(JR.lget(f, :startPathFindingNodeList), :jm_get, [0]), JR.call(JR.lget(f, :endPathFindingNodeList), :jm_get, [0]), JR.lget(f, :multipassState)])})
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
      f = JR.frame()
      _ = f
      JR.lset(f, :startPathFindingNode, p_startPathFindingNode)
      JR.lset(f, :endPathFindingNode, p_endPathFindingNode)
        JR.lset(f, :list, JR.call(this, :jm_findPath, [JR.get(JR.lget(f, :startPathFindingNode), :geographicMapCellPosition), JR.get(JR.lget(f, :endPathFindingNode), :geographicMapCellPosition)]))
        JR.lset(f, :pathList, BasicArrayListD.jnew())
        JR.call(JR.lget(f, :pathList), :jm_add, [JR.lget(f, :list)])
        throw({:jreturn, JR.lget(f, :pathList)})
    end)
  end


  def jm_searchStart(this, p_startPathFindingNode, p_endPathFindingNode, p_multipassState) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :startPathFindingNode, p_startPathFindingNode)
      JR.lset(f, :endPathFindingNode, p_endPathFindingNode)
      JR.lset(f, :multipassState, p_multipassState)
        JR.call(this, :jm_findPathStart, [JR.get(JR.lget(f, :startPathFindingNode), :geographicMapCellPosition), JR.get(JR.lget(f, :endPathFindingNode), :geographicMapCellPosition), JR.lget(f, :multipassState)])
    end)
  end


  def jm_searchN(this, p_startPathFindingNode, p_endPathFindingNode, p_multipassState) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :startPathFindingNode, p_startPathFindingNode)
      JR.lset(f, :endPathFindingNode, p_endPathFindingNode)
      JR.lset(f, :multipassState, p_multipassState)
        JR.lset(f, :list, JR.call(this, :jm_findPathEnd, [JR.get(JR.lget(f, :startPathFindingNode), :geographicMapCellPosition), JR.get(JR.lget(f, :endPathFindingNode), :geographicMapCellPosition), JR.lget(f, :multipassState)]))
        if (JR.lget(f, :list) == nil) do
            throw({:jreturn, JR.call(JR.get(this, :basicArrayListUtil), :jm_getImmutableInstance, [])})
        end
        JR.lset(f, :pathList, BasicArrayListD.jnew())
        JR.call(JR.lget(f, :pathList), :jm_add, [JR.lget(f, :list)])
        JR.put(JR.lget(f, :multipassState), :iteration, 0)
        JR.put(JR.lget(f, :multipassState), :step, 0)
        throw({:jreturn, JR.lget(f, :pathList)})
    end)
  end


  def jm_findPath(this, p_start, p_target) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :start, p_start)
      JR.lset(f, :target, p_target)
        JR.call(JR.get(this, :openPriorityQueue), :jm_clear, [])
        JR.call(JR.get(this, :closedSet), :jm_clear, [])
        JR.lset(f, :discoveryCalculation, 0)
        JR.lset(f, :node, nil)
        JR.lset(f, :targetColumn, JR.call(JR.lget(f, :target), :jm_getColumn, []))
        JR.lset(f, :targetRow, JR.call(JR.lget(f, :target), :jm_getRow, []))
        JR.lset(f, :sizeX, JR.alength(JR.get(this, :costArray)))
        JR.lset(f, :sizeY, JR.alength(JR.aget(JR.get(this, :costArray), 0)))
        JR.lset(f, :column, 0)
        JR.jfor(fn -> (JR.lget(f, :column) < JR.lget(f, :sizeX)) end, fn -> JR.lpostinc(f, :column, 1) end, fn ->
            JR.lset(f, :row, 0)
            JR.jfor(fn -> (JR.lget(f, :row) < JR.lget(f, :sizeY)) end, fn -> JR.lpostinc(f, :row, 1) end, fn ->
                JR.lset(f, :discoveryCalculation, JR.add(JR.call(JR.get(this, :mathUtil), :jm_abs, [JR.int32(JR.lget(f, :column) - JR.lget(f, :targetColumn))]), JR.call(JR.get(this, :mathUtil), :jm_abs, [JR.int32(JR.lget(f, :row) - JR.lget(f, :targetRow))])))
                JR.lset(f, :node, JR.aget(JR.aget(JR.get(this, :costArray), JR.lget(f, :column)), JR.lget(f, :row)))
                JR.put(JR.get(JR.lget(f, :node), :pathFindingNodeCostInfoP), :totalCostP, 0)
                JR.put(JR.get(JR.lget(f, :node), :pathFindingNodeCostInfoP), :costToEndP, JR.lget(f, :discoveryCalculation))
            end)
        end)
        JR.lset(f, :startNode, JR.aget(JR.aget(JR.get(this, :costArray), JR.call(JR.lget(f, :start), :jm_getColumn, [])), JR.call(JR.lget(f, :start), :jm_getRow, [])))
        JR.call(JR.get(this, :openPriorityQueue), :jm_add, [JR.lget(f, :startNode)])
        JR.lset(f, :geographicMapInterface, JR.get(this, :geographicMapInterface))
        JR.lset(f, :basicGeographicMapCellPositionFactory, JR.call(JR.lget(f, :geographicMapInterface), :jm_getGeographicMapCellPositionFactory, []))
        JR.lset(f, :allBinaryTiledLayer, JR.call(JR.lget(f, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []))
        JR.lset(f, :targetNode, JR.aget(JR.aget(JR.get(this, :costArray), JR.call(JR.lget(f, :target), :jm_getColumn, [])), JR.call(JR.lget(f, :target), :jm_getRow, [])))
        JR.lset(f, :current, nil)
        JR.jdo(fn ->
            JR.lset(f, :current, JR.call(JR.get(this, :openPriorityQueue), :jm_poll, []))
            JR.call(JR.get(this, :closedSet), :jm_add, [JR.lget(f, :current)])
            if JR.call(JR.lget(f, :current), :jm_equals, [JR.lget(f, :targetNode)]) do
                throw({:jreturn, JR.call(this, :jm_extractPath, [JR.lget(f, :start), JR.lget(f, :current)])})
            end
            JR.lset(f, :neighbor, nil)
            JR.lset(f, :neighborInfo, nil)
            JR.lset(f, :calculatedCost, 0)
            JR.lset(f, :column, (JR.call(JR.get(JR.lget(f, :current), :geographicMapCellPosition), :jm_getColumn, []) - 1))
            JR.jfor(fn -> (JR.lget(f, :column) < JR.add(JR.call(JR.get(JR.lget(f, :current), :geographicMapCellPosition), :jm_getColumn, []), 2)) end, fn -> JR.lpostinc(f, :column, 1) end, fn ->
                JR.lset(f, :row, (JR.call(JR.get(JR.lget(f, :current), :geographicMapCellPosition), :jm_getRow, []) - 1))
                JR.jfor(fn -> (JR.lget(f, :row) < JR.add(JR.call(JR.get(JR.lget(f, :current), :geographicMapCellPosition), :jm_getRow, []), 2)) end, fn -> JR.lpostinc(f, :row, 1) end, fn ->
                    if (((((JR.lget(f, :column) > 0) && (JR.lget(f, :row) > 0)) && (JR.lget(f, :column) < JR.call(JR.lget(f, :allBinaryTiledLayer), :jm_getColumns, []))) && (JR.lget(f, :row) < JR.call(JR.lget(f, :allBinaryTiledLayer), :jm_getRows, []))) && JR.call(JR.lget(f, :geographicMapInterface), :jm_isOnMap, [JR.call(JR.lget(f, :basicGeographicMapCellPositionFactory), :jm_getAt, [JR.lget(f, :column), JR.lget(f, :row)])])) do
                        JR.lset(f, :neighbor, JR.aget(JR.aget(JR.get(this, :costArray), JR.lget(f, :column)), JR.lget(f, :row)))
                        if JR.call(JR.get(this, :closedSet), :jm_contains, [JR.lget(f, :neighbor)]) do
                            throw(:jcontinue)
                        end
                        JR.lset(f, :neighborInfo, JR.get(JR.lget(f, :neighbor), :pathFindingNodeCostInfoP))
                        JR.lset(f, :calculatedCost, JR.add(JR.add(JR.get(JR.lget(f, :neighborInfo), :costToEndP), JR.get(JR.lget(f, :neighborInfo), :costFromStartP)), JR.get(JR.get(JR.lget(f, :current), :pathFindingNodeCostInfoP), :totalCostP)))
                        if ((JR.lget(f, :calculatedCost) < JR.get(JR.lget(f, :neighborInfo), :totalCostP)) || !JR.call(JR.get(this, :openPriorityQueue), :jm_contains, [JR.lget(f, :neighbor)])) do
                            JR.put(JR.lget(f, :neighborInfo), :totalCostP, JR.lget(f, :calculatedCost))
                            JR.put(JR.lget(f, :neighbor), :parent, JR.lget(f, :current))
                            if !JR.call(JR.get(this, :openPriorityQueue), :jm_contains, [JR.lget(f, :neighbor)]) do
                                if JR.call(JR.lget(f, :geographicMapInterface), :jm_isOfFourDirections, [JR.get(JR.lget(f, :current), :geographicMapCellPosition), JR.get(JR.lget(f, :neighbor), :geographicMapCellPosition)]) do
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
      JR.lset(f, :start, p_start)
      JR.lset(f, :target, p_target)
      JR.lset(f, :multipassState, p_multipassState)
        JR.call(JR.get(this, :openPriorityQueue), :jm_clear, [])
        JR.call(JR.get(this, :closedSet), :jm_clear, [])
        JR.lset(f, :discoveryCalculation, 0)
        JR.lset(f, :node, nil)
        JR.lset(f, :targetColumn, JR.call(JR.lget(f, :target), :jm_getColumn, []))
        JR.lset(f, :targetRow, JR.call(JR.lget(f, :target), :jm_getRow, []))
        JR.lset(f, :sizeX, JR.alength(JR.get(this, :costArray)))
        JR.lset(f, :sizeY, JR.alength(JR.aget(JR.get(this, :costArray), 0)))
        JR.lset(f, :column, 0)
        JR.jfor(fn -> (JR.lget(f, :column) < JR.lget(f, :sizeX)) end, fn -> JR.lpostinc(f, :column, 1) end, fn ->
            JR.lset(f, :row, 0)
            JR.jfor(fn -> (JR.lget(f, :row) < JR.lget(f, :sizeY)) end, fn -> JR.lpostinc(f, :row, 1) end, fn ->
                JR.lset(f, :discoveryCalculation, JR.add(JR.call(JR.get(this, :mathUtil), :jm_abs, [JR.int32(JR.lget(f, :column) - JR.lget(f, :targetColumn))]), JR.call(JR.get(this, :mathUtil), :jm_abs, [JR.int32(JR.lget(f, :row) - JR.lget(f, :targetRow))])))
                JR.lset(f, :node, JR.aget(JR.aget(JR.get(this, :costArray), JR.lget(f, :column)), JR.lget(f, :row)))
                JR.put(JR.get(JR.lget(f, :node), :pathFindingNodeCostInfoP), :totalCostP, 0)
                JR.put(JR.get(JR.lget(f, :node), :pathFindingNodeCostInfoP), :costToEndP, JR.lget(f, :discoveryCalculation))
            end)
        end)
        JR.lset(f, :startNode, JR.aget(JR.aget(JR.get(this, :costArray), JR.call(JR.lget(f, :start), :jm_getColumn, [])), JR.call(JR.lget(f, :start), :jm_getRow, [])))
        JR.call(JR.get(this, :openPriorityQueue), :jm_add, [JR.lget(f, :startNode)])
        JR.postinc(JR.lget(f, :multipassState), :step, 1)
    end)
  end


  def jm_findPathEnd(this, p_start, p_target, p_multipassState) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :start, p_start)
      JR.lset(f, :target, p_target)
      JR.lset(f, :multipassState, p_multipassState)
        JR.lset(f, :geographicMapInterface, JR.get(this, :geographicMapInterface))
        JR.lset(f, :basicGeographicMapCellPositionFactory, JR.call(JR.lget(f, :geographicMapInterface), :jm_getGeographicMapCellPositionFactory, []))
        JR.lset(f, :allBinaryTiledLayer, JR.call(JR.lget(f, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []))
        JR.lset(f, :targetNode, JR.aget(JR.aget(JR.get(this, :costArray), JR.call(JR.lget(f, :target), :jm_getColumn, [])), JR.call(JR.lget(f, :target), :jm_getRow, [])))
        JR.lset(f, :current, nil)
        JR.lset(f, :total, 0)
        JR.jdo(fn ->
            JR.lset(f, :current, JR.call(JR.get(this, :openPriorityQueue), :jm_poll, []))
            JR.call(JR.get(this, :closedSet), :jm_add, [JR.lget(f, :current)])
            if JR.call(JR.lget(f, :current), :jm_equals, [JR.lget(f, :targetNode)]) do
                throw({:jreturn, JR.call(this, :jm_extractPath, [JR.lget(f, :start), JR.lget(f, :current)])})
            end
            JR.lset(f, :neighbor, nil)
            JR.lset(f, :neighborInfo, nil)
            JR.lset(f, :calculatedCost, 0)
            JR.lset(f, :column, (JR.call(JR.get(JR.lget(f, :current), :geographicMapCellPosition), :jm_getColumn, []) - 1))
            JR.jfor(fn -> (JR.lget(f, :column) < JR.add(JR.call(JR.get(JR.lget(f, :current), :geographicMapCellPosition), :jm_getColumn, []), 2)) end, fn -> JR.lpostinc(f, :column, 1) end, fn ->
                JR.lset(f, :row, (JR.call(JR.get(JR.lget(f, :current), :geographicMapCellPosition), :jm_getRow, []) - 1))
                JR.jfor(fn -> (JR.lget(f, :row) < JR.add(JR.call(JR.get(JR.lget(f, :current), :geographicMapCellPosition), :jm_getRow, []), 2)) end, fn -> JR.lpostinc(f, :row, 1) end, fn ->
                    if (((((JR.lget(f, :column) > 0) && (JR.lget(f, :row) > 0)) && (JR.lget(f, :column) < JR.call(JR.lget(f, :allBinaryTiledLayer), :jm_getColumns, []))) && (JR.lget(f, :row) < JR.call(JR.lget(f, :allBinaryTiledLayer), :jm_getRows, []))) && JR.call(JR.lget(f, :geographicMapInterface), :jm_isOnMap, [JR.call(JR.lget(f, :basicGeographicMapCellPositionFactory), :jm_getAt, [JR.lget(f, :column), JR.lget(f, :row)])])) do
                        JR.lset(f, :neighbor, JR.aget(JR.aget(JR.get(this, :costArray), JR.lget(f, :column)), JR.lget(f, :row)))
                        if JR.call(JR.get(this, :closedSet), :jm_contains, [JR.lget(f, :neighbor)]) do
                            throw(:jcontinue)
                        end
                        JR.lset(f, :neighborInfo, JR.get(JR.lget(f, :neighbor), :pathFindingNodeCostInfoP))
                        JR.lset(f, :calculatedCost, JR.add(JR.add(JR.get(JR.lget(f, :neighborInfo), :costToEndP), JR.get(JR.lget(f, :neighborInfo), :costFromStartP)), JR.get(JR.get(JR.lget(f, :current), :pathFindingNodeCostInfoP), :totalCostP)))
                        if ((JR.lget(f, :calculatedCost) < JR.get(JR.lget(f, :neighborInfo), :totalCostP)) || !JR.call(JR.get(this, :openPriorityQueue), :jm_contains, [JR.lget(f, :neighbor)])) do
                            JR.put(JR.lget(f, :neighborInfo), :totalCostP, JR.lget(f, :calculatedCost))
                            JR.put(JR.lget(f, :neighbor), :parent, JR.lget(f, :current))
                            if !JR.call(JR.get(this, :openPriorityQueue), :jm_contains, [JR.lget(f, :neighbor)]) do
                                if JR.call(JR.lget(f, :geographicMapInterface), :jm_isOfFourDirections, [JR.get(JR.lget(f, :current), :geographicMapCellPosition), JR.get(JR.lget(f, :neighbor), :geographicMapCellPosition)]) do
                                    JR.call(JR.get(this, :openPriorityQueue), :jm_add, [JR.lget(f, :neighbor)])
                                end
                            end
                        end
                    end
                end)
            end)
            JR.lpostinc(f, :total, 1)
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
      JR.lset(f, :start, p_start)
      JR.lset(f, :current, p_current)
        JR.lset(f, :path, BasicArrayListD.jnew())
        JR.jwhile(fn -> (JR.get(JR.lget(f, :current), :parent) != JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end, fn ->
            JR.call(JR.lget(f, :path), :jm_add, [JR.get(JR.lget(f, :current), :geographicMapCellPosition)])
            JR.lset(f, :current, JR.get(JR.lget(f, :current), :parent))
        end)
        JR.call(JR.lget(f, :path), :jm_add, [JR.lget(f, :start)])
        JR.call(JR.get(this, :basicArrayListUtil), :jm_reverse, [JR.lget(f, :path)])
        throw({:jreturn, JR.lget(f, :path)})
    end)
  end
end


