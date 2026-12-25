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

defmodule RaceTrackGeographicMapCellTypes do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(RaceTrackGeographicMapCellTypes.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :BOTTOM_LEFT_TURN_ROAD_CELL_TYPE, nil)
    JR.put(this, :BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE, nil)
    JR.put(this, :TOP_LEFT_TURN_ROAD_CELL_TYPE, nil)
    JR.put(this, :TOP_RIGHT_TURN_ROAD_CELL_TYPE, nil)
    JR.put(this, :HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE, nil)
    JR.put(this, :VERTICAL_STRAIGHT_ROAD_CELL_TYPE, nil)
    JR.put(this, :START_LINE_ROAD_CELL_TYPE, nil)
    JR.put(this, :DEFAULT_FINISH_LINE_ROAD_CELL_TYPE, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    RaceTrackGeographicMapCellTypes.jstatic_instance()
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
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :BOTTOM_LEFT_TURN_ROAD_CELL_TYPE, RaceTrackGeographicMapCellType.jnew("Bottom Left Turn", 1, 1, 0))
        JR.rput(this, :BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE, RaceTrackGeographicMapCellType.jnew("Bottom Right Turn", 2, 1, 0))
        JR.rput(this, :TOP_LEFT_TURN_ROAD_CELL_TYPE, RaceTrackGeographicMapCellType.jnew("Top Left Turn", 3, 1, 0))
        JR.rput(this, :TOP_RIGHT_TURN_ROAD_CELL_TYPE, RaceTrackGeographicMapCellType.jnew("Top Right Turne", 4, 1, 0))
        JR.rput(this, :HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE, RaceTrackGeographicMapCellType.jnew("Horizontal Straight", 5, 1, 0))
        JR.rput(this, :VERTICAL_STRAIGHT_ROAD_CELL_TYPE, RaceTrackGeographicMapCellType.jnew("Vertical Straight", 6, 1, 0))
        JR.rput(this, :START_LINE_ROAD_CELL_TYPE, RaceTrackGeographicMapCellType.jnew("Start Line", 7, 1, 0))
        JR.rput(this, :DEFAULT_FINISH_LINE_ROAD_CELL_TYPE, RaceTrackGeographicMapCellType.jnew("Finish Line", 8, 1, 0))
    end)
  end
end


