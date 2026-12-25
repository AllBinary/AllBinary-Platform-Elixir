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

defmodule RaceTrackGeographicMap do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BaseRaceTrackGeographicMap
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isValid), do: GeographicMapCellPosition
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :customMapGenerator, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_raceTrackInfo, p_raceTrackData, p_tiledLayerFactoryInterface, p_geographicMapCellPositionFactoryInterface, p_geographicMapCellPositionBaseFactory, p_geographicMapCellTypeFactory, p_customMapGeneratorBaseFactory) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_raceTrackInfo, p_raceTrackData, p_tiledLayerFactoryInterface, p_geographicMapCellPositionFactoryInterface, p_geographicMapCellPositionBaseFactory, p_geographicMapCellTypeFactory, p_customMapGeneratorBaseFactory)
    this
  end

  def jinit(this, p_raceTrackInfo, p_raceTrackData, p_tiledLayerFactoryInterface, p_geographicMapCellPositionFactoryInterface, p_geographicMapCellPositionBaseFactory, p_geographicMapCellTypeFactory, p_customMapGeneratorBaseFactory) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BaseRaceTrackGeographicMap.jinit(this, p_raceTrackInfo, p_raceTrackData, JR.call(p_tiledLayerFactoryInterface, :jm_getInstance, [p_raceTrackInfo, p_raceTrackData]), JR.call(BasicGeographicMapFactory.jnew(), :jm_getInstance, [p_raceTrackInfo, p_raceTrackData, p_tiledLayerFactoryInterface, p_geographicMapCellPositionFactoryInterface, p_geographicMapCellTypeFactory]), p_geographicMapCellPositionFactoryInterface, p_geographicMapCellPositionBaseFactory, p_geographicMapCellTypeFactory)
        RaceTrackGeographicMap.jinitfields(this)
        JR.rput(this, :customMapGenerator, JR.call(p_customMapGeneratorBaseFactory, :jm_create, [this]))
    end)
  end


  def jm_getCustomMapGenerator(this) do
    _ = this
    JR.get(this, :customMapGenerator)
  end


  def jm_isValid(this, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_customMapArray = JR.call(JR.get(this, :customMapGenerator), :jm_getCustomMapArray, [])
        if (JR.call(p_geographicMapCellPosition, :jm_getColumn, []) >= JR.alength(JR.aget(l_customMapArray, 0))) do
            JR.lset(f, :stringBuffer, StringMaker.jnew())
            JR.call(JR.lget(f, :stringBuffer), :jm_append, ["Column: "])
            JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.call(p_geographicMapCellPosition, :jm_getColumn, [])])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [" not in: "])
            JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.alength(JR.aget(l_customMapArray, 0))])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
            if (JR.call(p_geographicMapCellPosition, :jm_getColumn, []) == JR.alength(JR.aget(l_customMapArray, 0))) do
                throw({:jreturn, true})
            else
                throw({:jreturn, false})
            end
        else
            if (JR.call(p_geographicMapCellPosition, :jm_getRow, []) > JR.alength(l_customMapArray)) do
            JR.lset(f, :stringBuffer, StringMaker.jnew())
            JR.call(JR.lget(f, :stringBuffer), :jm_append, ["Row: "])
            JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.call(p_geographicMapCellPosition, :jm_getRow, [])])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [" not in: "])
            JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.alength(l_customMapArray)])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
            if (JR.call(p_geographicMapCellPosition, :jm_getRow, []) == JR.alength(l_customMapArray)) do
                throw({:jreturn, true})
            else
                throw({:jreturn, false})
            end
        end
        end
        throw({:jreturn, true})
    end)
  end
end


