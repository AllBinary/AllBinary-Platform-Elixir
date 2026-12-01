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
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :raceTrackInfo, p_raceTrackInfo)
      JR.lset(f, :raceTrackData, p_raceTrackData)
      JR.lset(f, :tiledLayerFactoryInterface, p_tiledLayerFactoryInterface)
      JR.lset(f, :geographicMapCellPositionFactoryInterface, p_geographicMapCellPositionFactoryInterface)
      JR.lset(f, :geographicMapCellTypeFactory, p_geographicMapCellTypeFactory)
        throw({:jreturn, BasicGeographicMap.jnew(JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [JR.add(JR.add(JR.call(JR.call(JR.lget(f, :raceTrackInfo), :jm_getId, []), :jm_intValue, []), 100), 1)]), JR.call(JR.lget(f, :raceTrackInfo), :jm_getName, []), JR.call(JR.lget(f, :raceTrackData), :jm_getCellTypeIdToGeographicMapCellTypeArray, []), JR.call(JR.lget(f, :tiledLayerFactoryInterface), :jm_getMiniInstance, [JR.lget(f, :raceTrackData)]), JR.get(BasicColorFactory.jm_getInstance(), :CLEAR_COLOR), JR.get(BasicColorFactory.jm_getInstance(), :CLEAR_COLOR), JR.lget(f, :geographicMapCellPositionFactoryInterface), GeographicMapCellPositionBaseFactory.jnew(), JR.lget(f, :geographicMapCellTypeFactory))})
    end)
  end
end


