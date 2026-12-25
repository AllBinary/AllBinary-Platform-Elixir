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
# package org.allbinary.media.graphics.geography.pathfinding

defmodule GeographicMapCellPathHistoryInfo do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setPreviousGeographicMapCellPosition), do: GeographicMapCellPosition
  def jparam_type(:jm_setPreviousOnPathGeographicMapCellPosition), do: GeographicMapCellPosition
  def jparam_type(:jm_setNextUnvisitedOnPathGeographicMapCellPosition), do: GeographicMapCellPosition
  def jparam_type(:jm_setNextOnPathGeographicMapCellPosition), do: GeographicMapCellPosition
  def jparam_type(:jm_setNextChosenOnPathGeographicMapCellPosition), do: GeographicMapCellPosition
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :previousGeographicMapCellPosition, nil)
    JR.put(this, :previousOnPathGeographicMapCellPosition, nil)
    JR.put(this, :nextUnvisitedOnPathGeographicMapCellPosition, nil)
    JR.put(this, :nextOnPathGeographicMapCellPosition, nil)
    JR.put(this, :nextChosenOnPathGeographicMapCellPosition, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :previousGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
        JR.rput(this, :previousOnPathGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
        JR.rput(this, :nextUnvisitedOnPathGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
        JR.rput(this, :nextOnPathGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
        JR.rput(this, :nextChosenOnPathGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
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


  def jm_getPreviousGeographicMapCellPosition(this) do
    _ = this
    JR.get(this, :previousGeographicMapCellPosition)
  end


  def jm_setPreviousGeographicMapCellPosition(this, p_previousGeographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :previousGeographicMapCellPosition, p_previousGeographicMapCellPosition)
    end)
  end


  def jm_getPreviousOnPathGeographicMapCellPosition(this) do
    _ = this
    JR.get(this, :previousOnPathGeographicMapCellPosition)
  end


  def jm_setPreviousOnPathGeographicMapCellPosition(this, p_previousOnPathGeographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :previousOnPathGeographicMapCellPosition, p_previousOnPathGeographicMapCellPosition)
    end)
  end


  def jm_getNextUnvisitedOnPathGeographicMapCellPosition(this) do
    _ = this
    JR.get(this, :nextUnvisitedOnPathGeographicMapCellPosition)
  end


  def jm_setNextUnvisitedOnPathGeographicMapCellPosition(this, p_nextUnvisitedOnPathGeographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :nextUnvisitedOnPathGeographicMapCellPosition, p_nextUnvisitedOnPathGeographicMapCellPosition)
    end)
  end


  def jm_getNextOnPathGeographicMapCellPosition(this) do
    _ = this
    JR.get(this, :nextOnPathGeographicMapCellPosition)
  end


  def jm_setNextOnPathGeographicMapCellPosition(this, p_nextOnPathGeographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :nextOnPathGeographicMapCellPosition, p_nextOnPathGeographicMapCellPosition)
    end)
  end


  def jm_getNextChosenOnPathGeographicMapCellPosition(this) do
    _ = this
    JR.get(this, :nextChosenOnPathGeographicMapCellPosition)
  end


  def jm_setNextChosenOnPathGeographicMapCellPosition(this, p_nextChosenOnPathGeographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :nextChosenOnPathGeographicMapCellPosition, p_nextChosenOnPathGeographicMapCellPosition)
    end)
  end
end


