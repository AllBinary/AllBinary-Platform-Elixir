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
# package org.allbinary.media.graphics.geography.map.platform

defmodule BasicPlatormGeographicMapCellTypeFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: GeographicMapCellTypeFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isPath), do: GeographicMapCellType
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :enumerationUtil, nil)
    JR.put(this, :BLOCK_CELL_TYPE, nil)
    JR.put(this, :JUMP_THRU_CELL_TYPE, nil)
    JR.put(this, :LADDER_CELL_TYPE, nil)
    JR.put(this, :maxTileId, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :enumerationUtil, EnumerationUtil.jm_getInstance())
        
        
        
        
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
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.lget(f, :commonStrings), :START), this, JR.get(JR.lget(f, :commonStrings), :INIT)])
        JR.put(this, :maxTileId, JR.lget(f, :maxTileId))
        GeographicMapCellType.jnew(0, 0)
        JR.lset(f, :BLOCK_CELL_TYPE, BasicPlatormGeographicMapCellType.jm_createType(1))
        JR.lset(f, :JUMP_THRU_CELL_TYPE, JR.lget(f, :BLOCK_CELL_TYPE))
        JR.lset(f, :LADDER_CELL_TYPE, JR.lget(f, :BLOCK_CELL_TYPE))
        JR.lset(f, :PLATFORM, "Platform")
        JR.lset(f, :JUMP_TRHU, "JumpThru")
        JR.lset(f, :LADDER, "Ladder")
        JR.lset(f, :enumeration, JR.call(JR.lget(f, :tileTypeToTileIdsMap), :jm_keys, []))
        JR.lset(f, :idsWithTypeList, nil)
        JR.lset(f, :key, nil)
        JR.lset(f, :basicPlatormGeographicMapCellType, nil)
        JR.jwhile(fn -> JR.call(JR.get(this, :enumerationUtil), :jm_hasMoreElements, [JR.lget(f, :enumeration)]) end, fn ->
            JR.lset(f, :key, JR.call(JR.get(this, :enumerationUtil), :jm_nextElement, [JR.lget(f, :enumeration)]))
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.lget(f, :key), this, JR.get(JR.lget(f, :commonStrings), :INIT)])
            JR.lset(f, :idsWithTypeList, JR.call(JR.lget(f, :tileTypeToTileIdsMap), :jm_get, [JR.lget(f, :key)]))
            JR.lset(f, :basicPlatormGeographicMapCellType, BasicPlatormGeographicMapCellType.jnew(JR.lget(f, :idsWithTypeList)))
            if (JR.lget(f, :key) == JR.lget(f, :PLATFORM)) do
                JR.lset(f, :BLOCK_CELL_TYPE, JR.lget(f, :basicPlatormGeographicMapCellType))
            end
            if (JR.lget(f, :key) == JR.lget(f, :JUMP_TRHU)) do
                JR.lset(f, :JUMP_THRU_CELL_TYPE, JR.lget(f, :basicPlatormGeographicMapCellType))
            end
            if (JR.lget(f, :key) == JR.lget(f, :LADDER)) do
                JR.lset(f, :LADDER_CELL_TYPE, JR.lget(f, :basicPlatormGeographicMapCellType))
            end
        end)
        JR.put(this, :BLOCK_CELL_TYPE, JR.lget(f, :BLOCK_CELL_TYPE))
        JR.put(this, :JUMP_THRU_CELL_TYPE, JR.lget(f, :JUMP_THRU_CELL_TYPE))
        JR.put(this, :LADDER_CELL_TYPE, JR.lget(f, :LADDER_CELL_TYPE))
        GeographicMapCellType.jnew(JR.int32(JR.get(this, :maxTileId) - 1), 0)
        GeographicMapCellType.jnew(JR.int32(JR.get(this, :maxTileId) - 2), 0)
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
        throw({:jreturn, 0})
    end)
  end


  def jm_isPath(this, p_cellType) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :cellType, p_cellType)
        if (JR.call(JR.lget(f, :cellType), :jm_getType, []) == 0) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end


