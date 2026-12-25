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

defmodule EmptyRaceRaceTrackGeographicMapCellTypeFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: RaceTrackGeographicMapCellTypeFactory
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instanceC(), do: JR.static_get(__MODULE__, :instanceC, fn -> nil end)
  def jstatic_set_instanceC(value), do: JR.static_put(__MODULE__, :instanceC, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instanceC, fn -> jstatic_set_instanceC(EmptyRaceRaceTrackGeographicMapCellTypeFactory.jnew()) end)
    end)
    nil
  end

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


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    EmptyRaceRaceTrackGeographicMapCellTypeFactory.jstatic_instanceC()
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
      RaceTrackGeographicMapCellTypeFactory.jinit(this)
      jinitfields(this)
        l_commonStrings = CommonStrings.jm_getInstance()
        JR.rput(this, :EMPTY_CELL_TYPE, RaceTrackGeographicMapCellType.jnew(JR.get(l_commonStrings, :EMPTY), 0, JR.get(PathFindingNodeCostInfoData.jm_getInstance(), :MAX_NODE_COST), 1))
        JR.rput(this, :EASY_CELL_TYPE, RaceTrackGeographicMapCellType.jnew("Easy", 19, 1, 0))
        JR.rput(this, :FINISH_LINE_ROAD_CELL_TYPE, JR.get(this, :DEFAULT_FINISH_LINE_ROAD_CELL_TYPE))
    end)
  end
end


