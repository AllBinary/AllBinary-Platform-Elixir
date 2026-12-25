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
# package org.allbinary.media.graphics.geography.map.racetrack.BasePathFindingInfoFactory

defmodule RaceTrackGeographicMapCellPositionFactoryInitVisitor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [GeographicMapCellPositionFactoryInitVisitorInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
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


  def jnew(p_jouter, p_pathFindingInfoFactory, p_geographicMapInterface, p_pathFindingInfo, p_mapArray) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter, p_pathFindingInfoFactory, p_geographicMapInterface, p_pathFindingInfo, p_mapArray)
    this
  end

  def jinit(this, p_jouter, p_pathFindingInfoFactory, p_geographicMapInterface, p_pathFindingInfo, p_mapArray) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
        JR.rput(this, :pathFindingInfoFactory, p_pathFindingInfoFactory)
        JR.rput(this, :geographicMapInterface, p_geographicMapInterface)
        JR.rput(this, :pathFindingInfo, p_pathFindingInfo)
        JR.rput(this, :mapArray, p_mapArray)
        l_raceTrackGeographicMapCellTypeFactory = JR.call(p_geographicMapInterface, :jm_getGeographicMapCellTypeFactory, [])
        JR.put(this, :startLineId, JR.call(l_raceTrackGeographicMapCellTypeFactory, :jm_getStartType, []))
        JR.put(this, :finishLineId, JR.call(l_raceTrackGeographicMapCellTypeFactory, :jm_getEndType, []))
    end)
  end


  def jm_visit(this, p_tiledLayer, p_cellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_row = JR.call(p_cellPosition, :jm_getRow, [])
        l_column = JR.call(p_cellPosition, :jm_getColumn, [])
        try do
            l_cellTypeId = JR.aget(JR.aget(JR.get(this, :mapArray), l_row), l_column)
            l_geographicCellType = JR.call(JR.get(this, :geographicMapInterface), :jm_getCellTypeFromMapCellTypeInt, [l_cellTypeId])
            if (l_geographicCellType == JR.get(this, :startLineId)) do
                JR.call(JR.get(this, :pathFindingInfoFactory), :jm_addStartPathFindingNode, [JR.get(this, :pathFindingInfo), p_cellPosition])
            end
            if (l_geographicCellType == JR.get(this, :finishLineId)) do
                if (l_geographicCellType == JR.get(this, :startLineId)) do
                    JR.call(JR.get(this, :pathFindingInfoFactory), :jm_addEndPathFindingNode, [JR.get(this, :pathFindingInfo), JR.call(JR.call(JR.get(this, :geographicMapInterface), :jm_getGeographicMapCellPositionFactoryInterface, []), :jm_getInstance, [JR.get(this, :geographicMapInterface), JR.call(p_cellPosition, :jm_getColumn, []), JR.call(p_cellPosition, :jm_getRow, []), JR.call(p_tiledLayer, :jm_getColumns, []), JR.call(p_tiledLayer, :jm_getRows, []), JR.call(p_tiledLayer, :jm_getCellWidth, []), JR.call(p_tiledLayer, :jm_getCellHeight, [])])])
                else
                    JR.call(JR.get(this, :pathFindingInfoFactory), :jm_addEndPathFindingNode, [JR.get(this, :pathFindingInfo), p_cellPosition])
                end
            end
            l_raceTrackGeographicMapCellTypeFactory = JR.call(JR.get(this, :geographicMapInterface), :jm_getGeographicMapCellTypeFactory, [])
            l_geographicMapCellTypeFactory = GeographicMapCellTypeFactory.jm_getInstance()
            if JR.call(l_raceTrackGeographicMapCellTypeFactory, :jm_isPath, [JR.call(l_geographicMapCellTypeFactory, :jm_get, [l_geographicCellType])]) do
                JR.call(RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance(), :jm_track, [p_cellPosition])
            else
                nil
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonSeps = CommonSeps.jm_getInstance()
            JR.call(JR.get(JR.get(this, :pathFindingInfoFactory), :logUtil), :jm_put, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(l_commonSeps, :BRACKET_OPEN)]), :jm_appendint, [l_row]), :jm_append, [JR.get(l_commonSeps, :BRACKET_CLOSE)]), :jm_append, [JR.get(l_commonSeps, :BRACKET_OPEN)]), :jm_appendint, [l_column]), :jm_append, ["] in ["]), :jm_appendint, [JR.alength(JR.get(this, :mapArray))]), :jm_append, [JR.get(l_commonSeps, :BRACKET_CLOSE)]), :jm_append, [JR.get(l_commonSeps, :BRACKET_OPEN)]), :jm_appendint, [JR.alength(JR.aget(JR.get(this, :mapArray), 0))]), :jm_append, [JR.get(l_commonSeps, :BRACKET_CLOSE)]), :jm_toString, []), this, "visit", JR.lget(f, :e)])
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


