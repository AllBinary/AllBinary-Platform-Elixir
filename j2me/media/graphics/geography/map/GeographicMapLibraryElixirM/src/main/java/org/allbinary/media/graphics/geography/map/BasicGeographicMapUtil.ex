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

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(BasicGeographicMapUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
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
    JR.class_init(__MODULE__)
    BasicGeographicMapUtil.jstatic_instance()
  end


  def jm_getBorderingRow(this, p_direction, p_oldGeographicMapCellPosition) when is_integer(p_direction) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_LOCATION_CHANGE = 1
        jswitch = p_direction
        cond do
            jswitch == 0 ->
                throw({:jreturn, JR.call(p_oldGeographicMapCellPosition, :jm_getRow, [])})
            jswitch == 1 ->
                throw({:jreturn, JR.call(p_oldGeographicMapCellPosition, :jm_getRow, [])})
            jswitch == 2 ->
                throw({:jreturn, JR.int32(JR.call(p_oldGeographicMapCellPosition, :jm_getRow, []) + l_LOCATION_CHANGE)})
            jswitch == 3 ->
                throw({:jreturn, JR.int32(JR.call(p_oldGeographicMapCellPosition, :jm_getRow, []) - l_LOCATION_CHANGE)})
            true ->
                throw({:jexception, JR.exception("Exception", "Only Four Directions")})
        end
    end)
  end


  def jm_getBorderingColumn(this, p_direction, p_oldGeographicMapCellPosition) when is_integer(p_direction) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_LOCATION_CHANGE = 1
        jswitch = p_direction
        cond do
            jswitch == 0 ->
                throw({:jreturn, JR.int32(JR.call(p_oldGeographicMapCellPosition, :jm_getColumn, []) - l_LOCATION_CHANGE)})
            jswitch == 1 ->
                throw({:jreturn, JR.int32(JR.call(p_oldGeographicMapCellPosition, :jm_getColumn, []) + l_LOCATION_CHANGE)})
            jswitch == 2 ->
                throw({:jreturn, JR.call(p_oldGeographicMapCellPosition, :jm_getColumn, [])})
            jswitch == 3 ->
                throw({:jreturn, JR.call(p_oldGeographicMapCellPosition, :jm_getColumn, [])})
            true ->
                throw({:jexception, JR.exception("Exception", "Only Four Directions")})
        end
    end)
  end


  def jm_isSameCellPosition(this, p_fromGeographicMapCellPosition, p_toGeographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_fromColumn = JR.call(p_fromGeographicMapCellPosition, :jm_getColumn, [])
        l_fromRow = JR.call(p_fromGeographicMapCellPosition, :jm_getRow, [])
        l_goColumn = JR.call(p_toGeographicMapCellPosition, :jm_getColumn, [])
        l_goRow = JR.call(p_toGeographicMapCellPosition, :jm_getRow, [])
        if ((l_fromColumn == l_goColumn) && (l_fromRow == l_goRow)) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_createAllBinaryTiledLayerArray(this, p_geographicMapInterfaceArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_tiledLayerArray = JR.anew(JR.alength(p_geographicMapInterfaceArray), nil)
        throw({:jreturn, JR.call(this, :jm_getAllBinaryTiledLayerArray, [p_geographicMapInterfaceArray, l_tiledLayerArray, 0])})
    end)
  end


  def jm_getAllBinaryTiledLayerArray(this, p_geographicMapInterfaceArray, p_tiledLayerArray, p_startIndex) when is_integer(p_startIndex) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :geographicMapInterface, nil)
        l_size = JR.alength(p_geographicMapInterfaceArray)
        JR.lset(f, :count, 0)
        JR.lset(f, :index, JR.int32(l_size + p_startIndex))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= p_startIndex) end, fn -> nil end, fn ->
            JR.lset(f, :geographicMapInterface, JR.aget(p_geographicMapInterfaceArray, JR.lget(f, :index)))
            JR.aset(p_tiledLayerArray, JR.lpostinc(f, :count, 1, :int32), JR.call(JR.lget(f, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []))
        end)
        throw({:jreturn, p_tiledLayerArray})
    end)
  end


  def jm_move(this, p_geographicMapInterfaceArray, p_dx, p_dy) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :geographicMapInterface, nil)
        l_size = JR.alength(p_geographicMapInterfaceArray)
        JR.lset(f, :index, l_size)
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            JR.lset(f, :geographicMapInterface, JR.aget(p_geographicMapInterfaceArray, JR.lget(f, :index)))
            JR.call(JR.call(JR.lget(f, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []), :jm_moveDXY, [p_dx, p_dy])
        end)
    end)
  end


  def jm_setPosition(this, p_geographicMapInterfaceArray, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :geographicMapInterface, nil)
        l_size = JR.alength(p_geographicMapInterfaceArray)
        JR.lset(f, :index, l_size)
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            JR.lset(f, :geographicMapInterface, JR.aget(p_geographicMapInterfaceArray, JR.lget(f, :index)))
            JR.call(JR.call(JR.lget(f, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []), :jm_setPosition, [p_x, p_y, JR.call(JR.call(JR.lget(f, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []), :jm_getZP, [])])
        end)
    end)
  end
end


