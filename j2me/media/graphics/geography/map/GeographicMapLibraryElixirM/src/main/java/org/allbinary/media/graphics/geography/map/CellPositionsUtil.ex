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

defmodule CellPositionsUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> CellPositionsUtil.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :reusableSingleThreadedSurroundingList, nil)
    JR.put(this, :surroundArray, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :reusableSingleThreadedSurroundingList, BasicArrayListS.jnew(8))
        JR.put(this, :surroundArray, JR.afrom([JR.afrom([-1, -1]), JR.afrom([0, -1]), JR.afrom([1, -1]), JR.afrom([-1, 1]), JR.afrom([0, 1]), JR.afrom([1, 1]), JR.afrom([1, 0]), JR.afrom([-1, 0])]))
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
        throw({:jreturn, CellPositionsUtil.jstatic_instance()})
    end)
  end


  def jm_getAll(this, p_geographicMapInterface, p_topRightGeographicMapCellPosition, p_columns, p_rows, p_reusableList) when is_integer(p_columns) and is_integer(p_rows) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
      JR.lset(f, :topRightGeographicMapCellPosition, p_topRightGeographicMapCellPosition)
      JR.lset(f, :columns, p_columns)
      JR.lset(f, :rows, p_rows)
      JR.lset(f, :reusableList, p_reusableList)
        JR.call(JR.lget(f, :reusableList), :jm_clear, [])
        JR.lset(f, :geographicMapCellPositionFactory, JR.call(JR.lget(f, :geographicMapInterface), :jm_getGeographicMapCellPositionFactory, []))
        JR.lset(f, :lastColumn, JR.add(JR.call(JR.lget(f, :topRightGeographicMapCellPosition), :jm_getColumn, []), JR.lget(f, :columns)))
        JR.lset(f, :lastRow, JR.add(JR.call(JR.lget(f, :topRightGeographicMapCellPosition), :jm_getRow, []), JR.lget(f, :rows)))
        if ((((JR.lget(f, :columns) > 1) && (JR.lget(f, :lastColumn) > JR.call(JR.call(JR.lget(f, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []), :jm_getColumns, [])))) || (((JR.lget(f, :rows) > 1) && (JR.lget(f, :lastRow) > JR.call(JR.call(JR.lget(f, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []), :jm_getRows, []))))) do
            throw({:jreturn, JR.lget(f, :reusableList)})
        end
        JR.lset(f, :rowIndex, 0)
        JR.jfor(fn -> (JR.lget(f, :rowIndex) < JR.lget(f, :rows)) end, fn -> JR.lpostinc(f, :rowIndex, 1) end, fn ->
            JR.lset(f, :columnIndex, 0)
            JR.jfor(fn -> (JR.lget(f, :columnIndex) < JR.lget(f, :columns)) end, fn -> JR.lpostinc(f, :columnIndex, 1) end, fn ->
                JR.lset(f, :geographicMapCellPosition, JR.call(JR.lget(f, :geographicMapCellPositionFactory), :jm_getAt, [JR.add(JR.call(JR.lget(f, :topRightGeographicMapCellPosition), :jm_getColumn, []), JR.lget(f, :columnIndex)), JR.add(JR.call(JR.lget(f, :topRightGeographicMapCellPosition), :jm_getRow, []), JR.lget(f, :rowIndex))]))
                JR.call(JR.lget(f, :reusableList), :jm_add, [JR.lget(f, :geographicMapCellPosition)])
            end)
        end)
        throw({:jreturn, JR.lget(f, :reusableList)})
    end)
  end


  def jm_getAllSurrounding(this, p_geographicMapInterface, p_occupyList, p_reusableList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
      JR.lset(f, :occupyList, p_occupyList)
      JR.lset(f, :reusableList, p_reusableList)
        JR.call(JR.lget(f, :reusableList), :jm_clear, [])
        JR.lset(f, :index, JR.int32(JR.call(JR.lget(f, :occupyList), :jm_size, []) - 1))
        JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
            JR.lset(f, :layerGeographicMapCellPosition, JR.call(JR.lget(f, :occupyList), :jm_get, [JR.lget(f, :index)]))
            JR.lset(f, :surroundingGeographicMapCellPositionList, JR.call(this, :jm_getAllSurroundingAt, [JR.lget(f, :geographicMapInterface), JR.lget(f, :layerGeographicMapCellPosition), JR.get(this, :reusableSingleThreadedSurroundingList)]))
            JR.lset(f, :index2, JR.int32(JR.call(JR.lget(f, :surroundingGeographicMapCellPositionList), :jm_size, []) - 1))
            JR.jfor(fn -> (JR.lget(f, :index2) >= 0) end, fn -> JR.lpostinc(f, :index2, -1) end, fn ->
                JR.lset(f, :geographicMapCellPosition, JR.call(JR.lget(f, :surroundingGeographicMapCellPositionList), :jm_get, [JR.lget(f, :index2)]))
                if (!JR.call(JR.lget(f, :reusableList), :jm_contains, [JR.lget(f, :geographicMapCellPosition)]) && !JR.call(JR.lget(f, :occupyList), :jm_contains, [JR.lget(f, :geographicMapCellPosition)])) do
                    JR.call(JR.lget(f, :reusableList), :jm_add, [JR.lget(f, :geographicMapCellPosition)])
                end
            end)
        end)
        throw({:jreturn, JR.lget(f, :reusableList)})
    end)
  end


  def jm_getAllSurroundingAt(this, p_geographicMapInterface, p_layerGeographicMapCellPosition, p_reusableSurroundingList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
      JR.lset(f, :layerGeographicMapCellPosition, p_layerGeographicMapCellPosition)
      JR.lset(f, :reusableSurroundingList, p_reusableSurroundingList)
        JR.call(JR.lget(f, :reusableSurroundingList), :jm_clear, [])
        JR.lset(f, :geographicMapCellPositionFactory, JR.call(JR.lget(f, :geographicMapInterface), :jm_getGeographicMapCellPositionFactory, []))
        JR.lset(f, :tiledLayer, JR.call(JR.lget(f, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []))
        JR.lset(f, :row, 0)
        JR.lset(f, :column, 0)
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < 8) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
            JR.lset(f, :column, JR.add(JR.call(JR.lget(f, :layerGeographicMapCellPosition), :jm_getColumn, []), JR.aget(JR.aget(JR.get(this, :surroundArray), JR.lget(f, :index)), 0)))
            JR.lset(f, :row, JR.add(JR.call(JR.lget(f, :layerGeographicMapCellPosition), :jm_getRow, []), JR.aget(JR.aget(JR.get(this, :surroundArray), JR.lget(f, :index)), 1)))
            if JR.call(JR.lget(f, :tiledLayer), :jm_isOnTileLayer, [JR.lget(f, :column), JR.lget(f, :row)]) do
                JR.lset(f, :geographicMapCellPosition, JR.call(JR.lget(f, :geographicMapCellPositionFactory), :jm_getAt, [JR.lget(f, :column), JR.lget(f, :row)]))
                JR.call(JR.lget(f, :reusableSurroundingList), :jm_add, [JR.lget(f, :geographicMapCellPosition)])
            end
        end)
        throw({:jreturn, JR.lget(f, :reusableSurroundingList)})
    end)
  end
end


