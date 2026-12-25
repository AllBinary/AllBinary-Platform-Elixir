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

defmodule BasicGeographicMapFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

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


  def jm_getInstance(this, p_raceTrackInfo, p_raceTrackData, p_tiledLayerFactoryInterface, p_geographicMapCellPositionFactoryInterface, p_geographicMapCellTypeFactory) do
    _ = this
    BasicGeographicMap.jnew(JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [JR.int32(JR.int32(JR.call(JR.call(p_raceTrackInfo, :jm_getId, []), :jm_intValue, []) + 100) + 1)]), JR.call(p_raceTrackInfo, :jm_getName, []), JR.call(p_raceTrackData, :jm_getCellTypeIdToGeographicMapCellTypeArray, []), JR.call(p_tiledLayerFactoryInterface, :jm_getMiniInstance, [p_raceTrackData]), JR.get(BasicColorFactory.jm_getInstance(), :CLEAR_COLOR), JR.get(BasicColorFactory.jm_getInstance(), :CLEAR_COLOR), p_geographicMapCellPositionFactoryInterface, GeographicMapCellPositionBaseFactory.jnew(), p_geographicMapCellTypeFactory)
  end
end


