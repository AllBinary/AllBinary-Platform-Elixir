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

defmodule BasePathFindingInfoFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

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

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_init(this, p_geographicMapInterface, p_pathFindingInfo, p_mapArray) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
      JR.lset(f, :pathFindingInfo, p_pathFindingInfo)
      JR.lset(f, :mapArray, p_mapArray)
        defmodule RaceTrackGeographicMapCellPositionFactoryInitVisitor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jinterfaces(), do: [GeographicMapCellPositionFactoryInitVisitorInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :startLineId, 0)
    JR.put(this, :finishLineId, 0)
    JR.put(this, :pathFindingInfoFactory, nil)
    JR.put(this, :geographicMapInterface, nil)
    JR.put(this, :pathFindingInfo, nil)
    JR.put(this, :mapArray, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
                
                
                
                
                
                
    nil
  end
        

  def jnew(p_pathFindingInfoFactory, p_geographicMapInterface, p_pathFindingInfo, p_mapArray) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_pathFindingInfoFactory, p_geographicMapInterface, p_pathFindingInfo, p_mapArray)
    this
  end

  def jinit(this, p_pathFindingInfoFactory, p_geographicMapInterface, p_pathFindingInfo, p_mapArray) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :pathFindingInfoFactory, p_pathFindingInfoFactory)
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
      JR.lset(f, :pathFindingInfo, p_pathFindingInfo)
      JR.lset(f, :mapArray, p_mapArray)
      JObject.jinit(this)
      jinitfields(this)
                JR.put(this, :pathFindingInfoFactory, JR.lget(f, :pathFindingInfoFactory))
                JR.put(this, :geographicMapInterface, JR.lget(f, :geographicMapInterface))
                JR.put(this, :pathFindingInfo, JR.lget(f, :pathFindingInfo))
                JR.put(this, :mapArray, JR.lget(f, :mapArray))
                JR.lset(f, :raceTrackGeographicMapCellTypeFactory, JR.call(JR.lget(f, :geographicMapInterface), :jm_getGeographicMapCellTypeFactory, []))
                JR.put(this, :startLineId, JR.call(JR.lget(f, :raceTrackGeographicMapCellTypeFactory), :jm_getStartType, []))
                JR.put(this, :finishLineId, JR.call(JR.lget(f, :raceTrackGeographicMapCellTypeFactory), :jm_getEndType, []))
    end)
  end
        

  def jm_visit(this, p_tiledLayer, p_cellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :tiledLayer, p_tiledLayer)
      JR.lset(f, :cellPosition, p_cellPosition)
                JR.lset(f, :row, JR.call(JR.lget(f, :cellPosition), :jm_getRow, []))
                JR.lset(f, :column, JR.call(JR.lget(f, :cellPosition), :jm_getColumn, []))
                try do
                    JR.lset(f, :cellTypeId, JR.aget(JR.aget(JR.get(this, :mapArray), JR.lget(f, :row)), JR.lget(f, :column)))
                    JR.lset(f, :geographicCellType, JR.call(JR.get(this, :geographicMapInterface), :jm_getCellTypeFromMapCellTypeInt, [JR.lget(f, :cellTypeId)]))
                    if (JR.lget(f, :geographicCellType) == JR.get(this, :startLineId)) do
                        JR.call(JR.get(this, :pathFindingInfoFactory), :jm_addStartPathFindingNode, [JR.get(this, :pathFindingInfo), JR.lget(f, :cellPosition)])
                    end
                    if (JR.lget(f, :geographicCellType) == JR.get(this, :finishLineId)) do
                        if (JR.lget(f, :geographicCellType) == JR.get(this, :startLineId)) do
                            JR.call(JR.get(this, :pathFindingInfoFactory), :jm_addEndPathFindingNode, [JR.get(this, :pathFindingInfo), JR.call(JR.call(JR.get(this, :geographicMapInterface), :jm_getGeographicMapCellPositionFactoryInterface, []), :jm_getInstance, [JR.get(this, :geographicMapInterface), JR.call(JR.lget(f, :cellPosition), :jm_getColumn, []), JR.call(JR.lget(f, :cellPosition), :jm_getRow, []), JR.call(JR.lget(f, :tiledLayer), :jm_getColumns, []), JR.call(JR.lget(f, :tiledLayer), :jm_getRows, []), JR.call(JR.lget(f, :tiledLayer), :jm_getCellWidth, []), JR.call(JR.lget(f, :tiledLayer), :jm_getCellHeight, [])])])
                        else
                            JR.call(JR.get(this, :pathFindingInfoFactory), :jm_addEndPathFindingNode, [JR.get(this, :pathFindingInfo), JR.lget(f, :cellPosition)])
                        end
                    end
                    JR.lset(f, :raceTrackGeographicMapCellTypeFactory, JR.call(JR.get(this, :geographicMapInterface), :jm_getGeographicMapCellTypeFactory, []))
                    JR.lset(f, :geographicMapCellTypeFactory, GeographicMapCellTypeFactory.jm_getInstance())
                    if JR.call(JR.lget(f, :raceTrackGeographicMapCellTypeFactory), :jm_isPath, [JR.call(JR.lget(f, :geographicMapCellTypeFactory), :jm_get, [JR.lget(f, :geographicCellType)])]) do
                        JR.call(RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance(), :jm_track, [JR.lget(f, :cellPosition)])
                    else
                        nil
                    end
                catch
                    {:jexception, jexception} ->
                        JR.lset(f, :e, jexception)
                    JR.lset(f, :commonSeps, CommonSeps.jm_getInstance())
                    JR.call(JR.get(JR.get(this, :pathFindingInfoFactory), :logUtil), :jm_put, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(JR.lget(f, :commonSeps), :BRACKET_OPEN)]), :jm_appendint, [JR.lget(f, :row)]), :jm_append, [JR.get(JR.lget(f, :commonSeps), :BRACKET_CLOSE)]), :jm_append, [JR.get(JR.lget(f, :commonSeps), :BRACKET_OPEN)]), :jm_appendint, [JR.lget(f, :column)]), :jm_append, ["] in ["]), :jm_appendint, [JR.alength(JR.get(this, :mapArray))]), :jm_append, [JR.get(JR.lget(f, :commonSeps), :BRACKET_CLOSE)]), :jm_append, [JR.get(JR.lget(f, :commonSeps), :BRACKET_OPEN)]), :jm_appendint, [JR.alength(JR.aget(JR.get(this, :mapArray), 0))]), :jm_append, [JR.get(JR.lget(f, :commonSeps), :BRACKET_CLOSE)]), :jm_toString, []), this, "visit", JR.lget(f, :e)])
                    throw({:jexception, JR.lget(f, :e)})
                end
    end)
  end
end

        JR.call(JR.call(JR.lget(f, :geographicMapInterface), :jm_getGeographicMapCellPositionFactory, []), :jm_visit, [RaceTrackGeographicMapCellPositionFactoryInitVisitor.jnew(this, JR.lget(f, :geographicMapInterface), JR.lget(f, :pathFindingInfo), JR.lget(f, :mapArray))])
    end)
  end


  def jm_addStartPathFindingNode(this, p_pathFindingInfo, p_startGeographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pathFindingInfo, p_pathFindingInfo)
      JR.lset(f, :startGeographicMapCellPosition, p_startGeographicMapCellPosition)
        JR.call(JR.lget(f, :pathFindingInfo), :jm_addStartPathFindingNode, [PathFindingNode.jnew(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT), JR.lget(f, :startGeographicMapCellPosition))])
    end)
  end


  def jm_addEndPathFindingNode(this, p_pathFindingInfo, p_endGeographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pathFindingInfo, p_pathFindingInfo)
      JR.lset(f, :endGeographicMapCellPosition, p_endGeographicMapCellPosition)
        JR.call(JR.lget(f, :pathFindingInfo), :jm_addEndPathFindingNode, [PathFindingNode.jnew(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT), JR.lget(f, :endGeographicMapCellPosition))])
    end)
  end


  def jm_getInstancePathFindingInfo(this, p_geographicMapInterface, p_graphArray) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
      JR.lset(f, :graphArray, p_graphArray)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end
end


