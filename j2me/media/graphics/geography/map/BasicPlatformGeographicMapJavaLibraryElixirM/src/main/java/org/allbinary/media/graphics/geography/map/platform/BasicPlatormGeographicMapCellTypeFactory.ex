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

  def jrc(), do: 1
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
        JR.rput(this, :enumerationUtil, EnumerationUtil.jm_getInstance())
        
        
        
        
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
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(l_commonStrings, :START), this, JR.get(l_commonStrings, :INIT)])
        JR.put(this, :maxTileId, p_maxTileId)
        GeographicMapCellType.jnew(0, 0)
        JR.lset(f, :BLOCK_CELL_TYPE, BasicPlatormGeographicMapCellType.jm_createType(1))
        JR.lset(f, :JUMP_THRU_CELL_TYPE, JR.lget(f, :BLOCK_CELL_TYPE))
        JR.lset(f, :LADDER_CELL_TYPE, JR.lget(f, :BLOCK_CELL_TYPE))
        l_PLATFORM = "Platform"
        l_JUMP_TRHU = "JumpThru"
        l_LADDER = "Ladder"
        l_enumeration = JR.call(p_tileTypeToTileIdsMap, :jm_keys, [])
        JR.lset(f, :idsWithTypeList, nil)
        JR.lset(f, :key, nil)
        JR.lset(f, :basicPlatormGeographicMapCellType, nil)
        JR.jwhile(fn -> JR.call(JR.get(this, :enumerationUtil), :jm_hasMoreElements, [l_enumeration]) end, fn ->
            JR.lset(f, :key, JR.call(JR.get(this, :enumerationUtil), :jm_nextElement, [l_enumeration]))
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.lget(f, :key), this, JR.get(l_commonStrings, :INIT)])
            JR.lset(f, :idsWithTypeList, JR.call(p_tileTypeToTileIdsMap, :jm_get, [JR.lget(f, :key)]))
            JR.lset(f, :basicPlatormGeographicMapCellType, BasicPlatormGeographicMapCellType.jnew(JR.lget(f, :idsWithTypeList)))
            if (JR.lget(f, :key) == l_PLATFORM) do
                JR.lset(f, :BLOCK_CELL_TYPE, JR.lget(f, :basicPlatormGeographicMapCellType))
            end
            if (JR.lget(f, :key) == l_JUMP_TRHU) do
                JR.lset(f, :JUMP_THRU_CELL_TYPE, JR.lget(f, :basicPlatormGeographicMapCellType))
            end
            if (JR.lget(f, :key) == l_LADDER) do
                JR.lset(f, :LADDER_CELL_TYPE, JR.lget(f, :basicPlatormGeographicMapCellType))
            end
        end)
        JR.rput(this, :BLOCK_CELL_TYPE, JR.lget(f, :BLOCK_CELL_TYPE))
        JR.rput(this, :JUMP_THRU_CELL_TYPE, JR.lget(f, :JUMP_THRU_CELL_TYPE))
        JR.rput(this, :LADDER_CELL_TYPE, JR.lget(f, :LADDER_CELL_TYPE))
        GeographicMapCellType.jnew(JR.int32(JR.get(this, :maxTileId) - 1), 0)
        GeographicMapCellType.jnew(JR.int32(JR.get(this, :maxTileId) - 2), 0)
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
    0
  end


  def jm_isPath(this, p_cellType) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(p_cellType, :jm_getType, []) == 0) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end


