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

  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setTileSetImage), do: Image
  def jparam_type(:jm_setMiniTileSetImage), do: Image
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
        JR.put(this, :tileSetImage, NullImage.jstatic_NULL_IMAGE())
        JR.put(this, :miniTileSetImage, NullImage.jstatic_NULL_IMAGE())
        JR.put(this, :cellWidth, 0)
        JR.put(this, :cellHeight, 0)
        JR.put(this, :miniCellWidth, 0)
        JR.put(this, :miniCellHeight, 0)
        JR.put(this, :mapArray, JR.get(NullUtil.jm_getInstance(), :NULL_INT_ARRAY_ARRAY))
        JR.put(this, :cellTypeIdToGeographicMapCellTypeArray, JR.get(NullUtil.jm_getInstance(), :NULL_INT_ARRAY))
        JR.put(this, :NO_OVER_PASSES_ARRAY, JR.anew(0, nil))
        JR.put(this, :overPassGeographicMapCellPositionArray, JR.get(this, :NO_OVER_PASSES_ARRAY))
        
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
      JR.lset(f, :id, p_id)
      JR.lset(f, :cellWidth, p_cellWidth)
      JR.lset(f, :cellHeight, p_cellHeight)
      JR.lset(f, :miniCellWidth, p_miniCellWidth)
      JR.lset(f, :miniCellHeight, p_miniCellHeight)
      JR.lset(f, :cellTypeIdToGeographicMapCellTypeArray, p_cellTypeIdToGeographicMapCellTypeArray)
      JR.lset(f, :mapArray, p_mapArray)
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :id, JR.lget(f, :id))
        JR.put(this, :cellWidth, JR.lget(f, :cellWidth))
        JR.put(this, :cellHeight, JR.lget(f, :cellHeight))
        JR.put(this, :miniCellWidth, JR.lget(f, :miniCellWidth))
        JR.put(this, :miniCellHeight, JR.lget(f, :miniCellHeight))
        JR.put(this, :mapArray, JR.lget(f, :mapArray))
        JR.put(this, :cellTypeIdToGeographicMapCellTypeArray, JR.lget(f, :cellTypeIdToGeographicMapCellTypeArray))
    end)
  end


  def jm_setMapArray(this, p_mapArray) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :mapArray, p_mapArray)
        JR.put(this, :mapArray, JR.lget(f, :mapArray))
    end)
  end


  def jm_getMapArray(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :mapArray)})
    end)
  end


  def jm_setCellTypeIdToGeographicMapCellTypeArray(this, p_cellTypeIdToGeographicMapCellTypeArray) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :cellTypeIdToGeographicMapCellTypeArray, p_cellTypeIdToGeographicMapCellTypeArray)
        JR.put(this, :cellTypeIdToGeographicMapCellTypeArray, JR.lget(f, :cellTypeIdToGeographicMapCellTypeArray))
    end)
  end


  def jm_getCellTypeIdToGeographicMapCellTypeArray(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :cellTypeIdToGeographicMapCellTypeArray)})
    end)
  end


  def jm_setCellWidth(this, p_cellWidth) when is_integer(p_cellWidth) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :cellWidth, p_cellWidth)
        JR.put(this, :cellWidth, JR.lget(f, :cellWidth))
    end)
  end


  def jm_getCellWidth(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :cellWidth)})
    end)
  end


  def jm_setCellHeight(this, p_cellHeight) when is_integer(p_cellHeight) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :cellHeight, p_cellHeight)
        JR.put(this, :cellHeight, JR.lget(f, :cellHeight))
    end)
  end


  def jm_getCellHeight(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :cellHeight)})
    end)
  end


  def jm_getOverPassGeographicMapCellPositionArray(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :overPassGeographicMapCellPositionArray)})
    end)
  end


  def jm_setOverPassGeographicMapCellPositionArray(this, p_overPassGeographicMapCellPositionArray) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :overPassGeographicMapCellPositionArray, p_overPassGeographicMapCellPositionArray)
        JR.put(this, :overPassGeographicMapCellPositionArray, JR.lget(f, :overPassGeographicMapCellPositionArray))
    end)
  end


  def jm_getTileSetImage(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :tileSetImage)})
    end)
  end


  def jm_setTileSetImage(this, p_tileSetImage) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :tileSetImage, p_tileSetImage)
        JR.put(this, :tileSetImage, JR.lget(f, :tileSetImage))
    end)
  end


  def jm_getMiniTileSetImage(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :miniTileSetImage)})
    end)
  end


  def jm_setMiniTileSetImage(this, p_miniTileSetImage) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :miniTileSetImage, p_miniTileSetImage)
        JR.put(this, :miniTileSetImage, JR.lget(f, :miniTileSetImage))
    end)
  end


  def jm_getMiniCellWidth(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :miniCellWidth)})
    end)
  end


  def jm_setMiniCellWidth(this, p_miniCellWidth) when is_integer(p_miniCellWidth) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :miniCellWidth, p_miniCellWidth)
        JR.put(this, :miniCellWidth, JR.lget(f, :miniCellWidth))
    end)
  end


  def jm_getMiniCellHeight(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :miniCellHeight)})
    end)
  end


  def jm_setMiniCellHeight(this, p_miniCellHeight) when is_integer(p_miniCellHeight) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :miniCellHeight, p_miniCellHeight)
        JR.put(this, :miniCellHeight, JR.lget(f, :miniCellHeight))
    end)
  end


  def jm_setId(this, p_id) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :id, p_id)
        JR.put(this, :id, JR.lget(f, :id))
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
end


