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

defmodule RaceTrackGeographicMapCellTypeFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: GeographicMapCellTypeFactory
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isPath), do: GeographicMapCellType
  def jparam_type(_), do: nil

def jstatic_instanceC(), do: JR.static_get(__MODULE__, :instanceC, fn -> RaceTrackGeographicMapCellTypeFactory.jnew() end)
  def jstatic_set_instanceC(value), do: JR.static_put(__MODULE__, :instanceC, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :EMPTY_CELL_TYPE, nil)
    JR.put(this, :EASY_CELL_TYPE, nil)
    JR.put(this, :BOTTOM_LEFT_TURN_ROAD_CELL_TYPE, nil)
    JR.put(this, :BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE, nil)
    JR.put(this, :TOP_LEFT_TURN_ROAD_CELL_TYPE, nil)
    JR.put(this, :TOP_RIGHT_TURN_ROAD_CELL_TYPE, nil)
    JR.put(this, :HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE, nil)
    JR.put(this, :VERTICAL_STRAIGHT_ROAD_CELL_TYPE, nil)
    JR.put(this, :START_LINE_ROAD_CELL_TYPE, nil)
    JR.put(this, :DEFAULT_FINISH_LINE_ROAD_CELL_TYPE, nil)
    JR.put(this, :FINISH_LINE_ROAD_CELL_TYPE, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :EMPTY_CELL_TYPE, GeographicMapCellType.jnew(0, -1))
        JR.put(this, :EASY_CELL_TYPE, JR.get(this, :EMPTY_CELL_TYPE))
        
        
        
        
        
        
        
        
        JR.put(this, :FINISH_LINE_ROAD_CELL_TYPE, GeographicMapCellType.jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE())
    nil
  end


  def jm_getInstance() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, RaceTrackGeographicMapCellTypeFactory.jstatic_instanceC()})
    end)
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      GeographicMapCellTypeFactory.jinit(this)
      jinitfields(this)
        JR.lset(f, :raceTrackGeographicMapCellTypes, RaceTrackGeographicMapCellTypes.jm_getInstance())
        JR.put(this, :BOTTOM_LEFT_TURN_ROAD_CELL_TYPE, JR.get(JR.lget(f, :raceTrackGeographicMapCellTypes), :BOTTOM_LEFT_TURN_ROAD_CELL_TYPE))
        JR.put(this, :BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE, JR.get(JR.lget(f, :raceTrackGeographicMapCellTypes), :BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE))
        JR.put(this, :TOP_LEFT_TURN_ROAD_CELL_TYPE, JR.get(JR.lget(f, :raceTrackGeographicMapCellTypes), :TOP_LEFT_TURN_ROAD_CELL_TYPE))
        JR.put(this, :TOP_RIGHT_TURN_ROAD_CELL_TYPE, JR.get(JR.lget(f, :raceTrackGeographicMapCellTypes), :TOP_RIGHT_TURN_ROAD_CELL_TYPE))
        JR.put(this, :HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE, JR.get(JR.lget(f, :raceTrackGeographicMapCellTypes), :HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE))
        JR.put(this, :VERTICAL_STRAIGHT_ROAD_CELL_TYPE, JR.get(JR.lget(f, :raceTrackGeographicMapCellTypes), :VERTICAL_STRAIGHT_ROAD_CELL_TYPE))
        JR.put(this, :START_LINE_ROAD_CELL_TYPE, JR.get(JR.lget(f, :raceTrackGeographicMapCellTypes), :START_LINE_ROAD_CELL_TYPE))
        JR.put(this, :DEFAULT_FINISH_LINE_ROAD_CELL_TYPE, JR.get(JR.lget(f, :raceTrackGeographicMapCellTypes), :DEFAULT_FINISH_LINE_ROAD_CELL_TYPE))
    end)
  end


  def jm_getStartType(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.call(JR.get(this, :START_LINE_ROAD_CELL_TYPE), :jm_getType, [])})
    end)
  end


  def jm_getEndType(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.call(JR.get(this, :FINISH_LINE_ROAD_CELL_TYPE), :jm_getType, [])})
    end)
  end


  def jm_getEmptyType(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.call(JR.get(this, :EMPTY_CELL_TYPE), :jm_getType, [])})
    end)
  end


  def jm_isPath(this, p_cellType) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :cellType, p_cellType)
        if ((JR.lget(f, :cellType) != JR.get(this, :EMPTY_CELL_TYPE)) && (JR.lget(f, :cellType) != JR.get(this, :EASY_CELL_TYPE))) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end


