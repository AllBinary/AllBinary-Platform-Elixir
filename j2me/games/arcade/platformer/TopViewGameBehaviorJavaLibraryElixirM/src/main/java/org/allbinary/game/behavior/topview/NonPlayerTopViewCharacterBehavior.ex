# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.behavior.topview

defmodule NonPlayerTopViewCharacterBehavior do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: TopViewCharacterBehavior
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :geographicMapBehavior, nil)
    JR.put(this, :CLIFF, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :geographicMapBehavior, MultiGeographicMapBehavior.jnew())
        JR.put(this, :CLIFF, BasicTerrainInfo.jnew(JR.get(AngleFactory.jm_getInstance(), :DOWN)))
    nil
  end

  def jinit(this) do
    TopViewCharacterBehavior.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_terrainEvent(this, p_layer, p_direction, p_x, p_y, p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, p_geographicMapCellPosition) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :layer, p_layer)
      JR.lset(f, :direction, p_direction)
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
      JR.lset(f, :geographicMapInterfaceArray, p_geographicMapInterfaceArray)
      JR.lset(f, :geographicMapCellTypeArray, p_geographicMapCellTypeArray)
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
        JR.lset(f, :maxColumns, JR.call(JR.call(JR.aget(JR.lget(f, :geographicMapInterfaceArray), 0), :jm_getAllBinaryTiledLayer, []), :jm_getColumns, []))
        if ((JR.call(JR.lget(f, :geographicMapCellPosition), :jm_getColumn, []) > 0) && (JR.call(JR.lget(f, :geographicMapCellPosition), :jm_getColumn, []) < JR.lget(f, :maxColumns))) do
            JR.lset(f, :nextTerrainGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
            JR.lset(f, :geographicMapCellPositionFactory, JR.call(JR.aget(JR.lget(f, :geographicMapInterfaceArray), 0), :jm_getGeographicMapCellPositionFactory, []))
            if (JR.lget(f, :direction) == JR.get(DirectionFactory.jm_getInstance(), :LEFT)) do
                JR.lset(f, :nextTerrainGeographicMapCellPosition, JR.call(JR.lget(f, :geographicMapCellPositionFactory), :jm_getAt, [(JR.call(JR.lget(f, :geographicMapCellPosition), :jm_getColumn, []) - 1), JR.call(JR.lget(f, :geographicMapCellPosition), :jm_getRow, [])]))
            else
                if (JR.lget(f, :direction) == JR.get(DirectionFactory.jm_getInstance(), :RIGHT)) do
                JR.lset(f, :nextTerrainGeographicMapCellPosition, JR.call(JR.lget(f, :geographicMapCellPositionFactory), :jm_getAt, [JR.add(JR.call(JR.lget(f, :geographicMapCellPosition), :jm_getColumn, []), 1), JR.call(JR.lget(f, :geographicMapCellPosition), :jm_getRow, [])]))
            end
            end
            JR.call(JR.get(this, :geographicMapBehavior), :jm_getCellTypeAt, [JR.lget(f, :geographicMapInterfaceArray), JR.lget(f, :geographicMapCellTypeArray), JR.lget(f, :nextTerrainGeographicMapCellPosition)])
            JR.lset(f, :hasSolidBlock, JR.call(this, :jm_hasSolidBlock, [JR.lget(f, :geographicMapInterfaceArray), JR.lget(f, :geographicMapCellTypeArray)]))
            if !JR.lget(f, :hasSolidBlock) do
                JR.lset(f, :terrainEvent, JR.call(TerrainEventCircularStaticPool.jm_getInstance(), :jm_getNext, [JR.get(this, :CLIFF)]))
                JR.call(TerrainEventHandler.jm_getInstance(JR.lget(f, :layer)), :jm_fireEvent, [JR.lget(f, :terrainEvent)])
            end
        end
    end)
  end

  def jm_terrainEvent(this, a1, a2, a3, a4, a5, a6, a7), do: JR.scall(TopViewCharacterBehavior, :jm_terrainEvent, [this, a1, a2, a3, a4, a5, a6, a7])


  def jm_terrainMove(this, p_layer, p_geographicMapInterfaceArray, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :layer, p_layer)
      JR.lset(f, :geographicMapInterfaceArray, p_geographicMapInterfaceArray)
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
        JR.call(JR.lget(f, :layer), :jm_moveDXY, [JR.lget(f, :x), JR.lget(f, :y)])
    end)
  end

  def jm_terrainMove(this, a1, a2, a3, a4), do: JR.scall(TopViewCharacterBehavior, :jm_terrainMove, [this, a1, a2, a3, a4])
end


