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

defmodule TiledLayerFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getInstance), do: RaceTrackData
  def jparam_type(:jm_getMiniInstance), do: RaceTrackData
  def jparam_type(_), do: nil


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


  def jm_getInstance(this, p_raceTrackData) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :raceTrackData, p_raceTrackData)
        JR.lset(f, :mapArray, JR.call(JR.lget(f, :raceTrackData), :jm_getMapArray, []))
        throw({:jreturn, TiledLayer.jnew(JR.alength(JR.aget(JR.lget(f, :mapArray), 0)), JR.alength(JR.lget(f, :mapArray)), JR.call(JR.lget(f, :raceTrackData), :jm_getTileSetImage, []), JR.call(JR.lget(f, :raceTrackData), :jm_getCellWidth, []), JR.call(JR.lget(f, :raceTrackData), :jm_getCellHeight, []))})
    end)
  end


  def jm_getMiniInstance(this, p_raceTrackData) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :raceTrackData, p_raceTrackData)
        JR.lset(f, :mapArray, JR.call(JR.lget(f, :raceTrackData), :jm_getMapArray, []))
        throw({:jreturn, TiledLayer.jnew(JR.alength(JR.aget(JR.lget(f, :mapArray), 0)), JR.alength(JR.lget(f, :mapArray)), JR.call(JR.lget(f, :raceTrackData), :jm_getMiniTileSetImage, []), JR.call(JR.lget(f, :raceTrackData), :jm_getMiniCellWidth, []), JR.call(JR.lget(f, :raceTrackData), :jm_getMiniCellHeight, []))})
    end)
  end
end


