# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

defmodule NullRaceTrackGeographicMap do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jinterfaces(), do: [RaceTrackGeographicMapInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getCellTypeAt), do: GeographicMapCellPosition
  def jparam_type(:jm_setRaceTrackInfo), do: RaceTrackInfo
  def jparam_type(:jm_setRaceTrackData), do: RaceTrackData
  def jparam_type(_), do: nil

def jstatic_NULL_RACE_TRACK_GEOGRAPHIC_MAP(), do: JR.static_get(__MODULE__, :NULL_RACE_TRACK_GEOGRAPHIC_MAP, fn -> NullRaceTrackGeographicMap.jnew() end)
  def jstatic_set_NULL_RACE_TRACK_GEOGRAPHIC_MAP(value), do: JR.static_put(__MODULE__, :NULL_RACE_TRACK_GEOGRAPHIC_MAP, value)

  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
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


  def jm_getId(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getName(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getAllBinaryTiledLayer(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getCellPositionsAt(this, p_layer, p_currentCellPositionArray, p_cellPositionArray) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :layer, p_layer)
      JR.lset(f, :currentCellPositionArray, p_currentCellPositionArray)
      JR.lset(f, :cellPositionArray, p_cellPositionArray)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getCellPositionAtXY(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getCellPositionAtXYNoThrow(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getCellTypeFromMapCellTypeInt(this, p_cellTypeId) when is_integer(p_cellTypeId) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :cellTypeId, p_cellTypeId)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getCellTypeAtXY(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getCellTypeAt(this, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getGeographicMapCellPositionFactory(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getGeographicMapCellPositionFactoryInterface(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getForegroundBasicColor(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getBackgroundBasicColor(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getRaceTrackInfo(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_setRaceTrackInfo(this, p_aRaceTrackInfo) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :aRaceTrackInfo, p_aRaceTrackInfo)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getRaceTrackData(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_setRaceTrackData(this, p_raceTrackData) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :raceTrackData, p_raceTrackData)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end
end


