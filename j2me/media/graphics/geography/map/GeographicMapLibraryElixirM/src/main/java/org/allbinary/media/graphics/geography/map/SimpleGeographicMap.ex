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
        JR.put(this, :commonStrings, CommonStrings.jm_getInstance())
        
        
        
        
        JR.put(this, :foregroundBasicColor, JR.get(BasicColorFactory.jm_getInstance(), :NULL_COLOR))
        JR.put(this, :backgroundBasicColor, JR.get(BasicColorFactory.jm_getInstance(), :NULL_COLOR))
        JR.put(this, :geographicMapCellTypeFactory, GeographicMapCellTypeFactory.jm_getInstance())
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
      JR.lset(f, :id, p_id)
      JR.lset(f, :name, p_name)
      JR.lset(f, :cellTypeIdToGeographicMapCellType, p_cellTypeIdToGeographicMapCellType)
      JR.lset(f, :tiledLayer, p_tiledLayer)
      JR.lset(f, :foregroundBasicColor, p_foregroundBasicColor)
      JR.lset(f, :backgroundBasicColor, p_backgroundBasicColor)
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :id, JR.lget(f, :id))
        JR.put(this, :name, JR.lget(f, :name))
        JR.put(this, :cellTypeIdToGeographicMapCellType, JR.lget(f, :cellTypeIdToGeographicMapCellType))
        JR.put(this, :tiledLayer, JR.lget(f, :tiledLayer))
        JR.call(this, :jm_setBackgroundBasicColor, [JR.lget(f, :backgroundBasicColor)])
        JR.call(this, :jm_setForegroundBasicColor, [JR.lget(f, :foregroundBasicColor)])
    end)
  end


  def jm_getId(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :id)})
    end)
  end


  def jm_getName(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :name)})
    end)
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        nil
    end)
  end


  def jm_getAllBinaryTiledLayer(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :tiledLayer)})
    end)
  end


  def jm_getCellTypeAt(this, p_cellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :cellPosition, p_cellPosition)
        JR.lset(f, :i_column, JR.call(JR.lget(f, :cellPosition), :jm_getColumn, []))
        JR.lset(f, :i_row, JR.call(JR.lget(f, :cellPosition), :jm_getRow, []))
        JR.lset(f, :cellTypeId, JR.call(JR.get(this, :tiledLayer), :jm_getCell, [JR.lget(f, :i_column), JR.lget(f, :i_row)]))
        if (JR.lget(f, :cellTypeId) < 0) do
            JR.lset(f, :cellTypeId, JR.call(JR.get(this, :tiledLayer), :jm_getAnimatedTile, [JR.lget(f, :cellTypeId)]))
        end
        throw({:jreturn, JR.call(JR.get(this, :geographicMapCellTypeFactory), :jm_get, [JR.aget(JR.get(this, :cellTypeIdToGeographicMapCellType), JR.lget(f, :cellTypeId))])})
    end)
  end


  def jm_getCellTypeFromMapCellTypeInt(this, p_cellTypeId) when is_integer(p_cellTypeId) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :cellTypeId, p_cellTypeId)
        throw({:jreturn, JR.aget(JR.get(this, :cellTypeIdToGeographicMapCellType), JR.lget(f, :cellTypeId))})
    end)
  end


  def jm_getForegroundBasicColor(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :foregroundBasicColor)})
    end)
  end


  def jm_setForegroundBasicColor(this, p_foregroundBasicColor) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :foregroundBasicColor, p_foregroundBasicColor)
        JR.put(this, :foregroundBasicColor, JR.lget(f, :foregroundBasicColor))
    end)
  end


  def jm_getBackgroundBasicColor(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :backgroundBasicColor)})
    end)
  end


  def jm_setBackgroundBasicColor(this, p_backgroundBasicColor) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :backgroundBasicColor, p_backgroundBasicColor)
        JR.put(this, :backgroundBasicColor, JR.lget(f, :backgroundBasicColor))
    end)
  end
end


