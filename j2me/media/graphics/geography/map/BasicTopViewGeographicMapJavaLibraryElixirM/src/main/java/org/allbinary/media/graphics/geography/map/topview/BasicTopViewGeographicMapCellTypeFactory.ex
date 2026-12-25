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

  def jrc(), do: 1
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
      GeographicMapCellTypeFactory.jinit(this)
      jinitfields(this)
        l_commonStrings = CommonStrings.jm_getInstance()
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(l_commonStrings, :START), this, JR.get(l_commonStrings, :CONSTRUCTOR)])
        JR.put(this, :maxTileId, p_maxTileId)
        l_basicTopViewGeographicMapStrings = BasicTopViewGeographicMapStrings.jm_getInstance()
        l_geographicMapCellTypeFactory = GeographicMapCellTypeFactory.jm_getInstance()
        l_geographicMapCellTypeArray = JR.call(l_geographicMapCellTypeFactory, :jm_getGeographicMapCellTypeArray, [])
        JR.lset(f, :type, 0)
        if (JR.aget(l_geographicMapCellTypeArray, JR.lget(f, :type)) == nil) do
            RaceTrackGeographicMapCellType.jnew(JR.get(CommonStrings.jm_getInstance(), :UNKNOWN), JR.lget(f, :type), 999, 0)
        else
            nil
        end
        JR.lset(f, :BLOCK_CELL_TYPE, BasicTopViewGeographicMapCellType.jm_createType(JR.get(l_basicTopViewGeographicMapStrings, :DEFAULT), 1, 1))
        JR.lset(f, :OFF_MAP_CELL_TYPE, JR.lget(f, :BLOCK_CELL_TYPE))
        JR.lset(f, :FLOOR_CELL_TYPE, JR.lget(f, :BLOCK_CELL_TYPE))
        JR.lset(f, :DOOR_CELL_TYPE, JR.lget(f, :BLOCK_CELL_TYPE))
        JR.lset(f, :STAIRS_UP_CELL_TYPE, JR.lget(f, :BLOCK_CELL_TYPE))
        JR.lset(f, :STAIRS_DOWN_CELL_TYPE, JR.lget(f, :BLOCK_CELL_TYPE))
        JR.lset(f, :OTHER_CELL_TYPE, JR.lget(f, :BLOCK_CELL_TYPE))
        l_keyArray = JR.call(HashtableUtil.jm_getInstance(), :jm_getKeysAsArray, [p_tileTypeToTileIdsMap])
        l_size = JR.alength(l_keyArray)
        JR.lset(f, :idsWithTypeList, nil)
        JR.lset(f, :key, nil)
        JR.lset(f, :basicPlatormGeographicMapCellType, nil)
        (jloop_n69459 = fn jloop_n69459, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :key, JR.aget(l_keyArray, l_index))
            JR.lset(f, :idsWithTypeList, JR.call(p_tileTypeToTileIdsMap, :jm_get, [JR.lget(f, :key)]))
            if (JR.lget(f, :key) == JR.get(l_basicTopViewGeographicMapStrings, :WALL)) do
                JR.lset(f, :basicPlatormGeographicMapCellType, BasicTopViewGeographicMapCellType.jnew(JR.get(l_basicTopViewGeographicMapStrings, :WALL), JR.lget(f, :idsWithTypeList), 1000))
                JR.lset(f, :BLOCK_CELL_TYPE, JR.lget(f, :basicPlatormGeographicMapCellType))
            else
                if (JR.lget(f, :key) == JR.get(l_basicTopViewGeographicMapStrings, :OFF_MAP)) do
                JR.lset(f, :basicPlatormGeographicMapCellType, BasicTopViewGeographicMapCellType.jnew(JR.get(l_basicTopViewGeographicMapStrings, :OFF_MAP), JR.lget(f, :idsWithTypeList), 1001))
                JR.lset(f, :OFF_MAP_CELL_TYPE, JR.lget(f, :basicPlatormGeographicMapCellType))
            else
                if (JR.lget(f, :key) == JR.get(l_basicTopViewGeographicMapStrings, :FLOOR)) do
                JR.lset(f, :basicPlatormGeographicMapCellType, BasicTopViewGeographicMapCellType.jnew(JR.get(l_basicTopViewGeographicMapStrings, :FLOOR), JR.lget(f, :idsWithTypeList), 1))
                JR.lset(f, :FLOOR_CELL_TYPE, JR.lget(f, :basicPlatormGeographicMapCellType))
            else
                if (JR.lget(f, :key) == JR.get(l_basicTopViewGeographicMapStrings, :DOOR)) do
                JR.lset(f, :basicPlatormGeographicMapCellType, BasicTopViewGeographicMapCellType.jnew(JR.get(l_basicTopViewGeographicMapStrings, :DOOR), JR.lget(f, :idsWithTypeList), 1))
                JR.lset(f, :DOOR_CELL_TYPE, JR.lget(f, :basicPlatormGeographicMapCellType))
            else
                if (JR.lget(f, :key) == JR.get(l_basicTopViewGeographicMapStrings, :STAIRS_UP)) do
                JR.lset(f, :basicPlatormGeographicMapCellType, BasicTopViewGeographicMapCellType.jnew(JR.get(l_basicTopViewGeographicMapStrings, :STAIRS_UP), JR.lget(f, :idsWithTypeList), 1))
                JR.lset(f, :STAIRS_UP_CELL_TYPE, JR.lget(f, :basicPlatormGeographicMapCellType))
            else
                if (JR.lget(f, :key) == JR.get(l_basicTopViewGeographicMapStrings, :STAIRS_DOWN)) do
                JR.lset(f, :basicPlatormGeographicMapCellType, BasicTopViewGeographicMapCellType.jnew(JR.get(l_basicTopViewGeographicMapStrings, :STAIRS_DOWN), JR.lget(f, :idsWithTypeList), 1))
                JR.lset(f, :STAIRS_DOWN_CELL_TYPE, JR.lget(f, :basicPlatormGeographicMapCellType))
            else
                if (JR.lget(f, :key) == JR.get(l_basicTopViewGeographicMapStrings, :OTHER)) do
                JR.lset(f, :basicPlatormGeographicMapCellType, BasicTopViewGeographicMapCellType.jnew(JR.get(l_basicTopViewGeographicMapStrings, :OTHER), JR.lget(f, :idsWithTypeList), 1))
                JR.lset(f, :OTHER_CELL_TYPE, JR.lget(f, :basicPlatormGeographicMapCellType))
            end
            end
            end
            end
            end
            end
            end
            jloop_n69459.(jloop_n69459, JR.int32(l_index + 1))
          end
        end
        jloop_n69459.(jloop_n69459, 0))
        JR.rput(this, :BLOCK_CELL_TYPE, JR.lget(f, :BLOCK_CELL_TYPE))
        JR.rput(this, :OFF_MAP_CELL_TYPE, JR.lget(f, :OFF_MAP_CELL_TYPE))
        JR.rput(this, :FLOOR_CELL_TYPE, JR.lget(f, :FLOOR_CELL_TYPE))
        JR.rput(this, :DOOR_CELL_TYPE, JR.lget(f, :DOOR_CELL_TYPE))
        JR.rput(this, :STAIRS_UP_CELL_TYPE, JR.lget(f, :STAIRS_UP_CELL_TYPE))
        JR.rput(this, :STAIRS_DOWN_CELL_TYPE, JR.lget(f, :STAIRS_DOWN_CELL_TYPE))
        JR.rput(this, :OTHER_CELL_TYPE, JR.lget(f, :OTHER_CELL_TYPE))
        JR.lset(f, :type, JR.int32(JR.get(this, :maxTileId) - 1))
        if (JR.aget(l_geographicMapCellTypeArray, JR.lget(f, :type)) == nil) do
            RaceTrackGeographicMapCellType.jnew(JR.get(l_commonStrings, :START), JR.lget(f, :type), 1, 0)
        else
            nil
        end
        JR.lset(f, :type, JR.int32(JR.get(this, :maxTileId) - 2))
        if (JR.aget(l_geographicMapCellTypeArray, JR.lget(f, :type)) == nil) do
            RaceTrackGeographicMapCellType.jnew(JR.get(l_commonStrings, :START), JR.lget(f, :type), 1, 0)
        else
            nil
        end
    end)
  end


  def jm_getStartType(this) do
    _ = this
    JR.int32(JR.get(this, :maxTileId) - 1)
  end


  def jm_getEndType(this) do
    _ = this
    JR.int32(JR.get(this, :maxTileId) - 2)
  end


  def jm_getEmptyType(this) do
    _ = this
    JR.aget(JR.call(JR.get(this, :FLOOR_CELL_TYPE), :jm_getTypes, []), 0)
  end


  def jm_isPath(this, p_cellType) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :FLOOR_CELL_TYPE), :jm_isType, [p_cellType]) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["key: WALL/BLOCK_CELL_TYPE: "]), :jm_append, [JR.call(JR.get(this, :BLOCK_CELL_TYPE), :jm_toString, [])]), :jm_append, ["key: FLOOR_CELL_TYPE: "]), :jm_append, [JR.call(JR.get(this, :FLOOR_CELL_TYPE), :jm_toString, [])]), :jm_append, ["key: OTHER_CELL_TYPE: "]), :jm_append, [JR.call(JR.get(this, :OTHER_CELL_TYPE), :jm_toString, [])]), :jm_append, ["key: OFF_MAP_CELL_TYPE: "]), :jm_append, [JR.call(JR.get(this, :OFF_MAP_CELL_TYPE), :jm_toString, [])]), :jm_append, ["key: DOOR_CELL_TYPE: "]), :jm_append, [JR.call(JR.get(this, :DOOR_CELL_TYPE), :jm_toString, [])]), :jm_append, ["key: STAIRS_DOWN_CELL_TYPE: "]), :jm_append, [JR.call(JR.get(this, :STAIRS_DOWN_CELL_TYPE), :jm_toString, [])]), :jm_append, ["key: STAIRS_UP_CELL_TYPE: "]), :jm_append, [JR.call(JR.get(this, :STAIRS_UP_CELL_TYPE), :jm_toString, [])]), :jm_toString, [])})
    end)
  end
end


