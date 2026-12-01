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
# package org.allbinary.game.behavior.topview

defmodule GeographicMapTopViewLayerBehavior do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: TopViewGameLayerBehavior
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    nil
  end


  def jnew(p_maxGravityActionIndex) when is_integer(p_maxGravityActionIndex) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_maxGravityActionIndex)
    this
  end

  def jinit(this, p_maxGravityActionIndex) when is_integer(p_maxGravityActionIndex) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :maxGravityActionIndex, p_maxGravityActionIndex)
        TopViewGameLayerBehavior.jinit(this, JR.lget(f, :maxGravityActionIndex))
        GeographicMapTopViewLayerBehavior.jinitfields(this)
    end)
  end


  def jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(this, p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, p_velocityProperties, p_layer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterfaceArray, p_geographicMapInterfaceArray)
      JR.lset(f, :geographicMapCellTypeArray, p_geographicMapCellTypeArray)
      JR.lset(f, :velocityProperties, p_velocityProperties)
      JR.lset(f, :layer, p_layer)
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
        throw({:jreturn, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()})
    end)
  end

  def jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(this, a1, a2, a3, a4, a5, a6), do: JR.scall(TopViewGameLayerBehavior, :jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation, [this, a1, a2, a3, a4, a5, a6])


  def jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap(this, p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, p_geographicMapCellPosition, p_velocityProperties, p_layer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterfaceArray, p_geographicMapInterfaceArray)
      JR.lset(f, :geographicMapCellTypeArray, p_geographicMapCellTypeArray)
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
      JR.lset(f, :velocityProperties, p_velocityProperties)
      JR.lset(f, :layer, p_layer)
        throw({:jreturn, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()})
    end)
  end


  def jm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(this, p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, p_geographicMapCellPositionList, p_velocityProperties, p_layer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterfaceArray, p_geographicMapInterfaceArray)
      JR.lset(f, :geographicMapCellTypeArray, p_geographicMapCellTypeArray)
      JR.lset(f, :geographicMapCellPositionList, p_geographicMapCellPositionList)
      JR.lset(f, :velocityProperties, p_velocityProperties)
      JR.lset(f, :layer, p_layer)
        throw({:jreturn, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()})
    end)
  end


  def jm_gravity(this, p_velocityProperties, p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :velocityProperties, p_velocityProperties)
      JR.lset(f, :geographicMapInterfaceArray, p_geographicMapInterfaceArray)
      JR.lset(f, :geographicMapCellTypeArray, p_geographicMapCellTypeArray)
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
        nil
    end)
  end


  def jm_left(this, p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, p_velocityProperties, p_layer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterfaceArray, p_geographicMapInterfaceArray)
      JR.lset(f, :geographicMapCellTypeArray, p_geographicMapCellTypeArray)
      JR.lset(f, :velocityProperties, p_velocityProperties)
      JR.lset(f, :layer, p_layer)
        nil
    end)
  end


  def jm_move(this, p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, p_velocityProperties, p_layer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterfaceArray, p_geographicMapInterfaceArray)
      JR.lset(f, :geographicMapCellTypeArray, p_geographicMapCellTypeArray)
      JR.lset(f, :velocityProperties, p_velocityProperties)
      JR.lset(f, :layer, p_layer)
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
        throw({:jreturn, false})
    end)
  end

  def jm_move(this, a1, a2, a3, a4, a5, a6), do: JR.scall(TopViewGameLayerBehavior, :jm_move, [this, a1, a2, a3, a4, a5, a6])


  def jm_moveAndLand(this, p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, p_geographicMapCellPosition, p_velocityProperties, p_layer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterfaceArray, p_geographicMapInterfaceArray)
      JR.lset(f, :geographicMapCellTypeArray, p_geographicMapCellTypeArray)
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
      JR.lset(f, :velocityProperties, p_velocityProperties)
      JR.lset(f, :layer, p_layer)
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
        nil
    end)
  end

  def jm_moveAndLand(this, a1, a2, a3, a4, a5, a6, a7), do: JR.scall(TopViewGameLayerBehavior, :jm_moveAndLand, [this, a1, a2, a3, a4, a5, a6, a7])


  def jm_right(this, p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, p_velocityProperties, p_layer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterfaceArray, p_geographicMapInterfaceArray)
      JR.lset(f, :geographicMapCellTypeArray, p_geographicMapCellTypeArray)
      JR.lset(f, :velocityProperties, p_velocityProperties)
      JR.lset(f, :layer, p_layer)
        nil
    end)
  end


  def jm_hasSolidBlock(this, p_geographicMapInterfaceArray, p_geographicMapCellTypeArray) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterfaceArray, p_geographicMapInterfaceArray)
      JR.lset(f, :geographicMapCellTypeArray, p_geographicMapCellTypeArray)
        JR.lset(f, :size, JR.alength(JR.lget(f, :geographicMapInterfaceArray)))
        JR.lset(f, :basicTopViewGeographicMapCellTypeFactory, nil)
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
            JR.lset(f, :basicTopViewGeographicMapCellTypeFactory, JR.call(JR.aget(JR.lget(f, :geographicMapInterfaceArray), JR.lget(f, :index)), :jm_getGeographicMapCellTypeFactory, []))
            if JR.call(JR.get(JR.lget(f, :basicTopViewGeographicMapCellTypeFactory), :BLOCK_CELL_TYPE), :jm_isType, [JR.aget(JR.lget(f, :geographicMapCellTypeArray), JR.lget(f, :index))]) do
                throw({:jreturn, true})
            end
        end)
        throw({:jreturn, false})
    end)
  end


  def jm_isOffMap(this, p_geographicMapInterfaceArray, p_geographicMapCellTypeArray) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterfaceArray, p_geographicMapInterfaceArray)
      JR.lset(f, :geographicMapCellTypeArray, p_geographicMapCellTypeArray)
        JR.lset(f, :size, JR.alength(JR.lget(f, :geographicMapInterfaceArray)))
        JR.lset(f, :basicTopViewGeographicMapCellTypeFactory, nil)
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
            JR.lset(f, :basicTopViewGeographicMapCellTypeFactory, JR.call(JR.aget(JR.lget(f, :geographicMapInterfaceArray), JR.lget(f, :index)), :jm_getGeographicMapCellTypeFactory, []))
            if JR.call(JR.get(JR.lget(f, :basicTopViewGeographicMapCellTypeFactory), :OFF_MAP_CELL_TYPE), :jm_isType, [JR.aget(JR.lget(f, :geographicMapCellTypeArray), JR.lget(f, :index))]) do
                throw({:jreturn, true})
            end
        end)
        throw({:jreturn, false})
    end)
  end
end


