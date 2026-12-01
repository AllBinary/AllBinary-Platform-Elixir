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

defmodule RaceTrackGeographicMapInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jinterfaces(), do: [GeographicMapInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setRaceTrackInfo), do: RaceTrackInfo
  def jparam_type(:jm_setRaceTrackData), do: RaceTrackData
  def jparam_type(_), do: nil



  def jm_getRaceTrackInfo(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getRaceTrackInfo")})
    end)
  end


  def jm_setRaceTrackInfo(this, p_aRaceTrackInfo) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :aRaceTrackInfo, p_aRaceTrackInfo)
      throw({:jexception, JR.exception("AbstractMethodError", "setRaceTrackInfo")})
    end)
  end


  def jm_getRaceTrackData(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getRaceTrackData")})
    end)
  end


  def jm_setRaceTrackData(this, p_raceTrackData) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :raceTrackData, p_raceTrackData)
      throw({:jexception, JR.exception("AbstractMethodError", "setRaceTrackData")})
    end)
  end
end


