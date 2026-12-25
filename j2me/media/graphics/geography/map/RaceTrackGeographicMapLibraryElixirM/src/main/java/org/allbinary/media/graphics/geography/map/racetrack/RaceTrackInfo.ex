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

defmodule RaceTrackInfo do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setId), do: J.Integer
  def jparam_type(:jm_setName), do: String
  def jparam_type(:jm_setForegroundBasicColor), do: BasicColor
  def jparam_type(:jm_setBackgroundBasicColor), do: BasicColor
  def jparam_type(:jm_setRaceTrackFrictionProperties), do: RaceTrackFrictionProperties
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :id, nil)
    JR.put(this, :name, nil)
    JR.put(this, :raceTrackFrictionProperties, nil)
    JR.put(this, :foregroundBasicColor, nil)
    JR.put(this, :backgroundBasicColor, nil)
    JR.put(this, :qualifyTime, 0)
    JR.put(this, :worstContinuePosition, 0)
    JR.put(this, :totalLaps, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_id, p_name, p_raceTrackFrictionProperties, p_foregroundBasicColor, p_backgroundBasicColor, p_qualifyTime, p_worstContinuePosition, p_totalLaps) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_qualifyTime) and is_integer(p_worstContinuePosition) and is_integer(p_totalLaps) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_id, p_name, p_raceTrackFrictionProperties, p_foregroundBasicColor, p_backgroundBasicColor, p_qualifyTime, p_worstContinuePosition, p_totalLaps)
    this
  end

  def jinit(this, p_id, p_name, p_raceTrackFrictionProperties, p_foregroundBasicColor, p_backgroundBasicColor, p_qualifyTime, p_worstContinuePosition, p_totalLaps) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_qualifyTime) and is_integer(p_worstContinuePosition) and is_integer(p_totalLaps) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :id, p_id)
        JR.rput(this, :name, p_name)
        JR.rput(this, :raceTrackFrictionProperties, p_raceTrackFrictionProperties)
        JR.rput(this, :backgroundBasicColor, p_backgroundBasicColor)
        JR.rput(this, :foregroundBasicColor, p_foregroundBasicColor)
        JR.put(this, :qualifyTime, p_qualifyTime)
        JR.put(this, :worstContinuePosition, p_worstContinuePosition)
        JR.put(this, :totalLaps, p_totalLaps)
    end)
  end


  def jm_getId(this) do
    _ = this
    JR.get(this, :id)
  end


  def jm_setId(this, p_id) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :id, p_id)
    end)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end


  def jm_setName(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :name, p_name)
    end)
  end


  def jm_getQualifyTime(this) do
    _ = this
    JR.get(this, :qualifyTime)
  end


  def jm_setQualifyTime(this, p_qualifyTime) when is_integer(p_qualifyTime) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :qualifyTime, p_qualifyTime)
    end)
  end


  def jm_getWorstContinuePosition(this) do
    _ = this
    JR.get(this, :worstContinuePosition)
  end


  def jm_setWorstContinuePosition(this, p_worstContinuePosition) when is_integer(p_worstContinuePosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :worstContinuePosition, p_worstContinuePosition)
    end)
  end


  def jm_getTotalLaps(this) do
    _ = this
    JR.get(this, :totalLaps)
  end


  def jm_setTotalLaps(this, p_totalLaps) when is_integer(p_totalLaps) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :totalLaps, p_totalLaps)
    end)
  end


  def jm_getForegroundBasicColor(this) do
    _ = this
    JR.get(this, :foregroundBasicColor)
  end


  def jm_setForegroundBasicColor(this, p_foregroundBasicColor) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :foregroundBasicColor, p_foregroundBasicColor)
    end)
  end


  def jm_getBackgroundBasicColor(this) do
    _ = this
    JR.get(this, :backgroundBasicColor)
  end


  def jm_setBackgroundBasicColor(this, p_backgroundBasicColor) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :backgroundBasicColor, p_backgroundBasicColor)
    end)
  end


  def jm_getRaceTrackFrictionProperties(this) do
    _ = this
    JR.get(this, :raceTrackFrictionProperties)
  end


  def jm_setRaceTrackFrictionProperties(this, p_raceTrackFrictionProperties) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :raceTrackFrictionProperties, p_raceTrackFrictionProperties)
    end)
  end
end


