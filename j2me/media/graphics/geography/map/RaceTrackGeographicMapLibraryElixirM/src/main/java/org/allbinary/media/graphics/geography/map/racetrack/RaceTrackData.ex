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
# package org.allbinary.media.graphics.geography.map.racetrack

defmodule RaceTrackData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setTileSetImage), do: MidpImage
  def jparam_type(:jm_setMiniTileSetImage), do: MidpImage
  def jparam_type(:jm_setId), do: J.Integer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :tileSetImage, nil)
    JR.put(this, :miniTileSetImage, nil)
    JR.put(this, :cellWidth, 0)
    JR.put(this, :cellHeight, 0)
    JR.put(this, :miniCellWidth, 0)
    JR.put(this, :miniCellHeight, 0)
    JR.put(this, :mapArray, nil)
    JR.put(this, :cellTypeIdToGeographicMapCellTypeArray, nil)
    JR.put(this, :NO_OVER_PASSES_ARRAY, nil)
    JR.put(this, :overPassGeographicMapCellPositionArray, nil)
    JR.put(this, :id, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :tileSetImage, NullImage.jstatic_NULL_IMAGE())
        JR.rput(this, :miniTileSetImage, NullImage.jstatic_NULL_IMAGE())
        JR.put(this, :cellWidth, 0)
        JR.put(this, :cellHeight, 0)
        JR.put(this, :miniCellWidth, 0)
        JR.put(this, :miniCellHeight, 0)
        JR.rput(this, :mapArray, JR.get(NullUtil.jm_getInstance(), :NULL_INT_ARRAY_ARRAY))
        JR.rput(this, :cellTypeIdToGeographicMapCellTypeArray, JR.get(NullUtil.jm_getInstance(), :NULL_INT_ARRAY))
        JR.rput(this, :NO_OVER_PASSES_ARRAY, JR.anew(0, nil))
        JR.rput(this, :overPassGeographicMapCellPositionArray, JR.get(this, :NO_OVER_PASSES_ARRAY))
        
    nil
  end


  def jnew(p_id, p_cellWidth, p_cellHeight, p_miniCellWidth, p_miniCellHeight, p_cellTypeIdToGeographicMapCellTypeArray, p_mapArray) when is_integer(p_cellWidth) and is_integer(p_cellHeight) and is_integer(p_miniCellWidth) and is_integer(p_miniCellHeight) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_id, p_cellWidth, p_cellHeight, p_miniCellWidth, p_miniCellHeight, p_cellTypeIdToGeographicMapCellTypeArray, p_mapArray)
    this
  end

  def jinit(this, p_id, p_cellWidth, p_cellHeight, p_miniCellWidth, p_miniCellHeight, p_cellTypeIdToGeographicMapCellTypeArray, p_mapArray) when is_integer(p_cellWidth) and is_integer(p_cellHeight) and is_integer(p_miniCellWidth) and is_integer(p_miniCellHeight) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :id, p_id)
        JR.put(this, :cellWidth, p_cellWidth)
        JR.put(this, :cellHeight, p_cellHeight)
        JR.put(this, :miniCellWidth, p_miniCellWidth)
        JR.put(this, :miniCellHeight, p_miniCellHeight)
        JR.rput(this, :mapArray, p_mapArray)
        JR.rput(this, :cellTypeIdToGeographicMapCellTypeArray, p_cellTypeIdToGeographicMapCellTypeArray)
    end)
  end


  def jm_setMapArray(this, p_mapArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :mapArray, p_mapArray)
    end)
  end


  def jm_getMapArray(this) do
    _ = this
    JR.get(this, :mapArray)
  end


  def jm_setCellTypeIdToGeographicMapCellTypeArray(this, p_cellTypeIdToGeographicMapCellTypeArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :cellTypeIdToGeographicMapCellTypeArray, p_cellTypeIdToGeographicMapCellTypeArray)
    end)
  end


  def jm_getCellTypeIdToGeographicMapCellTypeArray(this) do
    _ = this
    JR.get(this, :cellTypeIdToGeographicMapCellTypeArray)
  end


  def jm_setCellWidth(this, p_cellWidth) when is_integer(p_cellWidth) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :cellWidth, p_cellWidth)
    end)
  end


  def jm_getCellWidth(this) do
    _ = this
    JR.get(this, :cellWidth)
  end


  def jm_setCellHeight(this, p_cellHeight) when is_integer(p_cellHeight) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :cellHeight, p_cellHeight)
    end)
  end


  def jm_getCellHeight(this) do
    _ = this
    JR.get(this, :cellHeight)
  end


  def jm_getOverPassGeographicMapCellPositionArray(this) do
    _ = this
    JR.get(this, :overPassGeographicMapCellPositionArray)
  end


  def jm_setOverPassGeographicMapCellPositionArray(this, p_overPassGeographicMapCellPositionArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :overPassGeographicMapCellPositionArray, p_overPassGeographicMapCellPositionArray)
    end)
  end


  def jm_getTileSetImage(this) do
    _ = this
    JR.get(this, :tileSetImage)
  end


  def jm_setTileSetImage(this, p_tileSetImage) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :tileSetImage, p_tileSetImage)
    end)
  end


  def jm_getMiniTileSetImage(this) do
    _ = this
    JR.get(this, :miniTileSetImage)
  end


  def jm_setMiniTileSetImage(this, p_miniTileSetImage) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :miniTileSetImage, p_miniTileSetImage)
    end)
  end


  def jm_getMiniCellWidth(this) do
    _ = this
    JR.get(this, :miniCellWidth)
  end


  def jm_setMiniCellWidth(this, p_miniCellWidth) when is_integer(p_miniCellWidth) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :miniCellWidth, p_miniCellWidth)
    end)
  end


  def jm_getMiniCellHeight(this) do
    _ = this
    JR.get(this, :miniCellHeight)
  end


  def jm_setMiniCellHeight(this, p_miniCellHeight) when is_integer(p_miniCellHeight) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :miniCellHeight, p_miniCellHeight)
    end)
  end


  def jm_setId(this, p_id) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :id, p_id)
    end)
  end


  def jm_getId(this) do
    _ = this
    JR.get(this, :id)
  end
end


