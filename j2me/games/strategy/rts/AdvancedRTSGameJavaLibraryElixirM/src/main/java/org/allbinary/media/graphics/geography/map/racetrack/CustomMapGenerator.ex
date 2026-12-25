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

  def jrc(), do: 1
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
        
        
        
        JR.rput(this, :dropCellPositionHistory, DropCellPositionHistory.jm_getInstance())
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
      CustomMapGeneratorBase.jinit(this)
      jinitfields(this)
        JR.rput(this, :raceTrackGeographicMap, p_raceTrackGeographicMap)
        JR.rput(this, :geographicMapCellTypeFactory, JR.call(JR.get(this, :raceTrackGeographicMap), :jm_getGeographicMapCellTypeFactory, []))
        l_mapArray = JR.call(JR.call(p_raceTrackGeographicMap, :jm_getRaceTrackData, []), :jm_getMapArray, [])
        l_size2 = JR.alength(JR.aget(l_mapArray, 0))
        JR.rput(this, :customMapArray, JR.anew_of(JR.alength(l_mapArray), fn -> JR.anew(l_size2, 0) end))
        if ((JR.alength(l_mapArray) != JR.alength(JR.get(this, :customMapArray))) || (JR.alength(JR.aget(l_mapArray, 0)) != JR.alength(JR.aget(JR.get(this, :customMapArray), 0)))) do
            throw({:jexception, JR.exception("Exception", "Array Incorrect")})
        end
    end)
  end


  def jm_copyMapIntoCustomMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_mapArray = JR.call(JR.call(JR.get(this, :raceTrackGeographicMap), :jm_getRaceTrackData, []), :jm_getMapArray, [])
        l_startIndex2 = JR.int32(JR.alength(JR.aget(l_mapArray, 0)) - 1)
        (jloop_n77590 = fn jloop_n77590, l_index ->
          if (l_index >= 0) do
            (jloop_n77598 = fn jloop_n77598, l_index2 ->
              if (l_index2 >= 0) do
                JR.aset(JR.aget(JR.get(this, :customMapArray), l_index), l_index2, JR.call(this, :jm_getCustomType, [l_index2, l_index, JR.aget(JR.aget(l_mapArray, l_index), l_index2)]))
                jloop_n77598.(jloop_n77598, JR.int32(l_index2 - 1))
              end
            end
            jloop_n77598.(jloop_n77598, l_startIndex2))
            jloop_n77590.(jloop_n77590, JR.int32(l_index - 1))
          end
        end
        jloop_n77590.(jloop_n77590, JR.int32(JR.alength(l_mapArray) - 1)))
    end)
  end


  def jm_getCustomType(this, p_column, p_row, p_currentType) when is_integer(p_column) and is_integer(p_row) and is_integer(p_currentType) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_emptyType = JR.call(JR.get(this, :geographicMapCellTypeFactory), :jm_getEmptyType, [])
        l_geographicMapCellPositionFactory = JR.call(JR.get(this, :raceTrackGeographicMap), :jm_getGeographicMapCellPositionFactory, [])
        l_cellPosition = JR.call(l_geographicMapCellPositionFactory, :jm_getAt, [p_column, p_row])
        if JR.call(JR.get(this, :dropCellPositionHistory), :jm_isCellPositionWithDrop, [l_cellPosition]) do
            l_layer = JR.call(JR.get(this, :dropCellPositionHistory), :jm_getLayerInterface, [l_cellPosition])
            if (l_layer == AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER()) do
                throw({:jreturn, l_emptyType})
            end
            l_rtsLayer = l_layer
            if !((JR.call(l_rtsLayer, :jm_getType, []) == WaypointLayer.jm_getStaticType())) do
                throw({:jreturn, l_emptyType})
            end
        end
        throw({:jreturn, p_currentType})
    end)
  end

  def jm_getCustomType(this, a1, a2, a3), do: JR.scall(CustomMapGeneratorBase, :jm_getCustomType, [this, a1, a2, a3])


  def jm_getCustomMapArray(this) do
    _ = this
    JR.get(this, :customMapArray)
  end
end


