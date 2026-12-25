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
# package org.allbinary.media.graphics.geography.map

defmodule SimpleGeographicMap do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getCellTypeAt), do: GeographicMapCellPosition
  def jparam_type(:jm_setForegroundBasicColor), do: BasicColor
  def jparam_type(:jm_setBackgroundBasicColor), do: BasicColor
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :commonStrings, nil)
    JR.put(this, :id, nil)
    JR.put(this, :name, nil)
    JR.put(this, :cellTypeIdToGeographicMapCellType, nil)
    JR.put(this, :tiledLayer, nil)
    JR.put(this, :foregroundBasicColor, nil)
    JR.put(this, :backgroundBasicColor, nil)
    JR.put(this, :geographicMapCellTypeFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        
        
        
        
        JR.rput(this, :foregroundBasicColor, JR.get(BasicColorFactory.jm_getInstance(), :NULL_COLOR))
        JR.rput(this, :backgroundBasicColor, JR.get(BasicColorFactory.jm_getInstance(), :NULL_COLOR))
        JR.rput(this, :geographicMapCellTypeFactory, GeographicMapCellTypeFactory.jm_getInstance())
    nil
  end


  def jnew(p_id, p_name, p_cellTypeIdToGeographicMapCellType, p_tiledLayer, p_foregroundBasicColor, p_backgroundBasicColor) when (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_id, p_name, p_cellTypeIdToGeographicMapCellType, p_tiledLayer, p_foregroundBasicColor, p_backgroundBasicColor)
    this
  end

  def jinit(this, p_id, p_name, p_cellTypeIdToGeographicMapCellType, p_tiledLayer, p_foregroundBasicColor, p_backgroundBasicColor) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :id, p_id)
        JR.rput(this, :name, p_name)
        JR.rput(this, :cellTypeIdToGeographicMapCellType, p_cellTypeIdToGeographicMapCellType)
        JR.rput(this, :tiledLayer, p_tiledLayer)
        __MODULE__.jm_setBackgroundBasicColor(this, p_backgroundBasicColor)
        __MODULE__.jm_setForegroundBasicColor(this, p_foregroundBasicColor)
    end)
  end


  def jm_getId(this) do
    _ = this
    JR.get(this, :id)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getAllBinaryTiledLayer(this) do
    _ = this
    JR.get(this, :tiledLayer)
  end


  def jm_getCellTypeAt(this, p_cellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_i_column = JR.call(p_cellPosition, :jm_getColumn, [])
        l_i_row = JR.call(p_cellPosition, :jm_getRow, [])
        JR.lset(f, :cellTypeId, JR.call(JR.get(this, :tiledLayer), :jm_getCell, [l_i_column, l_i_row]))
        if (JR.lget(f, :cellTypeId) < 0) do
            JR.lset(f, :cellTypeId, JR.call(JR.get(this, :tiledLayer), :jm_getAnimatedTile, [JR.lget(f, :cellTypeId)]))
        end
        throw({:jreturn, JR.call(JR.get(this, :geographicMapCellTypeFactory), :jm_get, [JR.aget(JR.get(this, :cellTypeIdToGeographicMapCellType), JR.lget(f, :cellTypeId))])})
    end)
  end


  def jm_getCellTypeFromMapCellTypeInt(this, p_cellTypeId) when is_integer(p_cellTypeId) do
    _ = this
    JR.aget(JR.get(this, :cellTypeIdToGeographicMapCellType), p_cellTypeId)
  end


  def jm_getForegroundBasicColor(this) do
    _ = this
    JR.get(this, :foregroundBasicColor)
  end


  def jm_setForegroundBasicColor(this, p_foregroundBasicColor) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :foregroundBasicColor, p_foregroundBasicColor)
    end)
  end


  def jm_getBackgroundBasicColor(this) do
    _ = this
    JR.get(this, :backgroundBasicColor)
  end


  def jm_setBackgroundBasicColor(this, p_backgroundBasicColor) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :backgroundBasicColor, p_backgroundBasicColor)
    end)
  end
end


