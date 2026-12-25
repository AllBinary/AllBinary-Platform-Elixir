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

  def jrc(), do: 1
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
        JR.rput(this, :list, BasicArrayListD.jnew())
        
        JR.put(this, :STRAIGHTAWAY, 4)
        JR.rput(this, :raceTrackGeographicMap, NullRaceTrackGeographicMap.jstatic_NULL_RACE_TRACK_GEOGRAPHIC_MAP())
        JR.rput(this, :raceTrackGeographicMapCellTypeFactory, GeographicMapCellTypeFactory.jm_getInstance())
        JR.rput(this, :basicArrayListUtil, BasicArrayListUtil.jm_getInstance())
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
        JR.rput(this, :timeDelayHelper, TimeDelayHelper.jnew(10000))
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :list), :jm_clear, [])
    end)
  end


  def jm_isDropAllowedAt(this, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_raceTrackGeographicMapCellType = JR.call(JR.get(this, :raceTrackGeographicMap), :jm_getCellTypeAt, [p_geographicMapCellPosition])
        l_raceTrackGeographicMapCellTypeFactory = JR.get(this, :raceTrackGeographicMapCellTypeFactory)
        if ((l_raceTrackGeographicMapCellType == JR.get(l_raceTrackGeographicMapCellTypeFactory, :HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE)) || (l_raceTrackGeographicMapCellType == JR.get(l_raceTrackGeographicMapCellTypeFactory, :VERTICAL_STRAIGHT_ROAD_CELL_TYPE))) do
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
        __MODULE__.jm_init(this)
        l_baseRaceTrackGeographicMap = p_geographicMapInterface
        JR.rput(this, :raceTrackGeographicMap, l_baseRaceTrackGeographicMap)
        JR.rput(this, :raceTrackGeographicMapCellTypeFactory, JR.call(l_baseRaceTrackGeographicMap, :jm_getGeographicMapCellTypeFactory, []))
        l_roadGeographicMapCellHistory = RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance()
        l_trackedList = JR.call(l_roadGeographicMapCellHistory, :jm_getTracked, [])
        JR.lset(f, :geographicMapCellPosition, nil)
        l_lastIndex = JR.int32(JR.call(l_trackedList, :jm_size, []) - 1)
        JR.lset(f, :total, 0)
        JR.lset(f, :ahead, 0)
        JR.lset(f, :index, l_lastIndex)
        JR.jfor(fn -> (JR.lget(f, :index) > 0) end, fn -> JR.lpostinc(f, :index, -1, :int32) end, fn ->
            JR.lset(f, :geographicMapCellPosition, JR.call(l_trackedList, :jm_get, [JR.lget(f, :index)]))
            JR.lset(f, :total, 0)
            JR.lset(f, :ahead, JR.lget(f, :index))
            JR.jwhile(fn -> JR.call(this, :jm_isDropAllowedAt, [JR.call(l_trackedList, :jm_get, [JR.lget(f, :ahead)])]) end, fn ->
                JR.lpostinc(f, :total, 1, :int32)
                if (JR.lget(f, :total) > JR.get(this, :STRAIGHTAWAY)) do
                    JR.call(JR.get(this, :list), :jm_add, [JR.lget(f, :geographicMapCellPosition)])
                    throw(:jbreak)
                end
                JR.lpostinc(f, :ahead, 1, :int32)
                if (JR.lget(f, :ahead) > l_lastIndex) do
                    throw(:jbreak)
                end
            end)
        end)
        l_size = JR.call(JR.get(this, :list), :jm_size, [])
        (jloop_n73425 = fn jloop_n73425, l_index ->
          if (l_index >= 0) do
            JR.call(this, :jm_drop, [p_allBinaryGameLayerManager, l_index])
            jloop_n73425.(jloop_n73425, JR.int32(l_index - 1))
          end
        end
        jloop_n73425.(jloop_n73425, JR.int32(l_size - 1)))
    end)
  end


  def jm_processTick(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :timeDelayHelper), :jm_isTime, [JR.get(GameTickTimeDelayHelperFactory.jm_getInstance(), :startTime)]) do
            l_index = JR.call(JR.get(this, :basicArrayListUtil), :jm_getRandomIndex, [JR.get(this, :list)])
            JR.call(this, :jm_drop, [p_allBinaryLayerManager, l_index])
        end
    end)
  end


  def jm_drop(this, p_allBinaryLayerManager, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", JR.get(CommonStrings.jm_getInstance(), :NOT_IMPLEMENTED))})
    end)
  end

  def jm_drop(this, a1, a2), do: JR.scall(BaseDropCellPositionGenerator, :jm_drop, [this, a1, a2])
end


