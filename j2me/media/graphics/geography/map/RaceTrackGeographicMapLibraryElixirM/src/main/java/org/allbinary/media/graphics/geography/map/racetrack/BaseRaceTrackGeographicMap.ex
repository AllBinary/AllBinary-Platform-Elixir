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

defmodule BaseRaceTrackGeographicMap do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicGeographicMap
  def jinterfaces(), do: [RaceTrackGeographicMapInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setRaceTrackInfo), do: RaceTrackInfo
  def jparam_type(:jm_setMiniBasicGeographicMap), do: BasicGeographicMap
  def jparam_type(:jm_setRaceTrackData), do: RaceTrackData
  def jparam_type(:jm_getCellTypeAt), do: GeographicMapCellPosition
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :raceTrackInfo, nil)
    JR.put(this, :raceTrackData, nil)
    JR.put(this, :miniGeographicMap, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
    nil
  end


  def jnew(p_raceTrackInfo, p_raceTrackData, p_tiledLayer, p_miniGeographicMap, p_geographicMapCellPositionFactoryInterface, p_geographicMapCellPositionBaseFactory, p_geographicMapCellTypeFactory) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_raceTrackInfo, p_raceTrackData, p_tiledLayer, p_miniGeographicMap, p_geographicMapCellPositionFactoryInterface, p_geographicMapCellPositionBaseFactory, p_geographicMapCellTypeFactory)
    this
  end

  def jinit(this, p_raceTrackInfo, p_raceTrackData, p_tiledLayer, p_miniGeographicMap, p_geographicMapCellPositionFactoryInterface, p_geographicMapCellPositionBaseFactory, p_geographicMapCellTypeFactory) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicGeographicMap.jinit(this, JR.call(p_raceTrackInfo, :jm_getId, []), JR.call(p_raceTrackInfo, :jm_getName, []), JR.call(p_raceTrackData, :jm_getCellTypeIdToGeographicMapCellTypeArray, []), p_tiledLayer, JR.call(p_raceTrackInfo, :jm_getForegroundBasicColor, []), JR.call(p_raceTrackInfo, :jm_getBackgroundBasicColor, []), p_geographicMapCellPositionFactoryInterface, p_geographicMapCellPositionBaseFactory, p_geographicMapCellTypeFactory)
        BaseRaceTrackGeographicMap.jinitfields(this)
        JR.rput(this, :raceTrackInfo, p_raceTrackInfo)
        JR.rput(this, :raceTrackData, p_raceTrackData)
        JR.rput(this, :miniGeographicMap, p_miniGeographicMap)
        l_miniTiledLayer = JR.call(JR.get(this, :miniGeographicMap), :jm_getAllBinaryTiledLayer, [])
        if (JR.call(l_miniTiledLayer, :jm_getColumns, []) != JR.call(JR.call(this, :jm_getGeographicMapCellPositionFactory, []), :jm_getColumns, [])) do
            JR.lset(f, :error, JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["RaceTrackMap has incorrect Mini Map columns: "]), :jm_appendint, [JR.call(l_miniTiledLayer, :jm_getColumns, [])]), :jm_append, [" != "]), :jm_appendint, [JR.call(JR.call(this, :jm_getGeographicMapCellPositionFactory, []), :jm_getColumns, [])]), :jm_toString, []))
            JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.lget(f, :commonStrings), :EXCEPTION), this, JR.get(JR.lget(f, :commonStrings), :CONSTRUCTOR)])
            throw({:jexception, JR.exception("Exception", JR.lget(f, :error))})
        end
        if (JR.call(l_miniTiledLayer, :jm_getRows, []) != JR.call(JR.call(this, :jm_getGeographicMapCellPositionFactory, []), :jm_getRows, [])) do
            JR.lset(f, :error, "RaceTrackMap has incorrect Mini Map rows")
            JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.lget(f, :commonStrings), :EXCEPTION), this, JR.get(JR.lget(f, :commonStrings), :CONSTRUCTOR)])
            throw({:jexception, JR.exception("Exception", JR.lget(f, :error))})
        end
    end)
  end


  def jm_getRaceTrackInfo(this) do
    _ = this
    JR.get(this, :raceTrackInfo)
  end


  def jm_setRaceTrackInfo(this, p_aRaceTrackInfo) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :raceTrackInfo, p_aRaceTrackInfo)
    end)
  end


  def jm_setMiniBasicGeographicMap(this, p_miniBasicGeographicMap) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :miniGeographicMap, p_miniBasicGeographicMap)
    end)
  end


  def jm_getMiniBasicGeographicMap(this) do
    _ = this
    JR.get(this, :miniGeographicMap)
  end


  def jm_getRaceTrackData(this) do
    _ = this
    JR.get(this, :raceTrackData)
  end


  def jm_setRaceTrackData(this, p_raceTrackData) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :raceTrackData, p_raceTrackData)
    end)
  end


  def jm_getId(this) do
    _ = this
    JR.scall(BasicGeographicMap, :jm_getId, [this])
  end


  def jm_getName(this) do
    _ = this
    JR.scall(BasicGeographicMap, :jm_getName, [this])
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(BasicGeographicMap, :jm_reset, [this])
    end)
  end


  def jm_getAllBinaryTiledLayer(this) do
    _ = this
    JR.scall(BasicGeographicMap, :jm_getAllBinaryTiledLayer, [this])
  end


  def jm_getCellTypeFromMapCellTypeInt(this, p_cellTypeId) when is_integer(p_cellTypeId) do
    _ = this
    JR.scall(BasicGeographicMap, :jm_getCellTypeFromMapCellTypeInt, [this, p_cellTypeId])
  end

  def jm_getCellTypeFromMapCellTypeInt(this, a1), do: JR.scall(BasicGeographicMap, :jm_getCellTypeFromMapCellTypeInt, [this, a1])


  def jm_getCellTypeAt(this, p_cellPosition) do
    _ = this
    JR.scall(BasicGeographicMap, :jm_getCellTypeAt, [this, p_cellPosition])
  end


  def jm_getForegroundBasicColor(this) do
    _ = this
    JR.scall(BasicGeographicMap, :jm_getForegroundBasicColor, [this])
  end


  def jm_getBackgroundBasicColor(this) do
    _ = this
    JR.scall(BasicGeographicMap, :jm_getBackgroundBasicColor, [this])
  end
end


