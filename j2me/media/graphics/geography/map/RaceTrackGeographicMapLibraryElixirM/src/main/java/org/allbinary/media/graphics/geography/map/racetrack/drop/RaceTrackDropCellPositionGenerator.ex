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
# package org.allbinary.media.graphics.geography.map.racetrack.drop

defmodule RaceTrackDropCellPositionGenerator do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: BaseDropCellPositionGenerator
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isDropAllowedAt), do: GeographicMapCellPosition
  def jparam_type(:jm_processTick), do: AllBinaryLayerManager
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :list, nil)
    JR.put(this, :timeDelayHelper, nil)
    JR.put(this, :STRAIGHTAWAY, 0)
    JR.put(this, :raceTrackGeographicMap, nil)
    JR.put(this, :raceTrackGeographicMapCellTypeFactory, nil)
    JR.put(this, :basicArrayListUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :list, BasicArrayListD.jnew())
        
        JR.put(this, :STRAIGHTAWAY, 4)
        JR.put(this, :raceTrackGeographicMap, NullRaceTrackGeographicMap.jstatic_NULL_RACE_TRACK_GEOGRAPHIC_MAP())
        JR.put(this, :raceTrackGeographicMapCellTypeFactory, GeographicMapCellTypeFactory.jm_getInstance())
        JR.put(this, :basicArrayListUtil, BasicArrayListUtil.jm_getInstance())
    nil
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
      BaseDropCellPositionGenerator.jinit(this)
      jinitfields(this)
        JR.put(this, :timeDelayHelper, TimeDelayHelper.jnew(10000))
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :list), :jm_clear, [])
    end)
  end


  def jm_isDropAllowedAt(this, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
        JR.lset(f, :raceTrackGeographicMapCellType, JR.call(JR.get(this, :raceTrackGeographicMap), :jm_getCellTypeAt, [JR.lget(f, :geographicMapCellPosition)]))
        JR.lset(f, :raceTrackGeographicMapCellTypeFactory, JR.get(this, :raceTrackGeographicMapCellTypeFactory))
        if ((JR.lget(f, :raceTrackGeographicMapCellType) == JR.get(JR.lget(f, :raceTrackGeographicMapCellTypeFactory), :HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE)) || (JR.lget(f, :raceTrackGeographicMapCellType) == JR.get(JR.lget(f, :raceTrackGeographicMapCellTypeFactory), :VERTICAL_STRAIGHT_ROAD_CELL_TYPE))) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_update(this, p_allBinaryGameLayerManager, p_geographicMapInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :allBinaryGameLayerManager, p_allBinaryGameLayerManager)
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
        JR.call(this, :jm_init, [])
        JR.lset(f, :baseRaceTrackGeographicMap, JR.lget(f, :geographicMapInterface))
        JR.put(this, :raceTrackGeographicMap, JR.lget(f, :baseRaceTrackGeographicMap))
        JR.put(this, :raceTrackGeographicMapCellTypeFactory, JR.call(JR.lget(f, :baseRaceTrackGeographicMap), :jm_getGeographicMapCellTypeFactory, []))
        JR.lset(f, :roadGeographicMapCellHistory, RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance())
        JR.lset(f, :trackedList, JR.call(JR.lget(f, :roadGeographicMapCellHistory), :jm_getTracked, []))
        JR.lset(f, :geographicMapCellPosition, nil)
        JR.lset(f, :lastIndex, JR.int32(JR.call(JR.lget(f, :trackedList), :jm_size, []) - 1))
        JR.lset(f, :total, 0)
        JR.lset(f, :ahead, 0)
        JR.lset(f, :index, JR.lget(f, :lastIndex))
        JR.jfor(fn -> (JR.lget(f, :index) > 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
            JR.lset(f, :geographicMapCellPosition, JR.call(JR.lget(f, :trackedList), :jm_get, [JR.lget(f, :index)]))
            JR.lset(f, :total, 0)
            JR.lset(f, :ahead, JR.lget(f, :index))
            JR.jwhile(fn -> JR.call(this, :jm_isDropAllowedAt, [JR.call(JR.lget(f, :trackedList), :jm_get, [JR.lget(f, :ahead)])]) end, fn ->
                JR.lpostinc(f, :total, 1)
                if (JR.lget(f, :total) > JR.get(this, :STRAIGHTAWAY)) do
                    JR.call(JR.get(this, :list), :jm_add, [JR.lget(f, :geographicMapCellPosition)])
                    throw(:jbreak)
                end
                JR.lpostinc(f, :ahead, 1)
                if (JR.lget(f, :ahead) > JR.lget(f, :lastIndex)) do
                    throw(:jbreak)
                end
            end)
        end)
        JR.lset(f, :size, JR.call(JR.get(this, :list), :jm_size, []))
        JR.lset(f, :index, JR.int32(JR.lget(f, :size) - 1))
        JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
            JR.call(this, :jm_drop, [JR.lget(f, :allBinaryGameLayerManager), JR.lget(f, :index)])
        end)
    end)
  end


  def jm_processTick(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :allBinaryLayerManager, p_allBinaryLayerManager)
        if JR.call(JR.get(this, :timeDelayHelper), :jm_isTime, [JR.get(GameTickTimeDelayHelperFactory.jm_getInstance(), :startTime)]) do
            JR.lset(f, :index, JR.call(JR.get(this, :basicArrayListUtil), :jm_getRandomIndex, [JR.get(this, :list)]))
            JR.call(this, :jm_drop, [JR.lget(f, :allBinaryLayerManager), JR.lget(f, :index)])
        end
    end)
  end


  def jm_drop(this, p_allBinaryLayerManager, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :allBinaryLayerManager, p_allBinaryLayerManager)
      JR.lset(f, :index, p_index)
        throw({:jexception, JR.exception("Exception", JR.get(CommonStrings.jm_getInstance(), :NOT_IMPLEMENTED))})
    end)
  end

  def jm_drop(this, a1, a2), do: JR.scall(BaseDropCellPositionGenerator, :jm_drop, [this, a1, a2])
end


