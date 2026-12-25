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

  def jrc(), do: 1
  def jsuper(), do: RaceTrackDropCellPositionGenerator
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_SINGLETON(), do: JR.static_get(__MODULE__, :SINGLETON, fn -> nil end)
  def jstatic_set_SINGLETON(value), do: JR.static_put(__MODULE__, :SINGLETON, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SINGLETON, fn -> jstatic_set_SINGLETON(RaceTrackAdjacentDropCellPositionGenerator.jnew()) end)
    end)
    nil
  end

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
        JR.rput(this, :layerCoveringCellPositionsUtil, LayerCoveringCellPositionsUtil.jm_getInstance())
        JR.rput(this, :groupCommonFactory, GroupCommonFactory.jm_getInstance())
        JR.rput(this, :surroundingCellPositions, JR.anew(4, nil))
        JR.rput(this, :hashtable, JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, []))
        JR.rput(this, :geographicMapDirectionUtil, GeographicMapDirectionUtil.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    RaceTrackAdjacentDropCellPositionGenerator.jstatic_SINGLETON()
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
        JR.lset(f, :nonRoadGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
        l_geographicMapCellPositionFactory = JR.call(JR.get(this, :raceTrackGeographicMap), :jm_getGeographicMapCellPositionFactory, [])
        JR.aset(JR.get(this, :surroundingCellPositions), 0, JR.call(l_geographicMapCellPositionFactory, :jm_getAt, [p_column, JR.int32(p_row - 1)]))
        JR.aset(JR.get(this, :surroundingCellPositions), 1, JR.call(l_geographicMapCellPositionFactory, :jm_getAt, [p_column, JR.int32(p_row + 1)]))
        JR.aset(JR.get(this, :surroundingCellPositions), 2, JR.call(l_geographicMapCellPositionFactory, :jm_getAt, [JR.int32(p_column - 1), p_row]))
        JR.aset(JR.get(this, :surroundingCellPositions), 3, JR.call(l_geographicMapCellPositionFactory, :jm_getAt, [JR.int32(p_column + 1), p_row]))
        l_baseRaceTrackGeographicMap = JR.get(this, :raceTrackGeographicMap)
        l_raceTrackGeographicMapCellTypeFactory = JR.call(l_baseRaceTrackGeographicMap, :jm_getGeographicMapCellTypeFactory, [])
        JR.lset(f, :geographicMapCellPosition, nil)
        JR.lset(f, :raceTrackGeographicMapCellType, nil)
        JR.lset(f, :index, JR.alength(JR.get(this, :surroundingCellPositions)))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            JR.lset(f, :geographicMapCellPosition, JR.aget(JR.get(this, :surroundingCellPositions), JR.lget(f, :index)))
            JR.lset(f, :raceTrackGeographicMapCellType, JR.call(JR.get(this, :raceTrackGeographicMap), :jm_getCellTypeAt, [JR.lget(f, :geographicMapCellPosition)]))
            if !JR.call(l_raceTrackGeographicMapCellTypeFactory, :jm_isPath, [JR.lget(f, :raceTrackGeographicMapCellType)]) do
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
      _ = nil
        JR.call(JR.get(this, :hashtable), :jm_put, [AllBinaryGameLayerManager.jstatic_ID(), p_allBinaryGameLayerManager])
        JR.scall(RaceTrackDropCellPositionGenerator, :jm_update, [this, p_allBinaryGameLayerManager, p_geographicMapInterface])
    end)
  end


  def jm_drop(this, p_allBinaryLayerManager, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_geographicMapCellPosition = JR.call(JR.get(this, :list), :jm_get, [p_index])
        l_randomGeographicMapCellPosition = __MODULE__.jm_getFirstNonRoadAdjacentCellPosition(this, JR.call(l_geographicMapCellPosition, :jm_getColumn, []), JR.call(l_geographicMapCellPosition, :jm_getRow, []))
        if (l_randomGeographicMapCellPosition == nil) do
            throw({:jreturn, nil})
        end
        l_dropCellPositionHistory = DropCellPositionHistory.jm_getInstance()
        if !JR.call(l_dropCellPositionHistory, :jm_isCellPositionWithDrop, [l_geographicMapCellPosition]) do
            l_direction = JR.call(JR.get(this, :geographicMapDirectionUtil), :jm_getDirectionFromCellPositionToAdjacentCellPosition, [l_randomGeographicMapCellPosition, l_geographicMapCellPosition])
            l_objectCanBeNull = JR.call(JR.get(this, :hashtable), :jm_get, [JR.get(JR.get(this, :groupCommonFactory), :ID)])
            if (l_objectCanBeNull != nil) do
                nil
            else
                JR.call(JR.get(this, :hashtable), :jm_put, [JR.get(JR.get(this, :groupCommonFactory), :ID), JR.get(BasicGroupFactory.jm_getInstance(), :NONE_ARRAY)])
            end
            JR.call(JR.get(this, :hashtable), :jm_put, [JR.get(DirectionFactory.jm_getInstance(), :NAME), l_direction])
            l_point = JR.call(l_randomGeographicMapCellPosition, :jm_getPoint, [])
            l_x = JR.call(l_point, :jm_getX, [])
            l_y = JR.call(l_point, :jm_getY, [])
            l_z = JR.call(l_point, :jm_getZ, [])
            l_layerInterface = JR.call(JR.call(RaceTrackAdjacentDropLayerFactory.jm_getInstance(), :jm_getRandomInstance, []), :jm_getNextInstance, [JR.get(this, :hashtable), l_x, l_y, l_z])
            l_baseRaceTrackGeographicMap = JR.get(this, :raceTrackGeographicMap)
            l_list = JR.call(JR.get(this, :layerCoveringCellPositionsUtil), :jm_getAll, [l_baseRaceTrackGeographicMap, l_randomGeographicMapCellPosition, l_layerInterface, BasicArrayListD.jnew()])
            if JR.call(l_dropCellPositionHistory, :jm_anyCellPositionWithDrop, [l_list]) do
                throw({:jreturn, nil})
            end
            JR.lset(f, :geographicMapCellType, nil)
            JR.lset(f, :index2, JR.call(l_list, :jm_size, []))
            JR.jfor(fn -> (JR.lpreinc(f, :index2, -1, :int32) >= 0) end, fn -> nil end, fn ->
                JR.lset(f, :geographicMapCellType, JR.call(JR.get(this, :raceTrackGeographicMap), :jm_getCellTypeAt, [JR.call(l_list, :jm_get, [JR.lget(f, :index2)])]))
                if JR.call(JR.get(this, :raceTrackGeographicMapCellTypeFactory), :jm_isPath, [JR.lget(f, :geographicMapCellType)]) do
                    throw({:jreturn, nil})
                end
            end)
            JR.call(l_dropCellPositionHistory, :jm_addAll, [l_list, l_layerInterface])
            JR.call(p_allBinaryLayerManager, :jm_append, [l_layerInterface])
        end
    end)
  end

  def jm_drop(this, a1, a2), do: JR.scall(RaceTrackDropCellPositionGenerator, :jm_drop, [this, a1, a2])
end


