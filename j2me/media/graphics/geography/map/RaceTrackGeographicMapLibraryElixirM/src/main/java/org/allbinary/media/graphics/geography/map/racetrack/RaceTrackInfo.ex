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
      JR.lset(f, :id, p_id)
      JR.lset(f, :name, p_name)
      JR.lset(f, :raceTrackFrictionProperties, p_raceTrackFrictionProperties)
      JR.lset(f, :foregroundBasicColor, p_foregroundBasicColor)
      JR.lset(f, :backgroundBasicColor, p_backgroundBasicColor)
      JR.lset(f, :qualifyTime, p_qualifyTime)
      JR.lset(f, :worstContinuePosition, p_worstContinuePosition)
      JR.lset(f, :totalLaps, p_totalLaps)
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :id, JR.lget(f, :id))
        JR.put(this, :name, JR.lget(f, :name))
        JR.put(this, :raceTrackFrictionProperties, JR.lget(f, :raceTrackFrictionProperties))
        JR.put(this, :backgroundBasicColor, JR.lget(f, :backgroundBasicColor))
        JR.put(this, :foregroundBasicColor, JR.lget(f, :foregroundBasicColor))
        JR.put(this, :qualifyTime, JR.lget(f, :qualifyTime))
        JR.put(this, :worstContinuePosition, JR.lget(f, :worstContinuePosition))
        JR.put(this, :totalLaps, JR.lget(f, :totalLaps))
    end)
  end


  def jm_getId(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :id)})
    end)
  end


  def jm_setId(this, p_id) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :id, p_id)
        JR.put(this, :id, JR.lget(f, :id))
    end)
  end


  def jm_getName(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :name)})
    end)
  end


  def jm_setName(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :name, p_name)
        JR.put(this, :name, JR.lget(f, :name))
    end)
  end


  def jm_getQualifyTime(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :qualifyTime)})
    end)
  end


  def jm_setQualifyTime(this, p_qualifyTime) when is_integer(p_qualifyTime) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :qualifyTime, p_qualifyTime)
        JR.put(this, :qualifyTime, JR.lget(f, :qualifyTime))
    end)
  end


  def jm_getWorstContinuePosition(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :worstContinuePosition)})
    end)
  end


  def jm_setWorstContinuePosition(this, p_worstContinuePosition) when is_integer(p_worstContinuePosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :worstContinuePosition, p_worstContinuePosition)
        JR.put(this, :worstContinuePosition, JR.lget(f, :worstContinuePosition))
    end)
  end


  def jm_getTotalLaps(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :totalLaps)})
    end)
  end


  def jm_setTotalLaps(this, p_totalLaps) when is_integer(p_totalLaps) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :totalLaps, p_totalLaps)
        JR.put(this, :totalLaps, JR.lget(f, :totalLaps))
    end)
  end


  def jm_getForegroundBasicColor(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :foregroundBasicColor)})
    end)
  end


  def jm_setForegroundBasicColor(this, p_foregroundBasicColor) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :foregroundBasicColor, p_foregroundBasicColor)
        JR.put(this, :foregroundBasicColor, JR.lget(f, :foregroundBasicColor))
    end)
  end


  def jm_getBackgroundBasicColor(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :backgroundBasicColor)})
    end)
  end


  def jm_setBackgroundBasicColor(this, p_backgroundBasicColor) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :backgroundBasicColor, p_backgroundBasicColor)
        JR.put(this, :backgroundBasicColor, JR.lget(f, :backgroundBasicColor))
    end)
  end


  def jm_getRaceTrackFrictionProperties(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :raceTrackFrictionProperties)})
    end)
  end


  def jm_setRaceTrackFrictionProperties(this, p_raceTrackFrictionProperties) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :raceTrackFrictionProperties, p_raceTrackFrictionProperties)
        JR.put(this, :raceTrackFrictionProperties, JR.lget(f, :raceTrackFrictionProperties))
    end)
  end
end


