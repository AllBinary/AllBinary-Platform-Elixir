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

  def jrc(), do: 1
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
        JR.rput(this, :geographicMapBehavior, MultiGeographicMapBehavior.jnew())
        JR.rput(this, :CLIFF, BasicTerrainInfo.jnew(JR.get(AngleFactory.jm_getInstance(), :DOWN)))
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
        l_maxColumns = JR.call(JR.call(JR.aget(p_geographicMapInterfaceArray, 0), :jm_getAllBinaryTiledLayer, []), :jm_getColumns, [])
        if ((JR.call(p_geographicMapCellPosition, :jm_getColumn, []) > 0) && (JR.call(p_geographicMapCellPosition, :jm_getColumn, []) < l_maxColumns)) do
            JR.lset(f, :nextTerrainGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
            l_geographicMapCellPositionFactory = JR.call(JR.aget(p_geographicMapInterfaceArray, 0), :jm_getGeographicMapCellPositionFactory, [])
            if (p_direction == JR.get(DirectionFactory.jm_getInstance(), :LEFT)) do
                JR.lset(f, :nextTerrainGeographicMapCellPosition, JR.call(l_geographicMapCellPositionFactory, :jm_getAt, [JR.int32(JR.call(p_geographicMapCellPosition, :jm_getColumn, []) - 1), JR.call(p_geographicMapCellPosition, :jm_getRow, [])]))
            else
                if (p_direction == JR.get(DirectionFactory.jm_getInstance(), :RIGHT)) do
                JR.lset(f, :nextTerrainGeographicMapCellPosition, JR.call(l_geographicMapCellPositionFactory, :jm_getAt, [JR.int32(JR.call(p_geographicMapCellPosition, :jm_getColumn, []) + 1), JR.call(p_geographicMapCellPosition, :jm_getRow, [])]))
            end
            end
            JR.call(JR.get(this, :geographicMapBehavior), :jm_getCellTypeAt, [p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, JR.lget(f, :nextTerrainGeographicMapCellPosition)])
            l_hasSolidBlock = JR.call(this, :jm_hasSolidBlock, [p_geographicMapInterfaceArray, p_geographicMapCellTypeArray])
            if !l_hasSolidBlock do
                l_terrainEvent = JR.call(TerrainEventCircularStaticPool.jm_getInstance(), :jm_getNext, [JR.get(this, :CLIFF)])
                JR.call(TerrainEventHandler.jm_getInstance(p_layer), :jm_fireEvent, [l_terrainEvent])
            end
        end
    end)
  end

  def jm_terrainEvent(this, a1, a2, a3, a4, a5, a6, a7), do: JR.scall(TopViewCharacterBehavior, :jm_terrainEvent, [this, a1, a2, a3, a4, a5, a6, a7])


  def jm_terrainMove(this, p_layer, p_geographicMapInterfaceArray, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_layer, :jm_moveDXY, [p_x, p_y])
    end)
  end

  def jm_terrainMove(this, a1, a2, a3, a4), do: JR.scall(TopViewCharacterBehavior, :jm_terrainMove, [this, a1, a2, a3, a4])
end


