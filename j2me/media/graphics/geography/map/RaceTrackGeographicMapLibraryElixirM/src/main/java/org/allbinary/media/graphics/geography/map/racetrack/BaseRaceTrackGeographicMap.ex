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
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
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
      JR.lset(f, :raceTrackInfo, p_raceTrackInfo)
      JR.lset(f, :raceTrackData, p_raceTrackData)
      JR.lset(f, :tiledLayer, p_tiledLayer)
      JR.lset(f, :miniGeographicMap, p_miniGeographicMap)
      JR.lset(f, :geographicMapCellPositionFactoryInterface, p_geographicMapCellPositionFactoryInterface)
      JR.lset(f, :geographicMapCellPositionBaseFactory, p_geographicMapCellPositionBaseFactory)
      JR.lset(f, :geographicMapCellTypeFactory, p_geographicMapCellTypeFactory)
        BasicGeographicMap.jinit(this, JR.call(JR.lget(f, :raceTrackInfo), :jm_getId, []), JR.call(JR.lget(f, :raceTrackInfo), :jm_getName, []), JR.call(JR.lget(f, :raceTrackData), :jm_getCellTypeIdToGeographicMapCellTypeArray, []), JR.lget(f, :tiledLayer), JR.call(JR.lget(f, :raceTrackInfo), :jm_getForegroundBasicColor, []), JR.call(JR.lget(f, :raceTrackInfo), :jm_getBackgroundBasicColor, []), JR.lget(f, :geographicMapCellPositionFactoryInterface), JR.lget(f, :geographicMapCellPositionBaseFactory), JR.lget(f, :geographicMapCellTypeFactory))
        BaseRaceTrackGeographicMap.jinitfields(this)
        JR.put(this, :raceTrackInfo, JR.lget(f, :raceTrackInfo))
        JR.put(this, :raceTrackData, JR.lget(f, :raceTrackData))
        JR.put(this, :miniGeographicMap, JR.lget(f, :miniGeographicMap))
        JR.lset(f, :miniTiledLayer, JR.call(JR.get(this, :miniGeographicMap), :jm_getAllBinaryTiledLayer, []))
        if (JR.call(JR.lget(f, :miniTiledLayer), :jm_getColumns, []) != JR.call(JR.call(this, :jm_getGeographicMapCellPositionFactory, []), :jm_getColumns, [])) do
            JR.lset(f, :error, JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["RaceTrackMap has incorrect Mini Map columns: "]), :jm_appendint, [JR.int32(JR.call(JR.lget(f, :miniTiledLayer), :jm_getColumns, []))]), :jm_append, [" != "]), :jm_appendint, [JR.int32(JR.call(JR.call(this, :jm_getGeographicMapCellPositionFactory, []), :jm_getColumns, []))]), :jm_toString, []))
            JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.lget(f, :commonStrings), :EXCEPTION), this, JR.get(JR.lget(f, :commonStrings), :CONSTRUCTOR)])
            throw({:jexception, JR.exception("Exception", JR.lget(f, :error))})
        end
        if (JR.call(JR.lget(f, :miniTiledLayer), :jm_getRows, []) != JR.call(JR.call(this, :jm_getGeographicMapCellPositionFactory, []), :jm_getRows, [])) do
            JR.lset(f, :error, "RaceTrackMap has incorrect Mini Map rows")
            JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.lget(f, :commonStrings), :EXCEPTION), this, JR.get(JR.lget(f, :commonStrings), :CONSTRUCTOR)])
            throw({:jexception, JR.exception("Exception", JR.lget(f, :error))})
        end
    end)
  end


  def jm_getRaceTrackInfo(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :raceTrackInfo)})
    end)
  end


  def jm_setRaceTrackInfo(this, p_aRaceTrackInfo) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :aRaceTrackInfo, p_aRaceTrackInfo)
        JR.put(this, :raceTrackInfo, JR.lget(f, :aRaceTrackInfo))
    end)
  end


  def jm_setMiniBasicGeographicMap(this, p_miniBasicGeographicMap) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :miniBasicGeographicMap, p_miniBasicGeographicMap)
        JR.put(this, :miniGeographicMap, JR.lget(f, :miniBasicGeographicMap))
    end)
  end


  def jm_getMiniBasicGeographicMap(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :miniGeographicMap)})
    end)
  end


  def jm_getRaceTrackData(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :raceTrackData)})
    end)
  end


  def jm_setRaceTrackData(this, p_raceTrackData) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :raceTrackData, p_raceTrackData)
        JR.put(this, :raceTrackData, JR.lget(f, :raceTrackData))
    end)
  end


  def jm_getId(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.scall(BasicGeographicMap, :jm_getId, [this])})
    end)
  end


  def jm_getName(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.scall(BasicGeographicMap, :jm_getName, [this])})
    end)
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(BasicGeographicMap, :jm_reset, [this])
    end)
  end


  def jm_getAllBinaryTiledLayer(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.scall(BasicGeographicMap, :jm_getAllBinaryTiledLayer, [this])})
    end)
  end


  def jm_getCellTypeFromMapCellTypeInt(this, p_cellTypeId) when is_integer(p_cellTypeId) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :cellTypeId, p_cellTypeId)
        throw({:jreturn, JR.scall(BasicGeographicMap, :jm_getCellTypeFromMapCellTypeInt, [this, JR.lget(f, :cellTypeId)])})
    end)
  end

  def jm_getCellTypeFromMapCellTypeInt(this, a1), do: JR.scall(BasicGeographicMap, :jm_getCellTypeFromMapCellTypeInt, [this, a1])


  def jm_getCellTypeAt(this, p_cellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :cellPosition, p_cellPosition)
        throw({:jreturn, JR.scall(BasicGeographicMap, :jm_getCellTypeAt, [this, JR.lget(f, :cellPosition)])})
    end)
  end


  def jm_getForegroundBasicColor(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.scall(BasicGeographicMap, :jm_getForegroundBasicColor, [this])})
    end)
  end


  def jm_getBackgroundBasicColor(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.scall(BasicGeographicMap, :jm_getBackgroundBasicColor, [this])})
    end)
  end
end


