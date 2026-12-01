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
# package org.allbinary.media.graphics.geography.map.topview

defmodule BasicTopViewGeographicMapCellTypeFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: GeographicMapCellTypeFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isPath), do: GeographicMapCellType
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :BLOCK_CELL_TYPE, nil)
    JR.put(this, :OFF_MAP_CELL_TYPE, nil)
    JR.put(this, :FLOOR_CELL_TYPE, nil)
    JR.put(this, :DOOR_CELL_TYPE, nil)
    JR.put(this, :STAIRS_UP_CELL_TYPE, nil)
    JR.put(this, :STAIRS_DOWN_CELL_TYPE, nil)
    JR.put(this, :OTHER_CELL_TYPE, nil)
    JR.put(this, :maxTileId, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_tileTypeToTileIdsMap, p_maxTileId) when is_integer(p_maxTileId) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_tileTypeToTileIdsMap, p_maxTileId)
    this
  end

  def jinit(this, p_tileTypeToTileIdsMap, p_maxTileId) when is_integer(p_maxTileId) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :tileTypeToTileIdsMap, p_tileTypeToTileIdsMap)
      JR.lset(f, :maxTileId, p_maxTileId)
      GeographicMapCellTypeFactory.jinit(this)
      jinitfields(this)
        JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.lget(f, :commonStrings), :START), this, JR.get(JR.lget(f, :commonStrings), :CONSTRUCTOR)])
        JR.put(this, :maxTileId, JR.lget(f, :maxTileId))
        JR.lset(f, :basicTopViewGeographicMapStrings, BasicTopViewGeographicMapStrings.jm_getInstance())
        JR.lset(f, :geographicMapCellTypeFactory, GeographicMapCellTypeFactory.jm_getInstance())
        JR.lset(f, :geographicMapCellTypeArray, JR.call(JR.lget(f, :geographicMapCellTypeFactory), :jm_getGeographicMapCellTypeArray, []))
        JR.lset(f, :type, 0)
        if (JR.aget(JR.lget(f, :geographicMapCellTypeArray), JR.lget(f, :type)) == nil) do
            RaceTrackGeographicMapCellType.jnew(JR.get(CommonStrings.jm_getInstance(), :UNKNOWN), JR.lget(f, :type), 999, 0)
        else
            nil
        end
        JR.lset(f, :BLOCK_CELL_TYPE, BasicTopViewGeographicMapCellType.jm_createType(JR.get(JR.lget(f, :basicTopViewGeographicMapStrings), :DEFAULT), 1, 1))
        JR.lset(f, :OFF_MAP_CELL_TYPE, JR.lget(f, :BLOCK_CELL_TYPE))
        JR.lset(f, :FLOOR_CELL_TYPE, JR.lget(f, :BLOCK_CELL_TYPE))
        JR.lset(f, :DOOR_CELL_TYPE, JR.lget(f, :BLOCK_CELL_TYPE))
        JR.lset(f, :STAIRS_UP_CELL_TYPE, JR.lget(f, :BLOCK_CELL_TYPE))
        JR.lset(f, :STAIRS_DOWN_CELL_TYPE, JR.lget(f, :BLOCK_CELL_TYPE))
        JR.lset(f, :OTHER_CELL_TYPE, JR.lget(f, :BLOCK_CELL_TYPE))
        JR.lset(f, :keyArray, JR.call(HashtableUtil.jm_getInstance(), :jm_getKeysAsArray, [JR.lget(f, :tileTypeToTileIdsMap)]))
        JR.lset(f, :size, JR.alength(JR.lget(f, :keyArray)))
        JR.lset(f, :idsWithTypeList, nil)
        JR.lset(f, :key, nil)
        JR.lset(f, :basicPlatormGeographicMapCellType, nil)
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
            JR.lset(f, :key, JR.aget(JR.lget(f, :keyArray), JR.lget(f, :index)))
            JR.lset(f, :idsWithTypeList, JR.call(JR.lget(f, :tileTypeToTileIdsMap), :jm_get, [JR.lget(f, :key)]))
            if (JR.lget(f, :key) == JR.get(JR.lget(f, :basicTopViewGeographicMapStrings), :WALL)) do
                JR.lset(f, :basicPlatormGeographicMapCellType, BasicTopViewGeographicMapCellType.jnew(JR.get(JR.lget(f, :basicTopViewGeographicMapStrings), :WALL), JR.lget(f, :idsWithTypeList), 1000))
                JR.lset(f, :BLOCK_CELL_TYPE, JR.lget(f, :basicPlatormGeographicMapCellType))
            else
                if (JR.lget(f, :key) == JR.get(JR.lget(f, :basicTopViewGeographicMapStrings), :OFF_MAP)) do
                JR.lset(f, :basicPlatormGeographicMapCellType, BasicTopViewGeographicMapCellType.jnew(JR.get(JR.lget(f, :basicTopViewGeographicMapStrings), :OFF_MAP), JR.lget(f, :idsWithTypeList), 1001))
                JR.lset(f, :OFF_MAP_CELL_TYPE, JR.lget(f, :basicPlatormGeographicMapCellType))
            else
                if (JR.lget(f, :key) == JR.get(JR.lget(f, :basicTopViewGeographicMapStrings), :FLOOR)) do
                JR.lset(f, :basicPlatormGeographicMapCellType, BasicTopViewGeographicMapCellType.jnew(JR.get(JR.lget(f, :basicTopViewGeographicMapStrings), :FLOOR), JR.lget(f, :idsWithTypeList), 1))
                JR.lset(f, :FLOOR_CELL_TYPE, JR.lget(f, :basicPlatormGeographicMapCellType))
            else
                if (JR.lget(f, :key) == JR.get(JR.lget(f, :basicTopViewGeographicMapStrings), :DOOR)) do
                JR.lset(f, :basicPlatormGeographicMapCellType, BasicTopViewGeographicMapCellType.jnew(JR.get(JR.lget(f, :basicTopViewGeographicMapStrings), :DOOR), JR.lget(f, :idsWithTypeList), 1))
                JR.lset(f, :DOOR_CELL_TYPE, JR.lget(f, :basicPlatormGeographicMapCellType))
            else
                if (JR.lget(f, :key) == JR.get(JR.lget(f, :basicTopViewGeographicMapStrings), :STAIRS_UP)) do
                JR.lset(f, :basicPlatormGeographicMapCellType, BasicTopViewGeographicMapCellType.jnew(JR.get(JR.lget(f, :basicTopViewGeographicMapStrings), :STAIRS_UP), JR.lget(f, :idsWithTypeList), 1))
                JR.lset(f, :STAIRS_UP_CELL_TYPE, JR.lget(f, :basicPlatormGeographicMapCellType))
            else
                if (JR.lget(f, :key) == JR.get(JR.lget(f, :basicTopViewGeographicMapStrings), :STAIRS_DOWN)) do
                JR.lset(f, :basicPlatormGeographicMapCellType, BasicTopViewGeographicMapCellType.jnew(JR.get(JR.lget(f, :basicTopViewGeographicMapStrings), :STAIRS_DOWN), JR.lget(f, :idsWithTypeList), 1))
                JR.lset(f, :STAIRS_DOWN_CELL_TYPE, JR.lget(f, :basicPlatormGeographicMapCellType))
            else
                if (JR.lget(f, :key) == JR.get(JR.lget(f, :basicTopViewGeographicMapStrings), :OTHER)) do
                JR.lset(f, :basicPlatormGeographicMapCellType, BasicTopViewGeographicMapCellType.jnew(JR.get(JR.lget(f, :basicTopViewGeographicMapStrings), :OTHER), JR.lget(f, :idsWithTypeList), 1))
                JR.lset(f, :OTHER_CELL_TYPE, JR.lget(f, :basicPlatormGeographicMapCellType))
            end
            end
            end
            end
            end
            end
            end
        end)
        JR.put(this, :BLOCK_CELL_TYPE, JR.lget(f, :BLOCK_CELL_TYPE))
        JR.put(this, :OFF_MAP_CELL_TYPE, JR.lget(f, :OFF_MAP_CELL_TYPE))
        JR.put(this, :FLOOR_CELL_TYPE, JR.lget(f, :FLOOR_CELL_TYPE))
        JR.put(this, :DOOR_CELL_TYPE, JR.lget(f, :DOOR_CELL_TYPE))
        JR.put(this, :STAIRS_UP_CELL_TYPE, JR.lget(f, :STAIRS_UP_CELL_TYPE))
        JR.put(this, :STAIRS_DOWN_CELL_TYPE, JR.lget(f, :STAIRS_DOWN_CELL_TYPE))
        JR.put(this, :OTHER_CELL_TYPE, JR.lget(f, :OTHER_CELL_TYPE))
        JR.lset(f, :type, JR.int32(JR.get(this, :maxTileId) - 1))
        if (JR.aget(JR.lget(f, :geographicMapCellTypeArray), JR.lget(f, :type)) == nil) do
            RaceTrackGeographicMapCellType.jnew(JR.get(JR.lget(f, :commonStrings), :START), JR.lget(f, :type), 1, 0)
        else
            nil
        end
        JR.lset(f, :type, JR.int32(JR.get(this, :maxTileId) - 2))
        if (JR.aget(JR.lget(f, :geographicMapCellTypeArray), JR.lget(f, :type)) == nil) do
            RaceTrackGeographicMapCellType.jnew(JR.get(JR.lget(f, :commonStrings), :START), JR.lget(f, :type), 1, 0)
        else
            nil
        end
    end)
  end


  def jm_getStartType(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.int32(JR.get(this, :maxTileId) - 1)})
    end)
  end


  def jm_getEndType(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.int32(JR.get(this, :maxTileId) - 2)})
    end)
  end


  def jm_getEmptyType(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.aget(JR.call(JR.get(this, :FLOOR_CELL_TYPE), :jm_getTypes, []), 0)})
    end)
  end


  def jm_isPath(this, p_cellType) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :cellType, p_cellType)
        if JR.call(JR.get(this, :FLOOR_CELL_TYPE), :jm_isType, [JR.lget(f, :cellType)]) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["key: WALL/BLOCK_CELL_TYPE: "]), :jm_append, [JR.call(JR.get(this, :BLOCK_CELL_TYPE), :jm_toString, [])]), :jm_append, ["key: FLOOR_CELL_TYPE: "]), :jm_append, [JR.call(JR.get(this, :FLOOR_CELL_TYPE), :jm_toString, [])]), :jm_append, ["key: OTHER_CELL_TYPE: "]), :jm_append, [JR.call(JR.get(this, :OTHER_CELL_TYPE), :jm_toString, [])]), :jm_append, ["key: OFF_MAP_CELL_TYPE: "]), :jm_append, [JR.call(JR.get(this, :OFF_MAP_CELL_TYPE), :jm_toString, [])]), :jm_append, ["key: DOOR_CELL_TYPE: "]), :jm_append, [JR.call(JR.get(this, :DOOR_CELL_TYPE), :jm_toString, [])]), :jm_append, ["key: STAIRS_DOWN_CELL_TYPE: "]), :jm_append, [JR.call(JR.get(this, :STAIRS_DOWN_CELL_TYPE), :jm_toString, [])]), :jm_append, ["key: STAIRS_UP_CELL_TYPE: "]), :jm_append, [JR.call(JR.get(this, :STAIRS_UP_CELL_TYPE), :jm_toString, [])]), :jm_toString, [])})
    end)
  end
end


