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

defmodule RaceTrackRandomDropCellPositionGenerator do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: RaceTrackDropCellPositionGenerator
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_SINGLETON(), do: JR.static_get(__MODULE__, :SINGLETON, fn -> RaceTrackRandomDropCellPositionGenerator.jnew() end)
  def jstatic_set_SINGLETON(value), do: JR.static_put(__MODULE__, :SINGLETON, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :myRandomFactory, nil)
    JR.put(this, :cellsPerRowOrColumn, 0)
    JR.put(this, :totalCells, 0)
    JR.put(this, :rowArray, nil)
    JR.put(this, :columnArray, nil)
    JR.put(this, :cellWidth, 0)
    JR.put(this, :cellHeight, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :myRandomFactory, MyRandomFactory.jm_getInstance())
        JR.put(this, :cellsPerRowOrColumn, 3)
        JR.put(this, :totalCells, JR.int32(JR.get(this, :cellsPerRowOrColumn) * JR.get(this, :cellsPerRowOrColumn)))
        JR.put(this, :rowArray, JR.afrom([0, 1, 2, 0, 1, 2, 0, 1, 2]))
        JR.put(this, :columnArray, JR.afrom([0, 0, 0, 1, 1, 1, 2, 2, 2]))
        
        
    nil
  end


  def jm_getInstance() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, RaceTrackRandomDropCellPositionGenerator.jstatic_SINGLETON()})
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


  def jm_update(this, p_allBinaryGameLayerManager, p_geographicMapInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :allBinaryGameLayerManager, p_allBinaryGameLayerManager)
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
        JR.scall(RaceTrackDropCellPositionGenerator, :jm_update, [this, JR.lget(f, :allBinaryGameLayerManager), JR.lget(f, :geographicMapInterface)])
        JR.lset(f, :tiledLayer, JR.call(JR.lget(f, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []))
        JR.put(this, :cellWidth, JR.divide(JR.call(JR.lget(f, :tiledLayer), :jm_getCellWidth, []), JR.get(this, :cellsPerRowOrColumn)))
        JR.put(this, :cellHeight, JR.divide(JR.call(JR.lget(f, :tiledLayer), :jm_getCellHeight, []), JR.get(this, :cellsPerRowOrColumn)))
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
        JR.lset(f, :point, JR.call(JR.lget(f, :geographicMapCellPosition), :jm_getPoint, []))
        JR.lset(f, :randomCell, JR.call(JR.get(this, :myRandomFactory), :jm_getAbsoluteNextInt, [JR.get(this, :totalCells)]))
        JR.lset(f, :row, JR.aget(JR.get(this, :rowArray), JR.lget(f, :randomCell)))
        JR.lset(f, :column, JR.aget(JR.get(this, :columnArray), JR.lget(f, :randomCell)))
        JR.lset(f, :x, JR.add(JR.call(JR.lget(f, :point), :jm_getX, []), (JR.int32(JR.lget(f, :row) * JR.get(this, :cellWidth)))))
        JR.lset(f, :y, JR.add(JR.call(JR.lget(f, :point), :jm_getY, []), (JR.int32(JR.lget(f, :column) * JR.get(this, :cellHeight)))))
        JR.lset(f, :pickedUpLayerInterfaceFactory, JR.call(DropLayerFactory.jm_getInstance(), :jm_getRandomInstance, []))
        JR.lset(f, :tiledLayer, JR.call(JR.get(this, :raceTrackGeographicMap), :jm_getAllBinaryTiledLayer, []))
        JR.lset(f, :pickupLayer, JR.call(PickupLayerCircularStaticPool.jm_getInstance(), :jm_getInstanceXYZ, [JR.lget(f, :pickedUpLayerInterfaceFactory), JR.lget(f, :x), JR.lget(f, :y), JR.add(JR.call(JR.lget(f, :tiledLayer), :jm_getZP, []), 3)]))
        JR.call(JR.lget(f, :pickupLayer), :jm_setTiledLayer, [JR.lget(f, :tiledLayer)])
        JR.call(JR.lget(f, :allBinaryLayerManager), :jm_append, [JR.lget(f, :pickupLayer)])
    end)
  end

  def jm_drop(this, a1, a2), do: JR.scall(RaceTrackDropCellPositionGenerator, :jm_drop, [this, a1, a2])
end


