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

defmodule RaceTrackAdjacentDropCellPositionGenerator do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: RaceTrackDropCellPositionGenerator
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_SINGLETON(), do: JR.static_get(__MODULE__, :SINGLETON, fn -> RaceTrackAdjacentDropCellPositionGenerator.jnew() end)
  def jstatic_set_SINGLETON(value), do: JR.static_put(__MODULE__, :SINGLETON, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :layerCoveringCellPositionsUtil, nil)
    JR.put(this, :groupCommonFactory, nil)
    JR.put(this, :surroundingCellPositions, nil)
    JR.put(this, :hashtable, nil)
    JR.put(this, :geographicMapDirectionUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :layerCoveringCellPositionsUtil, LayerCoveringCellPositionsUtil.jm_getInstance())
        JR.put(this, :groupCommonFactory, GroupCommonFactory.jm_getInstance())
        JR.put(this, :surroundingCellPositions, JR.anew(4, nil))
        JR.put(this, :hashtable, JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, []))
        JR.put(this, :geographicMapDirectionUtil, GeographicMapDirectionUtil.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, RaceTrackAdjacentDropCellPositionGenerator.jstatic_SINGLETON()})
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
      RaceTrackDropCellPositionGenerator.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_getFirstNonRoadAdjacentCellPosition(this, p_column, p_row) when is_integer(p_column) and is_integer(p_row) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :column, p_column)
      JR.lset(f, :row, p_row)
        JR.lset(f, :nonRoadGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
        JR.lset(f, :geographicMapCellPositionFactory, JR.call(JR.get(this, :raceTrackGeographicMap), :jm_getGeographicMapCellPositionFactory, []))
        JR.aset(JR.get(this, :surroundingCellPositions), 0, JR.call(JR.lget(f, :geographicMapCellPositionFactory), :jm_getAt, [JR.lget(f, :column), JR.int32(JR.lget(f, :row) - 1)]))
        JR.aset(JR.get(this, :surroundingCellPositions), 1, JR.call(JR.lget(f, :geographicMapCellPositionFactory), :jm_getAt, [JR.lget(f, :column), JR.int32(JR.lget(f, :row) + 1)]))
        JR.aset(JR.get(this, :surroundingCellPositions), 2, JR.call(JR.lget(f, :geographicMapCellPositionFactory), :jm_getAt, [JR.int32(JR.lget(f, :column) - 1), JR.lget(f, :row)]))
        JR.aset(JR.get(this, :surroundingCellPositions), 3, JR.call(JR.lget(f, :geographicMapCellPositionFactory), :jm_getAt, [JR.int32(JR.lget(f, :column) + 1), JR.lget(f, :row)]))
        JR.lset(f, :baseRaceTrackGeographicMap, JR.get(this, :raceTrackGeographicMap))
        JR.lset(f, :raceTrackGeographicMapCellTypeFactory, JR.call(JR.lget(f, :baseRaceTrackGeographicMap), :jm_getGeographicMapCellTypeFactory, []))
        JR.lset(f, :geographicMapCellPosition, nil)
        JR.lset(f, :raceTrackGeographicMapCellType, nil)
        JR.lset(f, :index, JR.alength(JR.get(this, :surroundingCellPositions)))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1) >= 0) end, fn -> nil end, fn ->
            JR.lset(f, :geographicMapCellPosition, JR.aget(JR.get(this, :surroundingCellPositions), JR.lget(f, :index)))
            JR.lset(f, :raceTrackGeographicMapCellType, JR.call(JR.get(this, :raceTrackGeographicMap), :jm_getCellTypeAt, [JR.lget(f, :geographicMapCellPosition)]))
            if !JR.call(JR.lget(f, :raceTrackGeographicMapCellTypeFactory), :jm_isPath, [JR.lget(f, :raceTrackGeographicMapCellType)]) do
                JR.lset(f, :nonRoadGeographicMapCellPosition, JR.lget(f, :geographicMapCellPosition))
                throw(:jbreak)
            end
        end)
        throw({:jreturn, JR.lget(f, :nonRoadGeographicMapCellPosition)})
    end)
  end

  def jm_getFirstNonRoadAdjacentCellPosition(this, a1, a2), do: JR.scall(RaceTrackDropCellPositionGenerator, :jm_getFirstNonRoadAdjacentCellPosition, [this, a1, a2])


  def jm_update(this, p_allBinaryGameLayerManager, p_geographicMapInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :allBinaryGameLayerManager, p_allBinaryGameLayerManager)
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
        JR.call(JR.get(this, :hashtable), :jm_put, [AllBinaryGameLayerManager.jstatic_ID(), JR.lget(f, :allBinaryGameLayerManager)])
        JR.scall(RaceTrackDropCellPositionGenerator, :jm_update, [this, JR.lget(f, :allBinaryGameLayerManager), JR.lget(f, :geographicMapInterface)])
    end)
  end


  def jm_drop(this, p_allBinaryLayerManager, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :allBinaryLayerManager, p_allBinaryLayerManager)
      JR.lset(f, :index, p_index)
        JR.lset(f, :geographicMapCellPosition, JR.call(JR.get(this, :list), :jm_get, [JR.lget(f, :index)]))
        JR.lset(f, :randomGeographicMapCellPosition, JR.call(this, :jm_getFirstNonRoadAdjacentCellPosition, [JR.call(JR.lget(f, :geographicMapCellPosition), :jm_getColumn, []), JR.call(JR.lget(f, :geographicMapCellPosition), :jm_getRow, [])]))
        if (JR.lget(f, :randomGeographicMapCellPosition) == nil) do
            throw({:jreturn, nil})
        end
        JR.lset(f, :dropCellPositionHistory, DropCellPositionHistory.jm_getInstance())
        if !JR.call(JR.lget(f, :dropCellPositionHistory), :jm_isCellPositionWithDrop, [JR.lget(f, :geographicMapCellPosition)]) do
            JR.lset(f, :direction, JR.call(JR.get(this, :geographicMapDirectionUtil), :jm_getDirectionFromCellPositionToAdjacentCellPosition, [JR.lget(f, :randomGeographicMapCellPosition), JR.lget(f, :geographicMapCellPosition)]))
            JR.lset(f, :objectCanBeNull, JR.call(JR.get(this, :hashtable), :jm_get, [JR.get(JR.get(this, :groupCommonFactory), :ID)]))
            if (JR.lget(f, :objectCanBeNull) != nil) do
                nil
            else
                JR.call(JR.get(this, :hashtable), :jm_put, [JR.get(JR.get(this, :groupCommonFactory), :ID), JR.get(BasicGroupFactory.jm_getInstance(), :NONE_ARRAY)])
            end
            JR.call(JR.get(this, :hashtable), :jm_put, [JR.get(DirectionFactory.jm_getInstance(), :NAME), JR.lget(f, :direction)])
            JR.lset(f, :point, JR.call(JR.lget(f, :randomGeographicMapCellPosition), :jm_getPoint, []))
            JR.lset(f, :x, JR.call(JR.lget(f, :point), :jm_getX, []))
            JR.lset(f, :y, JR.call(JR.lget(f, :point), :jm_getY, []))
            JR.lset(f, :z, JR.call(JR.lget(f, :point), :jm_getZ, []))
            JR.lset(f, :layerInterface, JR.call(JR.call(RaceTrackAdjacentDropLayerFactory.jm_getInstance(), :jm_getRandomInstance, []), :jm_getNextInstance, [JR.get(this, :hashtable), JR.lget(f, :x), JR.lget(f, :y), JR.lget(f, :z)]))
            JR.lset(f, :baseRaceTrackGeographicMap, JR.get(this, :raceTrackGeographicMap))
            JR.lset(f, :list, JR.call(JR.get(this, :layerCoveringCellPositionsUtil), :jm_getAll, [JR.lget(f, :baseRaceTrackGeographicMap), JR.lget(f, :randomGeographicMapCellPosition), JR.lget(f, :layerInterface), BasicArrayListD.jnew()]))
            if JR.call(JR.lget(f, :dropCellPositionHistory), :jm_anyCellPositionWithDrop, [JR.lget(f, :list)]) do
                throw({:jreturn, nil})
            end
            JR.lset(f, :geographicMapCellType, nil)
            JR.lset(f, :index2, JR.call(JR.lget(f, :list), :jm_size, []))
            JR.jfor(fn -> (JR.lpreinc(f, :index2, -1) >= 0) end, fn -> nil end, fn ->
                JR.lset(f, :geographicMapCellType, JR.call(JR.get(this, :raceTrackGeographicMap), :jm_getCellTypeAt, [JR.call(JR.lget(f, :list), :jm_get, [JR.lget(f, :index2)])]))
                if JR.call(JR.get(this, :raceTrackGeographicMapCellTypeFactory), :jm_isPath, [JR.lget(f, :geographicMapCellType)]) do
                    throw({:jreturn, nil})
                end
            end)
            JR.call(JR.lget(f, :dropCellPositionHistory), :jm_addAll, [JR.lget(f, :list), JR.lget(f, :layerInterface)])
            JR.call(JR.lget(f, :allBinaryLayerManager), :jm_append, [JR.lget(f, :layerInterface)])
        end
    end)
  end

  def jm_drop(this, a1, a2), do: JR.scall(RaceTrackDropCellPositionGenerator, :jm_drop, [this, a1, a2])
end


