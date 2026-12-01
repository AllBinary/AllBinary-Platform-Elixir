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
        JR.put(this, :previousGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
        JR.put(this, :previousOnPathGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
        JR.put(this, :nextUnvisitedOnPathGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
        JR.put(this, :nextOnPathGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
        JR.put(this, :nextChosenOnPathGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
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
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :previousGeographicMapCellPosition)})
    end)
  end


  def jm_setPreviousGeographicMapCellPosition(this, p_previousGeographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :previousGeographicMapCellPosition, p_previousGeographicMapCellPosition)
        JR.put(this, :previousGeographicMapCellPosition, JR.lget(f, :previousGeographicMapCellPosition))
    end)
  end


  def jm_getPreviousOnPathGeographicMapCellPosition(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :previousOnPathGeographicMapCellPosition)})
    end)
  end


  def jm_setPreviousOnPathGeographicMapCellPosition(this, p_previousOnPathGeographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :previousOnPathGeographicMapCellPosition, p_previousOnPathGeographicMapCellPosition)
        JR.put(this, :previousOnPathGeographicMapCellPosition, JR.lget(f, :previousOnPathGeographicMapCellPosition))
    end)
  end


  def jm_getNextUnvisitedOnPathGeographicMapCellPosition(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :nextUnvisitedOnPathGeographicMapCellPosition)})
    end)
  end


  def jm_setNextUnvisitedOnPathGeographicMapCellPosition(this, p_nextUnvisitedOnPathGeographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :nextUnvisitedOnPathGeographicMapCellPosition, p_nextUnvisitedOnPathGeographicMapCellPosition)
        JR.put(this, :nextUnvisitedOnPathGeographicMapCellPosition, JR.lget(f, :nextUnvisitedOnPathGeographicMapCellPosition))
    end)
  end


  def jm_getNextOnPathGeographicMapCellPosition(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :nextOnPathGeographicMapCellPosition)})
    end)
  end


  def jm_setNextOnPathGeographicMapCellPosition(this, p_nextOnPathGeographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :nextOnPathGeographicMapCellPosition, p_nextOnPathGeographicMapCellPosition)
        JR.put(this, :nextOnPathGeographicMapCellPosition, JR.lget(f, :nextOnPathGeographicMapCellPosition))
    end)
  end


  def jm_getNextChosenOnPathGeographicMapCellPosition(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :nextChosenOnPathGeographicMapCellPosition)})
    end)
  end


  def jm_setNextChosenOnPathGeographicMapCellPosition(this, p_nextChosenOnPathGeographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :nextChosenOnPathGeographicMapCellPosition, p_nextChosenOnPathGeographicMapCellPosition)
        JR.put(this, :nextChosenOnPathGeographicMapCellPosition, JR.lget(f, :nextChosenOnPathGeographicMapCellPosition))
    end)
  end
end


