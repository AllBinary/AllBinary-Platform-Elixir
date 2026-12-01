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
# package org.allbinary.media.graphics.geography.map.racetrack

defmodule CustomMapGenerator do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: CustomMapGeneratorBase
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :customMapArray, nil)
    JR.put(this, :raceTrackGeographicMap, nil)
    JR.put(this, :geographicMapCellTypeFactory, nil)
    JR.put(this, :dropCellPositionHistory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        JR.put(this, :dropCellPositionHistory, DropCellPositionHistory.jm_getInstance())
    nil
  end


  def jnew(p_raceTrackGeographicMap) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_raceTrackGeographicMap)
    this
  end

  def jinit(this, p_raceTrackGeographicMap) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :raceTrackGeographicMap, p_raceTrackGeographicMap)
      CustomMapGeneratorBase.jinit(this)
      jinitfields(this)
        JR.put(this, :raceTrackGeographicMap, JR.lget(f, :raceTrackGeographicMap))
        JR.put(this, :geographicMapCellTypeFactory, JR.call(JR.get(this, :raceTrackGeographicMap), :jm_getGeographicMapCellTypeFactory, []))
        JR.lset(f, :mapArray, JR.call(JR.call(JR.lget(f, :raceTrackGeographicMap), :jm_getRaceTrackData, []), :jm_getMapArray, []))
        JR.lset(f, :size2, JR.alength(JR.aget(JR.lget(f, :mapArray), 0)))
        JR.put(this, :customMapArray, JR.anew_of(JR.alength(JR.lget(f, :mapArray)), fn -> JR.anew(JR.lget(f, :size2), 0) end))
        if ((JR.alength(JR.lget(f, :mapArray)) != JR.alength(JR.get(this, :customMapArray))) || (JR.alength(JR.aget(JR.lget(f, :mapArray), 0)) != JR.alength(JR.aget(JR.get(this, :customMapArray), 0)))) do
            throw({:jexception, JR.exception("Exception", "Array Incorrect")})
        end
    end)
  end


  def jm_copyMapIntoCustomMap(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :mapArray, JR.call(JR.call(JR.get(this, :raceTrackGeographicMap), :jm_getRaceTrackData, []), :jm_getMapArray, []))
        JR.lset(f, :startIndex2, JR.int32(JR.alength(JR.aget(JR.lget(f, :mapArray), 0)) - 1))
        JR.lset(f, :index, JR.int32(JR.alength(JR.lget(f, :mapArray)) - 1))
        JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
            JR.lset(f, :index2, JR.lget(f, :startIndex2))
            JR.jfor(fn -> (JR.lget(f, :index2) >= 0) end, fn -> JR.lpostinc(f, :index2, -1) end, fn ->
                JR.aset(JR.aget(JR.get(this, :customMapArray), JR.lget(f, :index)), JR.lget(f, :index2), JR.call(this, :jm_getCustomType, [JR.lget(f, :index2), JR.lget(f, :index), JR.aget(JR.aget(JR.lget(f, :mapArray), JR.lget(f, :index)), JR.lget(f, :index2))]))
            end)
        end)
    end)
  end


  def jm_getCustomType(this, p_column, p_row, p_currentType) when is_integer(p_column) and is_integer(p_row) and is_integer(p_currentType) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :column, p_column)
      JR.lset(f, :row, p_row)
      JR.lset(f, :currentType, p_currentType)
        JR.lset(f, :emptyType, JR.call(JR.get(this, :geographicMapCellTypeFactory), :jm_getEmptyType, []))
        JR.lset(f, :geographicMapCellPositionFactory, JR.call(JR.get(this, :raceTrackGeographicMap), :jm_getGeographicMapCellPositionFactory, []))
        JR.lset(f, :cellPosition, JR.call(JR.lget(f, :geographicMapCellPositionFactory), :jm_getAt, [JR.lget(f, :column), JR.lget(f, :row)]))
        if JR.call(JR.get(this, :dropCellPositionHistory), :jm_isCellPositionWithDrop, [JR.lget(f, :cellPosition)]) do
            JR.lset(f, :layer, JR.call(JR.get(this, :dropCellPositionHistory), :jm_getLayerInterface, [JR.lget(f, :cellPosition)]))
            if (JR.lget(f, :layer) == AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER()) do
                throw({:jreturn, JR.lget(f, :emptyType)})
            end
            JR.lset(f, :rtsLayer, JR.lget(f, :layer))
            if !((JR.call(JR.lget(f, :rtsLayer), :jm_getType, []) == WaypointLayer.jm_getStaticType())) do
                throw({:jreturn, JR.lget(f, :emptyType)})
            end
        end
        throw({:jreturn, JR.lget(f, :currentType)})
    end)
  end

  def jm_getCustomType(this, a1, a2, a3), do: JR.scall(CustomMapGeneratorBase, :jm_getCustomType, [this, a1, a2, a3])


  def jm_getCustomMapArray(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :customMapArray)})
    end)
  end
end


