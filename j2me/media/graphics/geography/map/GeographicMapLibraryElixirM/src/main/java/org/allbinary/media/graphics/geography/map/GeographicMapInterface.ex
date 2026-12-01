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

defmodule GeographicMapInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getCellTypeAt), do: GeographicMapCellPosition
  def jparam_type(_), do: nil



  def jm_getId(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getId")})
    end)
  end


  def jm_getName(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getName")})
    end)
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "reset")})
    end)
  end


  def jm_getAllBinaryTiledLayer(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getAllBinaryTiledLayer")})
    end)
  end


  def jm_getCellPositionsAt(this, p_layer, p_currentCellPositionArray, p_cellPositionArray) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :layer, p_layer)
      JR.lset(f, :currentCellPositionArray, p_currentCellPositionArray)
      JR.lset(f, :cellPositionArray, p_cellPositionArray)
      throw({:jexception, JR.exception("AbstractMethodError", "getCellPositionsAt")})
    end)
  end


  def jm_getCellPositionAtXY(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
      throw({:jexception, JR.exception("AbstractMethodError", "getCellPositionAtXY")})
    end)
  end


  def jm_getCellPositionAtXYNoThrow(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
      throw({:jexception, JR.exception("AbstractMethodError", "getCellPositionAtXYNoThrow")})
    end)
  end


  def jm_getCellTypeFromMapCellTypeInt(this, p_cellTypeId) when is_integer(p_cellTypeId) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :cellTypeId, p_cellTypeId)
      throw({:jexception, JR.exception("AbstractMethodError", "getCellTypeFromMapCellTypeInt")})
    end)
  end


  def jm_getCellTypeAtXY(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
      throw({:jexception, JR.exception("AbstractMethodError", "getCellTypeAtXY")})
    end)
  end


  def jm_getCellTypeAt(this, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
      throw({:jexception, JR.exception("AbstractMethodError", "getCellTypeAt")})
    end)
  end


  def jm_getGeographicMapCellPositionFactory(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getGeographicMapCellPositionFactory")})
    end)
  end


  def jm_getGeographicMapCellPositionFactoryInterface(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getGeographicMapCellPositionFactoryInterface")})
    end)
  end


  def jm_getForegroundBasicColor(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getForegroundBasicColor")})
    end)
  end


  def jm_getBackgroundBasicColor(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getBackgroundBasicColor")})
    end)
  end
end


