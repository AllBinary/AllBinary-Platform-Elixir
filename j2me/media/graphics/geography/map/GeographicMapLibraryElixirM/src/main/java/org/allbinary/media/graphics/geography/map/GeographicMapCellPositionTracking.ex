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

defmodule GeographicMapCellPositionTracking do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getCurrentOverCellType), do: BasicGeographicMap
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :currentGeographicMapCellPosition, nil)
    JR.put(this, :previousGeographicMapCellPosition, nil)
    JR.put(this, :newGeographicMapCellPosition, nil)
    JR.put(this, :currentCellType, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :currentGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
        JR.put(this, :previousGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
        JR.put(this, :newGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
        JR.put(this, :currentCellType, GeographicMapCellType.jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE())
    nil
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_getCurrentOverCellType(this, p_geographicMap) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMap, p_geographicMap)
        JR.lset(f, :geographicMapCellPosition, JR.get(this, :currentGeographicMapCellPosition))
        if (JR.lget(f, :geographicMapCellPosition) != JR.get(this, :previousGeographicMapCellPosition)) do
            JR.put(this, :currentCellType, JR.call(JR.lget(f, :geographicMap), :jm_getCellTypeAt, [JR.lget(f, :geographicMapCellPosition)]))
        end
        throw({:jreturn, JR.get(this, :currentCellType)})
    end)
  end


  def jm_updateStart(this, p_gameCanvasInterface, p_layer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :gameCanvasInterface, p_gameCanvasInterface)
      JR.lset(f, :layer, p_layer)
        if (JR.lget(f, :gameCanvasInterface) != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
            JR.lset(f, :geographicMapCompositeInterface, JR.call(JR.lget(f, :gameCanvasInterface), :jm_getLayerManager, []))
            JR.lset(f, :geographicMapInterface, JR.aget(JR.call(JR.lget(f, :geographicMapCompositeInterface), :jm_getGeographicMapInterface, []), 0))
            JR.put(this, :newGeographicMapCellPosition, JR.call(JR.lget(f, :geographicMapInterface), :jm_getCellPositionAtXY, [JR.add(JR.call(JR.lget(f, :layer), :jm_getXP, []), JR.call(JR.lget(f, :layer), :jm_getHalfWidth, [])), JR.add(JR.call(JR.lget(f, :layer), :jm_getYP, []), JR.call(JR.lget(f, :layer), :jm_getHalfHeight, []))]))
            if (JR.get(this, :newGeographicMapCellPosition) != JR.get(this, :currentGeographicMapCellPosition)) do
                JR.put(this, :currentGeographicMapCellPosition, JR.get(this, :newGeographicMapCellPosition))
                throw({:jreturn, true})
            end
        end
        throw({:jreturn, false})
    end)
  end


  def jm_updateEnd(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (JR.get(this, :currentGeographicMapCellPosition) != JR.get(this, :previousGeographicMapCellPosition)) do
            JR.put(this, :previousGeographicMapCellPosition, JR.get(this, :currentGeographicMapCellPosition))
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_getPreviousGeographicMapCellPosition(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :previousGeographicMapCellPosition)})
    end)
  end


  def jm_getCurrentGeographicMapCellPosition(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :currentGeographicMapCellPosition)})
    end)
  end
end


