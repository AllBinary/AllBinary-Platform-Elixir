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

defmodule BasicGeographicMapUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> BasicGeographicMapUtil.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, BasicGeographicMapUtil.jstatic_instance()})
    end)
  end


  def jm_getBorderingRow(this, p_direction, p_oldGeographicMapCellPosition) when is_integer(p_direction) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :direction, p_direction)
      JR.lset(f, :oldGeographicMapCellPosition, p_oldGeographicMapCellPosition)
        JR.lset(f, :LOCATION_CHANGE, 1)
        jswitch = JR.lget(f, :direction)
        cond do
            jswitch == 0 ->
                throw({:jreturn, JR.call(JR.lget(f, :oldGeographicMapCellPosition), :jm_getRow, [])})
            jswitch == 1 ->
                throw({:jreturn, JR.call(JR.lget(f, :oldGeographicMapCellPosition), :jm_getRow, [])})
            jswitch == 2 ->
                throw({:jreturn, JR.add(JR.call(JR.lget(f, :oldGeographicMapCellPosition), :jm_getRow, []), JR.lget(f, :LOCATION_CHANGE))})
            jswitch == 3 ->
                throw({:jreturn, (JR.call(JR.lget(f, :oldGeographicMapCellPosition), :jm_getRow, []) - JR.lget(f, :LOCATION_CHANGE))})
            true ->
                throw({:jexception, JR.exception("Exception", "Only Four Directions")})
        end
    end)
  end


  def jm_getBorderingColumn(this, p_direction, p_oldGeographicMapCellPosition) when is_integer(p_direction) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :direction, p_direction)
      JR.lset(f, :oldGeographicMapCellPosition, p_oldGeographicMapCellPosition)
        JR.lset(f, :LOCATION_CHANGE, 1)
        jswitch = JR.lget(f, :direction)
        cond do
            jswitch == 0 ->
                throw({:jreturn, (JR.call(JR.lget(f, :oldGeographicMapCellPosition), :jm_getColumn, []) - JR.lget(f, :LOCATION_CHANGE))})
            jswitch == 1 ->
                throw({:jreturn, JR.add(JR.call(JR.lget(f, :oldGeographicMapCellPosition), :jm_getColumn, []), JR.lget(f, :LOCATION_CHANGE))})
            jswitch == 2 ->
                throw({:jreturn, JR.call(JR.lget(f, :oldGeographicMapCellPosition), :jm_getColumn, [])})
            jswitch == 3 ->
                throw({:jreturn, JR.call(JR.lget(f, :oldGeographicMapCellPosition), :jm_getColumn, [])})
            true ->
                throw({:jexception, JR.exception("Exception", "Only Four Directions")})
        end
    end)
  end


  def jm_isSameCellPosition(this, p_fromGeographicMapCellPosition, p_toGeographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :fromGeographicMapCellPosition, p_fromGeographicMapCellPosition)
      JR.lset(f, :toGeographicMapCellPosition, p_toGeographicMapCellPosition)
        JR.lset(f, :fromColumn, JR.call(JR.lget(f, :fromGeographicMapCellPosition), :jm_getColumn, []))
        JR.lset(f, :fromRow, JR.call(JR.lget(f, :fromGeographicMapCellPosition), :jm_getRow, []))
        JR.lset(f, :goColumn, JR.call(JR.lget(f, :toGeographicMapCellPosition), :jm_getColumn, []))
        JR.lset(f, :goRow, JR.call(JR.lget(f, :toGeographicMapCellPosition), :jm_getRow, []))
        if ((JR.lget(f, :fromColumn) == JR.lget(f, :goColumn)) && (JR.lget(f, :fromRow) == JR.lget(f, :goRow))) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_createAllBinaryTiledLayerArray(this, p_geographicMapInterfaceArray) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterfaceArray, p_geographicMapInterfaceArray)
        JR.lset(f, :tiledLayerArray, JR.anew(JR.alength(JR.lget(f, :geographicMapInterfaceArray)), nil))
        throw({:jreturn, JR.call(this, :jm_getAllBinaryTiledLayerArray, [JR.lget(f, :geographicMapInterfaceArray), JR.lget(f, :tiledLayerArray), 0])})
    end)
  end


  def jm_getAllBinaryTiledLayerArray(this, p_geographicMapInterfaceArray, p_tiledLayerArray, p_startIndex) when is_integer(p_startIndex) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterfaceArray, p_geographicMapInterfaceArray)
      JR.lset(f, :tiledLayerArray, p_tiledLayerArray)
      JR.lset(f, :startIndex, p_startIndex)
        JR.lset(f, :geographicMapInterface, nil)
        JR.lset(f, :size, JR.alength(JR.lget(f, :geographicMapInterfaceArray)))
        JR.lset(f, :count, 0)
        JR.lset(f, :index, JR.int32(JR.lget(f, :size) + JR.lget(f, :startIndex)))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1) >= JR.lget(f, :startIndex)) end, fn -> nil end, fn ->
            JR.lset(f, :geographicMapInterface, JR.aget(JR.lget(f, :geographicMapInterfaceArray), JR.lget(f, :index)))
            JR.aset(JR.lget(f, :tiledLayerArray), JR.lpostinc(f, :count, 1), JR.call(JR.lget(f, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []))
        end)
        throw({:jreturn, JR.lget(f, :tiledLayerArray)})
    end)
  end


  def jm_move(this, p_geographicMapInterfaceArray, p_dx, p_dy) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterfaceArray, p_geographicMapInterfaceArray)
      JR.lset(f, :dx, p_dx)
      JR.lset(f, :dy, p_dy)
        JR.lset(f, :geographicMapInterface, nil)
        JR.lset(f, :size, JR.alength(JR.lget(f, :geographicMapInterfaceArray)))
        JR.lset(f, :index, JR.lget(f, :size))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1) >= 0) end, fn -> nil end, fn ->
            JR.lset(f, :geographicMapInterface, JR.aget(JR.lget(f, :geographicMapInterfaceArray), JR.lget(f, :index)))
            JR.call(JR.call(JR.lget(f, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []), :jm_moveDXY, [JR.lget(f, :dx), JR.lget(f, :dy)])
        end)
    end)
  end


  def jm_setPosition(this, p_geographicMapInterfaceArray, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterfaceArray, p_geographicMapInterfaceArray)
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
        JR.lset(f, :geographicMapInterface, nil)
        JR.lset(f, :size, JR.alength(JR.lget(f, :geographicMapInterfaceArray)))
        JR.lset(f, :index, JR.lget(f, :size))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1) >= 0) end, fn -> nil end, fn ->
            JR.lset(f, :geographicMapInterface, JR.aget(JR.lget(f, :geographicMapInterfaceArray), JR.lget(f, :index)))
            JR.call(JR.call(JR.lget(f, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []), :jm_setPosition, [JR.lget(f, :x), JR.lget(f, :y), JR.call(JR.call(JR.lget(f, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []), :jm_getZP, [])])
        end)
    end)
  end
end


