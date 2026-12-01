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

defmodule BasicGeographicMap do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: SimpleGeographicMap
  def jinterfaces(), do: [GeographicMapInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isOnMap), do: GeographicMapCellPosition
  def jparam_type(:jm_getCellTypeAt), do: GeographicMapCellPosition
  def jparam_type(_), do: nil

def jstatic_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY(), do: JR.static_get(__MODULE__, :NULL_BASIC_GEOGRAPHIC_MAP_ARRAY, fn -> JR.anew(0, nil) end)
  def jstatic_set_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY(value), do: JR.static_put(__MODULE__, :NULL_BASIC_GEOGRAPHIC_MAP_ARRAY, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :mathUtil, nil)
    JR.put(this, :geographicMapCellPositionFactory, nil)
    JR.put(this, :geographicMapCellPositionFactoryInterface, nil)
    JR.put(this, :geographicMapCellTypeFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :mathUtil, MathUtil.jm_getInstance())
        
        
        
    nil
  end


  def jnew(p_id, p_name, p_cellTypeIdToGeographicMapCellType, p_tiledLayer, p_foregroundBasicColor, p_backgroundBasicColor, p_geographicMapCellPositionFactoryInterface, p_geographicMapCellPositionBaseFactory, p_geographicMapCellTypeFactory) when (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_id, p_name, p_cellTypeIdToGeographicMapCellType, p_tiledLayer, p_foregroundBasicColor, p_backgroundBasicColor, p_geographicMapCellPositionFactoryInterface, p_geographicMapCellPositionBaseFactory, p_geographicMapCellTypeFactory)
    this
  end

  def jinit(this, p_id, p_name, p_cellTypeIdToGeographicMapCellType, p_tiledLayer, p_foregroundBasicColor, p_backgroundBasicColor, p_geographicMapCellPositionFactoryInterface, p_geographicMapCellPositionBaseFactory, p_geographicMapCellTypeFactory) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :id, p_id)
      JR.lset(f, :name, p_name)
      JR.lset(f, :cellTypeIdToGeographicMapCellType, p_cellTypeIdToGeographicMapCellType)
      JR.lset(f, :tiledLayer, p_tiledLayer)
      JR.lset(f, :foregroundBasicColor, p_foregroundBasicColor)
      JR.lset(f, :backgroundBasicColor, p_backgroundBasicColor)
      JR.lset(f, :geographicMapCellPositionFactoryInterface, p_geographicMapCellPositionFactoryInterface)
      JR.lset(f, :geographicMapCellPositionBaseFactory, p_geographicMapCellPositionBaseFactory)
      JR.lset(f, :geographicMapCellTypeFactory, p_geographicMapCellTypeFactory)
        SimpleGeographicMap.jinit(this, JR.lget(f, :id), JR.lget(f, :name), JR.lget(f, :cellTypeIdToGeographicMapCellType), JR.lget(f, :tiledLayer), JR.lget(f, :foregroundBasicColor), JR.lget(f, :backgroundBasicColor))
        BasicGeographicMap.jinitfields(this)
        JR.put(this, :geographicMapCellPositionFactoryInterface, JR.lget(f, :geographicMapCellPositionFactoryInterface))
        JR.put(this, :geographicMapCellPositionFactory, JR.call(JR.lget(f, :geographicMapCellPositionBaseFactory), :jm_getInstance, [this]))
        JR.put(this, :geographicMapCellTypeFactory, JR.lget(f, :geographicMapCellTypeFactory))
    end)
  end


  def jm_getCellPosition(this, p_direction, p_oldGeographicMapCellPosition) when is_integer(p_direction) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :direction, p_direction)
      JR.lset(f, :oldGeographicMapCellPosition, p_oldGeographicMapCellPosition)
        jswitch = JR.lget(f, :direction)
        cond do
            jswitch == 0 ->
                throw({:jreturn, JR.call(JR.get(this, :geographicMapCellPositionFactory), :jm_getAt, [(JR.call(JR.lget(f, :oldGeographicMapCellPosition), :jm_getColumn, []) - 1), JR.call(JR.lget(f, :oldGeographicMapCellPosition), :jm_getRow, [])])})
            jswitch == 1 ->
                throw({:jreturn, JR.call(JR.get(this, :geographicMapCellPositionFactory), :jm_getAt, [JR.add(JR.call(JR.lget(f, :oldGeographicMapCellPosition), :jm_getColumn, []), 1), JR.call(JR.lget(f, :oldGeographicMapCellPosition), :jm_getRow, [])])})
            jswitch == 2 ->
                throw({:jreturn, JR.call(JR.get(this, :geographicMapCellPositionFactory), :jm_getAt, [JR.call(JR.lget(f, :oldGeographicMapCellPosition), :jm_getColumn, []), (JR.call(JR.lget(f, :oldGeographicMapCellPosition), :jm_getRow, []) - 1)])})
            jswitch == 3 ->
                throw({:jreturn, JR.call(JR.get(this, :geographicMapCellPositionFactory), :jm_getAt, [JR.call(JR.lget(f, :oldGeographicMapCellPosition), :jm_getColumn, []), JR.add(JR.call(JR.lget(f, :oldGeographicMapCellPosition), :jm_getRow, []), 1)])})
            true ->
                throw({:jexception, JR.exception("Exception", "Only Four Directions")})
        end
    end)
  end

  def jm_getCellPosition(this, a1, a2), do: JR.scall(SimpleGeographicMap, :jm_getCellPosition, [this, a1, a2])


  def jm_getCellPositionNoThrow(this, p_direction, p_oldGeographicMapCellPosition) when is_integer(p_direction) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :direction, p_direction)
      JR.lset(f, :oldGeographicMapCellPosition, p_oldGeographicMapCellPosition)
        jswitch = JR.lget(f, :direction)
        cond do
            jswitch == 0 ->
                if ((JR.call(JR.lget(f, :oldGeographicMapCellPosition), :jm_getColumn, []) - 1) >= 0) do
                    throw({:jreturn, JR.call(JR.get(this, :geographicMapCellPositionFactory), :jm_getAt, [(JR.call(JR.lget(f, :oldGeographicMapCellPosition), :jm_getColumn, []) - 1), JR.call(JR.lget(f, :oldGeographicMapCellPosition), :jm_getRow, [])])})
                else
                    throw({:jreturn, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()})
                end
            jswitch == 1 ->
                if (JR.add(JR.call(JR.lget(f, :oldGeographicMapCellPosition), :jm_getColumn, []), 1) < JR.call(JR.call(this, :jm_getAllBinaryTiledLayer, []), :jm_getColumns, [])) do
                    throw({:jreturn, JR.call(JR.get(this, :geographicMapCellPositionFactory), :jm_getAt, [JR.add(JR.call(JR.lget(f, :oldGeographicMapCellPosition), :jm_getColumn, []), 1), JR.call(JR.lget(f, :oldGeographicMapCellPosition), :jm_getRow, [])])})
                else
                    throw({:jreturn, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()})
                end
            jswitch == 2 ->
                if ((JR.call(JR.lget(f, :oldGeographicMapCellPosition), :jm_getRow, []) - 1) >= 0) do
                    throw({:jreturn, JR.call(JR.get(this, :geographicMapCellPositionFactory), :jm_getAt, [JR.call(JR.lget(f, :oldGeographicMapCellPosition), :jm_getColumn, []), (JR.call(JR.lget(f, :oldGeographicMapCellPosition), :jm_getRow, []) - 1)])})
                else
                    throw({:jreturn, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()})
                end
            jswitch == 3 ->
                if (JR.add(JR.call(JR.lget(f, :oldGeographicMapCellPosition), :jm_getRow, []), 1) < JR.call(JR.call(this, :jm_getAllBinaryTiledLayer, []), :jm_getRows, [])) do
                    throw({:jreturn, JR.call(JR.get(this, :geographicMapCellPositionFactory), :jm_getAt, [JR.call(JR.lget(f, :oldGeographicMapCellPosition), :jm_getColumn, []), JR.add(JR.call(JR.lget(f, :oldGeographicMapCellPosition), :jm_getRow, []), 1)])})
                else
                    throw({:jreturn, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()})
                end
            true ->
                throw({:jreturn, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()})
        end
    end)
  end

  def jm_getCellPositionNoThrow(this, a1, a2), do: JR.scall(SimpleGeographicMap, :jm_getCellPositionNoThrow, [this, a1, a2])


  def jm_isOfFourDirections(this, p_oldGeographicMapCellPosition, p_newGeographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :oldGeographicMapCellPosition, p_oldGeographicMapCellPosition)
      JR.lset(f, :newGeographicMapCellPosition, p_newGeographicMapCellPosition)
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < 4) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
            if (JR.lget(f, :newGeographicMapCellPosition) == JR.call(this, :jm_getCellPositionNoThrow, [JR.lget(f, :index), JR.lget(f, :oldGeographicMapCellPosition)])) do
                throw({:jreturn, true})
            end
        end)
        throw({:jreturn, false})
    end)
  end


  def jm_getCellPositionAtXY(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
        JR.lset(f, :allBinaryTiledLayer, JR.call(this, :jm_getAllBinaryTiledLayer, []))
        JR.lset(f, :i_column, JR.call(JR.get(this, :mathUtil), :jm_abs, [JR.divide(JR.lget(f, :x), JR.call(JR.lget(f, :allBinaryTiledLayer), :jm_getCellHeight, []))]))
        JR.lset(f, :i_row, JR.call(JR.get(this, :mathUtil), :jm_abs, [JR.divide(JR.lget(f, :y), JR.call(JR.lget(f, :allBinaryTiledLayer), :jm_getCellWidth, []))]))
        throw({:jreturn, JR.call(JR.get(this, :geographicMapCellPositionFactory), :jm_getAt, [JR.lget(f, :i_column), JR.lget(f, :i_row)])})
    end)
  end

  def jm_getCellPositionAtXY(this, a1, a2), do: JR.scall(SimpleGeographicMap, :jm_getCellPositionAtXY, [this, a1, a2])


  def jm_getCellPositionAtXYNoThrow(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
        JR.lset(f, :allBinaryTiledLayer, JR.call(this, :jm_getAllBinaryTiledLayer, []))
        JR.lset(f, :i_column, JR.call(JR.get(this, :mathUtil), :jm_abs, [JR.divide(JR.lget(f, :x), JR.call(JR.lget(f, :allBinaryTiledLayer), :jm_getCellHeight, []))]))
        JR.lset(f, :i_row, JR.call(JR.get(this, :mathUtil), :jm_abs, [JR.divide(JR.lget(f, :y), JR.call(JR.lget(f, :allBinaryTiledLayer), :jm_getCellWidth, []))]))
        if ((JR.call(JR.lget(f, :allBinaryTiledLayer), :jm_getColumns, []) > JR.lget(f, :i_column)) && (JR.call(JR.lget(f, :allBinaryTiledLayer), :jm_getRows, []) > JR.lget(f, :i_row))) do
            try do
                throw({:jreturn, JR.call(JR.get(this, :geographicMapCellPositionFactory), :jm_getAt, [JR.lget(f, :i_column), JR.lget(f, :i_row)])})
            catch
                {:jexception, jexception} ->
                    JR.lset(f, :e, jexception)
                throw({:jreturn, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()})
            end
        else
            throw({:jreturn, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()})
        end
    end)
  end

  def jm_getCellPositionAtXYNoThrow(this, a1, a2), do: JR.scall(SimpleGeographicMap, :jm_getCellPositionAtXYNoThrow, [this, a1, a2])


  def jm_isOnMap(this, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
        JR.lset(f, :allBinaryTiledLayer, JR.call(this, :jm_getAllBinaryTiledLayer, []))
        JR.lset(f, :i_column, JR.call(JR.lget(f, :geographicMapCellPosition), :jm_getColumn, []))
        JR.lset(f, :i_row, JR.call(JR.lget(f, :geographicMapCellPosition), :jm_getRow, []))
        if ((JR.call(JR.lget(f, :allBinaryTiledLayer), :jm_getColumns, []) > JR.lget(f, :i_column)) && (JR.call(JR.lget(f, :allBinaryTiledLayer), :jm_getRows, []) > JR.lget(f, :i_row))) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_getCellPositionAtNoThrow(this, p_x, p_y, p_x2, p_y2, p_geographicMapCellPositionList) when is_integer(p_x) and is_integer(p_y) and is_integer(p_x2) and is_integer(p_y2) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
      JR.lset(f, :x2, p_x2)
      JR.lset(f, :y2, p_y2)
      JR.lset(f, :geographicMapCellPositionList, p_geographicMapCellPositionList)
        JR.call(JR.lget(f, :geographicMapCellPositionList), :jm_clear, [])
        JR.lset(f, :allBinaryTiledLayer, JR.call(this, :jm_getAllBinaryTiledLayer, []))
        JR.lset(f, :i_columnMin, JR.call(JR.get(this, :mathUtil), :jm_abs, [JR.divide(JR.lget(f, :x), JR.call(JR.lget(f, :allBinaryTiledLayer), :jm_getCellHeight, []))]))
        JR.lset(f, :i_rowMin, JR.call(JR.get(this, :mathUtil), :jm_abs, [JR.divide(JR.lget(f, :y), JR.call(JR.lget(f, :allBinaryTiledLayer), :jm_getCellWidth, []))]))
        JR.lset(f, :i_columnMax, JR.add(JR.call(JR.get(this, :mathUtil), :jm_abs, [JR.divide(JR.lget(f, :x2), JR.call(JR.lget(f, :allBinaryTiledLayer), :jm_getCellHeight, []))]), 1))
        JR.lset(f, :i_rowMax, JR.add(JR.call(JR.get(this, :mathUtil), :jm_abs, [JR.divide(JR.lget(f, :y2), JR.call(JR.lget(f, :allBinaryTiledLayer), :jm_getCellWidth, []))]), 1))
        JR.lset(f, :columnIndex, JR.lget(f, :i_columnMin))
        JR.jfor(fn -> (JR.lget(f, :columnIndex) < JR.lget(f, :i_columnMax)) end, fn -> JR.lpostinc(f, :columnIndex, 1) end, fn ->
            JR.lset(f, :rowIndex, JR.lget(f, :i_rowMin))
            JR.jfor(fn -> (JR.lget(f, :rowIndex) < JR.lget(f, :i_rowMax)) end, fn -> JR.lpostinc(f, :rowIndex, 1) end, fn ->
                if ((JR.call(JR.lget(f, :allBinaryTiledLayer), :jm_getColumns, []) > JR.lget(f, :columnIndex)) && (JR.call(JR.lget(f, :allBinaryTiledLayer), :jm_getRows, []) > JR.lget(f, :rowIndex))) do
                    JR.call(JR.lget(f, :geographicMapCellPositionList), :jm_add, [JR.call(JR.get(this, :geographicMapCellPositionFactory), :jm_getAt, [JR.lget(f, :columnIndex), JR.lget(f, :rowIndex)])])
                end
            end)
        end)
        throw({:jreturn, JR.lget(f, :geographicMapCellPositionList)})
    end)
  end

  def jm_getCellPositionAtNoThrow(this, a1, a2, a3, a4, a5), do: JR.scall(SimpleGeographicMap, :jm_getCellPositionAtNoThrow, [this, a1, a2, a3, a4, a5])


  def jm_getCellPositionsAt(this, p_layer, p_currentCellPositionArray, p_cellPositionArray) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :layer, p_layer)
      JR.lset(f, :currentCellPositionArray, p_currentCellPositionArray)
      JR.lset(f, :cellPositionArray, p_cellPositionArray)
        JR.lset(f, :hasChanged, false)
        JR.lset(f, :size, JR.alength(JR.lget(f, :cellPositionArray)))
        JR.lset(f, :size2, JR.alength(JR.aget(JR.lget(f, :cellPositionArray), 0)))
        JR.lset(f, :xPortion, JR.divide(JR.call(JR.lget(f, :layer), :jm_getXP, []), (JR.int32(JR.lget(f, :size) - 1))))
        JR.lset(f, :yPortion, JR.divide(JR.call(JR.lget(f, :layer), :jm_getYP, []), (JR.int32(JR.lget(f, :size) - 1))))
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
            JR.lset(f, :index2, 0)
            JR.jfor(fn -> (JR.lget(f, :index2) < JR.lget(f, :size2)) end, fn -> JR.lpostinc(f, :index2, 1) end, fn ->
                JR.lset(f, :x, JR.int32(JR.lget(f, :xPortion) * JR.lget(f, :index)))
                JR.lset(f, :y, JR.int32(JR.lget(f, :yPortion) * JR.lget(f, :index)))
                JR.aset(JR.aget(JR.lget(f, :cellPositionArray), JR.lget(f, :index)), JR.lget(f, :index2), JR.call(this, :jm_getCellPositionAtXY, [JR.lget(f, :x), JR.lget(f, :y)]))
                if (JR.aget(JR.aget(JR.lget(f, :currentCellPositionArray), JR.lget(f, :index)), JR.lget(f, :index2)) != JR.aget(JR.aget(JR.lget(f, :cellPositionArray), JR.lget(f, :index)), JR.lget(f, :index2))) do
                    JR.lset(f, :hasChanged, true)
                end
            end)
        end)
        throw({:jreturn, JR.lget(f, :hasChanged)})
    end)
  end


  def jm_getCellTypeAtXY(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
        JR.lset(f, :cellPosition, JR.call(this, :jm_getCellPositionAtXY, [JR.lget(f, :x), JR.lget(f, :y)]))
        throw({:jreturn, JR.call(this, :jm_getCellTypeAt, [JR.lget(f, :cellPosition)])})
    end)
  end

  def jm_getCellTypeAtXY(this, a1, a2), do: JR.scall(SimpleGeographicMap, :jm_getCellTypeAtXY, [this, a1, a2])


  def jm_getGeographicMapCellPositionFactory(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :geographicMapCellPositionFactory)})
    end)
  end


  def jm_getGeographicMapCellPositionFactoryInterface(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :geographicMapCellPositionFactoryInterface)})
    end)
  end


  def jm_getGeographicMapCellTypeFactory(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :geographicMapCellTypeFactory)})
    end)
  end


  def jm_getId(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.scall(SimpleGeographicMap, :jm_getId, [this])})
    end)
  end


  def jm_getName(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.scall(SimpleGeographicMap, :jm_getName, [this])})
    end)
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(SimpleGeographicMap, :jm_reset, [this])
    end)
  end


  def jm_getAllBinaryTiledLayer(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.scall(SimpleGeographicMap, :jm_getAllBinaryTiledLayer, [this])})
    end)
  end


  def jm_getCellTypeFromMapCellTypeInt(this, p_cellTypeId) when is_integer(p_cellTypeId) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :cellTypeId, p_cellTypeId)
        throw({:jreturn, JR.scall(SimpleGeographicMap, :jm_getCellTypeFromMapCellTypeInt, [this, JR.lget(f, :cellTypeId)])})
    end)
  end

  def jm_getCellTypeFromMapCellTypeInt(this, a1), do: JR.scall(SimpleGeographicMap, :jm_getCellTypeFromMapCellTypeInt, [this, a1])


  def jm_getCellTypeAt(this, p_cellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :cellPosition, p_cellPosition)
        throw({:jreturn, JR.scall(SimpleGeographicMap, :jm_getCellTypeAt, [this, JR.lget(f, :cellPosition)])})
    end)
  end


  def jm_getForegroundBasicColor(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.scall(SimpleGeographicMap, :jm_getForegroundBasicColor, [this])})
    end)
  end


  def jm_getBackgroundBasicColor(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.scall(SimpleGeographicMap, :jm_getBackgroundBasicColor, [this])})
    end)
  end
end


