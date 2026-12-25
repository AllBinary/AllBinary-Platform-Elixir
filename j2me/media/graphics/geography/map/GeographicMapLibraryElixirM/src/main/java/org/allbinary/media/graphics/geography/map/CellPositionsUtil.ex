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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(CellPositionsUtil.jnew()) end)
    end)
    nil
  end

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
        JR.rput(this, :reusableSingleThreadedSurroundingList, BasicArrayListS.jnew(8))
        JR.rput(this, :surroundArray, JR.afrom([JR.afrom([-1, -1]), JR.afrom([0, -1]), JR.afrom([1, -1]), JR.afrom([-1, 1]), JR.afrom([0, 1]), JR.afrom([1, 1]), JR.afrom([1, 0]), JR.afrom([-1, 0])]))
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
    CellPositionsUtil.jstatic_instance()
  end


  def jm_getAll(this, p_geographicMapInterface, p_topRightGeographicMapCellPosition, p_columns, p_rows, p_reusableList) when is_integer(p_columns) and is_integer(p_rows) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_reusableList, :jm_clear, [])
        l_geographicMapCellPositionFactory = JR.call(p_geographicMapInterface, :jm_getGeographicMapCellPositionFactory, [])
        l_lastColumn = JR.int32(JR.call(p_topRightGeographicMapCellPosition, :jm_getColumn, []) + p_columns)
        l_lastRow = JR.int32(JR.call(p_topRightGeographicMapCellPosition, :jm_getRow, []) + p_rows)
        if ((((p_columns > 1) && (l_lastColumn > JR.call(JR.call(p_geographicMapInterface, :jm_getAllBinaryTiledLayer, []), :jm_getColumns, [])))) || (((p_rows > 1) && (l_lastRow > JR.call(JR.call(p_geographicMapInterface, :jm_getAllBinaryTiledLayer, []), :jm_getRows, []))))) do
            throw({:jreturn, p_reusableList})
        end
        (jloop_n69555 = fn jloop_n69555, l_rowIndex ->
          if (l_rowIndex < p_rows) do
            (jloop_n69563 = fn jloop_n69563, l_columnIndex ->
              if (l_columnIndex < p_columns) do
                l_geographicMapCellPosition = JR.call(l_geographicMapCellPositionFactory, :jm_getAt, [JR.int32(JR.call(p_topRightGeographicMapCellPosition, :jm_getColumn, []) + l_columnIndex), JR.int32(JR.call(p_topRightGeographicMapCellPosition, :jm_getRow, []) + l_rowIndex)])
                JR.call(p_reusableList, :jm_add, [l_geographicMapCellPosition])
                jloop_n69563.(jloop_n69563, JR.int32(l_columnIndex + 1))
              end
            end
            jloop_n69563.(jloop_n69563, 0))
            jloop_n69555.(jloop_n69555, JR.int32(l_rowIndex + 1))
          end
        end
        jloop_n69555.(jloop_n69555, 0))
        throw({:jreturn, p_reusableList})
    end)
  end


  def jm_getAllSurrounding(this, p_geographicMapInterface, p_occupyList, p_reusableList) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_reusableList, :jm_clear, [])
        (jloop_n70095 = fn jloop_n70095, l_index ->
          if (l_index >= 0) do
            l_layerGeographicMapCellPosition = JR.call(p_occupyList, :jm_get, [l_index])
            l_surroundingGeographicMapCellPositionList = __MODULE__.jm_getAllSurroundingAt(this, p_geographicMapInterface, l_layerGeographicMapCellPosition, JR.get(this, :reusableSingleThreadedSurroundingList))
            (jloop_n70251 = fn jloop_n70251, l_index2 ->
              if (l_index2 >= 0) do
                l_geographicMapCellPosition = JR.call(l_surroundingGeographicMapCellPositionList, :jm_get, [l_index2])
                if (!JR.call(p_reusableList, :jm_contains, [l_geographicMapCellPosition]) && !JR.call(p_occupyList, :jm_contains, [l_geographicMapCellPosition])) do
                    JR.call(p_reusableList, :jm_add, [l_geographicMapCellPosition])
                end
                jloop_n70251.(jloop_n70251, JR.int32(l_index2 - 1))
              end
            end
            jloop_n70251.(jloop_n70251, JR.int32(JR.call(l_surroundingGeographicMapCellPositionList, :jm_size, []) - 1)))
            jloop_n70095.(jloop_n70095, JR.int32(l_index - 1))
          end
        end
        jloop_n70095.(jloop_n70095, JR.int32(JR.call(p_occupyList, :jm_size, []) - 1)))
        throw({:jreturn, p_reusableList})
    end)
  end


  def jm_getAllSurroundingAt(this, p_geographicMapInterface, p_layerGeographicMapCellPosition, p_reusableSurroundingList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(p_reusableSurroundingList, :jm_clear, [])
        l_geographicMapCellPositionFactory = JR.call(p_geographicMapInterface, :jm_getGeographicMapCellPositionFactory, [])
        l_tiledLayer = JR.call(p_geographicMapInterface, :jm_getAllBinaryTiledLayer, [])
        JR.lset(f, :row, 0)
        JR.lset(f, :column, 0)
        (jloop_n71105 = fn jloop_n71105, l_index ->
          if (l_index < 8) do
            JR.lset(f, :column, JR.add(JR.call(p_layerGeographicMapCellPosition, :jm_getColumn, []), JR.aget(JR.aget(JR.get(this, :surroundArray), l_index), 0)))
            JR.lset(f, :row, JR.add(JR.call(p_layerGeographicMapCellPosition, :jm_getRow, []), JR.aget(JR.aget(JR.get(this, :surroundArray), l_index), 1)))
            if JR.call(l_tiledLayer, :jm_isOnTileLayer, [JR.lget(f, :column), JR.lget(f, :row)]) do
                l_geographicMapCellPosition = JR.call(l_geographicMapCellPositionFactory, :jm_getAt, [JR.lget(f, :column), JR.lget(f, :row)])
                JR.call(p_reusableSurroundingList, :jm_add, [l_geographicMapCellPosition])
            end
            jloop_n71105.(jloop_n71105, JR.int32(l_index + 1))
          end
        end
        jloop_n71105.(jloop_n71105, 0))
        throw({:jreturn, p_reusableSurroundingList})
    end)
  end
end


