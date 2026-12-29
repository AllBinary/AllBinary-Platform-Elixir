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

  def jrc(), do: 1
  def jsuper(), do: SimpleGeographicMap
  def jinterfaces(), do: [GeographicMapInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isOnMap), do: GeographicMapCellPosition
  def jparam_type(:jm_getCellTypeAt), do: GeographicMapCellPosition
  def jparam_type(_), do: nil

def jstatic_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY(), do: JR.static_get(__MODULE__, :NULL_BASIC_GEOGRAPHIC_MAP_ARRAY, fn -> nil end)
  def jstatic_set_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY(value), do: JR.static_put(__MODULE__, :NULL_BASIC_GEOGRAPHIC_MAP_ARRAY, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_BASIC_GEOGRAPHIC_MAP_ARRAY, fn -> jstatic_set_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY(JR.anew(0, nil)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :mathUtil, nil)
    JR.put(this, :geographicMapCellPositionFactory, nil)
    JR.put(this, :geographicMapCellPositionFactoryInterface, nil)
    JR.put(this, :geographicMapCellTypeFactory_pBasicGeographicMap, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :mathUtil, MathUtil.jm_getInstance())
        
        
        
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
        SimpleGeographicMap.jinit(this, p_id, p_name, p_cellTypeIdToGeographicMapCellType, p_tiledLayer, p_foregroundBasicColor, p_backgroundBasicColor)
        BasicGeographicMap.jinitfields(this)
        JR.rput(this, :geographicMapCellPositionFactoryInterface, p_geographicMapCellPositionFactoryInterface)
        JR.rput(this, :geographicMapCellPositionFactory, JR.call(p_geographicMapCellPositionBaseFactory, :jm_getInstance, [this]))
        JR.rput(this, :geographicMapCellTypeFactory_pBasicGeographicMap, p_geographicMapCellTypeFactory)
    end)
  end


  def jm_getCellPosition(this, p_direction, p_oldGeographicMapCellPosition) when is_integer(p_direction) do
    JR.method(fn ->
      _ = this
      _ = nil
        jswitch = p_direction
        cond do
            jswitch == 0 ->
                throw({:jreturn, JR.call(JR.get(this, :geographicMapCellPositionFactory), :jm_getAt, [(JR.call(p_oldGeographicMapCellPosition, :jm_getColumn, []) - 1), JR.call(p_oldGeographicMapCellPosition, :jm_getRow, [])])})
            jswitch == 1 ->
                throw({:jreturn, JR.call(JR.get(this, :geographicMapCellPositionFactory), :jm_getAt, [JR.add(JR.call(p_oldGeographicMapCellPosition, :jm_getColumn, []), 1), JR.call(p_oldGeographicMapCellPosition, :jm_getRow, [])])})
            jswitch == 2 ->
                throw({:jreturn, JR.call(JR.get(this, :geographicMapCellPositionFactory), :jm_getAt, [JR.call(p_oldGeographicMapCellPosition, :jm_getColumn, []), (JR.call(p_oldGeographicMapCellPosition, :jm_getRow, []) - 1)])})
            jswitch == 3 ->
                throw({:jreturn, JR.call(JR.get(this, :geographicMapCellPositionFactory), :jm_getAt, [JR.call(p_oldGeographicMapCellPosition, :jm_getColumn, []), JR.add(JR.call(p_oldGeographicMapCellPosition, :jm_getRow, []), 1)])})
            true ->
                throw({:jexception, JR.exception("Exception", "Only Four Directions")})
        end
    end)
  end

  def jm_getCellPosition(this, a1, a2), do: JR.scall(SimpleGeographicMap, :jm_getCellPosition, [this, a1, a2])


  def jm_getCellPositionNoThrow(this, p_direction, p_oldGeographicMapCellPosition) when is_integer(p_direction) do
    JR.method(fn ->
      _ = this
      _ = nil
        jswitch = p_direction
        jstart = cond do
            jswitch == 0 -> 0
            jswitch == 1 -> 1
            jswitch == 2 -> 2
            jswitch == 3 -> 3
            true -> 4
        end
        JR.jswitch(fn ->
            if jstart <= 0 do
                if ((JR.call(p_oldGeographicMapCellPosition, :jm_getColumn, []) - 1) >= 0) do
                    throw({:jreturn, JR.call(JR.get(this, :geographicMapCellPositionFactory), :jm_getAt, [(JR.call(p_oldGeographicMapCellPosition, :jm_getColumn, []) - 1), JR.call(p_oldGeographicMapCellPosition, :jm_getRow, [])])})
                else
                    throw({:jreturn, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()})
                end
            end
            if jstart <= 1 do
                if (JR.add(JR.call(p_oldGeographicMapCellPosition, :jm_getColumn, []), 1) < JR.call(JR.call(this, :jm_getAllBinaryTiledLayer, []), :jm_getColumns, [])) do
                    throw({:jreturn, JR.call(JR.get(this, :geographicMapCellPositionFactory), :jm_getAt, [JR.add(JR.call(p_oldGeographicMapCellPosition, :jm_getColumn, []), 1), JR.call(p_oldGeographicMapCellPosition, :jm_getRow, [])])})
                else
                    throw({:jreturn, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()})
                end
            end
            if jstart <= 2 do
                if ((JR.call(p_oldGeographicMapCellPosition, :jm_getRow, []) - 1) >= 0) do
                    throw({:jreturn, JR.call(JR.get(this, :geographicMapCellPositionFactory), :jm_getAt, [JR.call(p_oldGeographicMapCellPosition, :jm_getColumn, []), (JR.call(p_oldGeographicMapCellPosition, :jm_getRow, []) - 1)])})
                else
                    throw({:jreturn, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()})
                end
            end
            if jstart <= 3 do
                if (JR.add(JR.call(p_oldGeographicMapCellPosition, :jm_getRow, []), 1) < JR.call(JR.call(this, :jm_getAllBinaryTiledLayer, []), :jm_getRows, [])) do
                    throw({:jreturn, JR.call(JR.get(this, :geographicMapCellPositionFactory), :jm_getAt, [JR.call(p_oldGeographicMapCellPosition, :jm_getColumn, []), JR.add(JR.call(p_oldGeographicMapCellPosition, :jm_getRow, []), 1)])})
                else
                    throw({:jreturn, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()})
                end
            end
            if jstart <= 4 do
                throw({:jreturn, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()})
            end
        end)
    end)
  end

  def jm_getCellPositionNoThrow(this, a1, a2), do: JR.scall(SimpleGeographicMap, :jm_getCellPositionNoThrow, [this, a1, a2])


  def jm_isOfFourDirections(this, p_oldGeographicMapCellPosition, p_newGeographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n67956 = fn jloop_n67956, l_index ->
          if (l_index < 4) do
            if (p_newGeographicMapCellPosition == JR.call(this, :jm_getCellPositionNoThrow, [l_index, p_oldGeographicMapCellPosition])) do
                throw({:jreturn, true})
            end
            jloop_n67956.(jloop_n67956, JR.int32(l_index + 1))
          end
        end
        jloop_n67956.(jloop_n67956, 0))
        throw({:jreturn, false})
    end)
  end


  def jm_getCellPositionAtXY(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_allBinaryTiledLayer = JR.call(this, :jm_getAllBinaryTiledLayer, [])
        l_i_column = JR.call(JR.get(this, :mathUtil), :jm_abs, [JR.divide(p_x, JR.call(l_allBinaryTiledLayer, :jm_getCellHeight, []))])
        l_i_row = JR.call(JR.get(this, :mathUtil), :jm_abs, [JR.divide(p_y, JR.call(l_allBinaryTiledLayer, :jm_getCellWidth, []))])
        throw({:jreturn, JR.call(JR.get(this, :geographicMapCellPositionFactory), :jm_getAt, [l_i_column, l_i_row])})
    end)
  end

  def jm_getCellPositionAtXY(this, a1, a2), do: JR.scall(SimpleGeographicMap, :jm_getCellPositionAtXY, [this, a1, a2])


  def jm_getCellPositionAtXYNoThrow(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_allBinaryTiledLayer = JR.call(this, :jm_getAllBinaryTiledLayer, [])
        l_i_column = JR.call(JR.get(this, :mathUtil), :jm_abs, [JR.divide(p_x, JR.call(l_allBinaryTiledLayer, :jm_getCellHeight, []))])
        l_i_row = JR.call(JR.get(this, :mathUtil), :jm_abs, [JR.divide(p_y, JR.call(l_allBinaryTiledLayer, :jm_getCellWidth, []))])
        if ((JR.call(l_allBinaryTiledLayer, :jm_getColumns, []) > l_i_column) && (JR.call(l_allBinaryTiledLayer, :jm_getRows, []) > l_i_row)) do
            try do
                throw({:jreturn, JR.call(JR.get(this, :geographicMapCellPositionFactory), :jm_getAt, [l_i_column, l_i_row])})
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "Exception", J.Exception) ->
                            JR.lset(f, :e, jexception)
                throw({:jreturn, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()})
                        true -> throw({:jexception, jexception})
                    end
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
      _ = nil
        l_allBinaryTiledLayer = JR.call(this, :jm_getAllBinaryTiledLayer, [])
        l_i_column = JR.call(p_geographicMapCellPosition, :jm_getColumn, [])
        l_i_row = JR.call(p_geographicMapCellPosition, :jm_getRow, [])
        if ((JR.call(l_allBinaryTiledLayer, :jm_getColumns, []) > l_i_column) && (JR.call(l_allBinaryTiledLayer, :jm_getRows, []) > l_i_row)) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_getCellPositionAtNoThrow(this, p_x, p_y, p_x2, p_y2, p_geographicMapCellPositionList) when is_integer(p_x) and is_integer(p_y) and is_integer(p_x2) and is_integer(p_y2) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_geographicMapCellPositionList, :jm_clear, [])
        l_allBinaryTiledLayer = JR.call(this, :jm_getAllBinaryTiledLayer, [])
        l_i_columnMin = JR.call(JR.get(this, :mathUtil), :jm_abs, [JR.divide(p_x, JR.call(l_allBinaryTiledLayer, :jm_getCellHeight, []))])
        l_i_rowMin = JR.call(JR.get(this, :mathUtil), :jm_abs, [JR.divide(p_y, JR.call(l_allBinaryTiledLayer, :jm_getCellWidth, []))])
        l_i_columnMax = JR.add(JR.call(JR.get(this, :mathUtil), :jm_abs, [JR.divide(p_x2, JR.call(l_allBinaryTiledLayer, :jm_getCellHeight, []))]), 1)
        l_i_rowMax = JR.add(JR.call(JR.get(this, :mathUtil), :jm_abs, [JR.divide(p_y2, JR.call(l_allBinaryTiledLayer, :jm_getCellWidth, []))]), 1)
        (jloop_n69729 = fn jloop_n69729, l_columnIndex ->
          if (l_columnIndex < l_i_columnMax) do
            (jloop_n69737 = fn jloop_n69737, l_rowIndex ->
              if (l_rowIndex < l_i_rowMax) do
                if ((JR.call(l_allBinaryTiledLayer, :jm_getColumns, []) > l_columnIndex) && (JR.call(l_allBinaryTiledLayer, :jm_getRows, []) > l_rowIndex)) do
                    JR.call(p_geographicMapCellPositionList, :jm_add, [JR.call(JR.get(this, :geographicMapCellPositionFactory), :jm_getAt, [l_columnIndex, l_rowIndex])])
                end
                jloop_n69737.(jloop_n69737, JR.int32(l_rowIndex + 1))
              end
            end
            jloop_n69737.(jloop_n69737, l_i_rowMin))
            jloop_n69729.(jloop_n69729, JR.int32(l_columnIndex + 1))
          end
        end
        jloop_n69729.(jloop_n69729, l_i_columnMin))
        throw({:jreturn, p_geographicMapCellPositionList})
    end)
  end

  def jm_getCellPositionAtNoThrow(this, a1, a2, a3, a4, a5), do: JR.scall(SimpleGeographicMap, :jm_getCellPositionAtNoThrow, [this, a1, a2, a3, a4, a5])


  def jm_getCellPositionsAt(this, p_layer, p_currentCellPositionArray, p_cellPositionArray) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :hasChanged, false)
        l_size = JR.alength(p_cellPositionArray)
        l_size2 = JR.alength(JR.aget(p_cellPositionArray, 0))
        l_xPortion = JR.divide(JR.call(p_layer, :jm_getXP, []), (JR.int32(l_size - 1)))
        l_yPortion = JR.divide(JR.call(p_layer, :jm_getYP, []), (JR.int32(l_size - 1)))
        (jloop_n70451 = fn jloop_n70451, l_index ->
          if (l_index < l_size) do
            (jloop_n70459 = fn jloop_n70459, l_index2 ->
              if (l_index2 < l_size2) do
                l_x = JR.int32(l_xPortion * l_index)
                l_y = JR.int32(l_yPortion * l_index)
                JR.aset(JR.aget(p_cellPositionArray, l_index), l_index2, JR.call(this, :jm_getCellPositionAtXY, [l_x, l_y]))
                if (JR.aget(JR.aget(p_currentCellPositionArray, l_index), l_index2) != JR.aget(JR.aget(p_cellPositionArray, l_index), l_index2)) do
                    JR.lset(f, :hasChanged, true)
                end
                jloop_n70459.(jloop_n70459, JR.int32(l_index2 + 1))
              end
            end
            jloop_n70459.(jloop_n70459, 0))
            jloop_n70451.(jloop_n70451, JR.int32(l_index + 1))
          end
        end
        jloop_n70451.(jloop_n70451, 0))
        throw({:jreturn, JR.lget(f, :hasChanged)})
    end)
  end


  def jm_getCellTypeAtXY(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_cellPosition = JR.call(this, :jm_getCellPositionAtXY, [p_x, p_y])
        throw({:jreturn, JR.call(this, :jm_getCellTypeAt, [l_cellPosition])})
    end)
  end

  def jm_getCellTypeAtXY(this, a1, a2), do: JR.scall(SimpleGeographicMap, :jm_getCellTypeAtXY, [this, a1, a2])


  def jm_getGeographicMapCellPositionFactory(this) do
    _ = this
    JR.get(this, :geographicMapCellPositionFactory)
  end


  def jm_getGeographicMapCellPositionFactoryInterface(this) do
    _ = this
    JR.get(this, :geographicMapCellPositionFactoryInterface)
  end


  def jm_getGeographicMapCellTypeFactory(this) do
    _ = this
    JR.get(this, :geographicMapCellTypeFactory_pBasicGeographicMap)
  end


  def jm_getId(this) do
    _ = this
    JR.scall(SimpleGeographicMap, :jm_getId, [this])
  end


  def jm_getName(this) do
    _ = this
    JR.scall(SimpleGeographicMap, :jm_getName, [this])
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(SimpleGeographicMap, :jm_reset, [this])
    end)
  end


  def jm_getAllBinaryTiledLayer(this) do
    _ = this
    JR.scall(SimpleGeographicMap, :jm_getAllBinaryTiledLayer, [this])
  end


  def jm_getCellTypeFromMapCellTypeInt(this, p_cellTypeId) when is_integer(p_cellTypeId) do
    _ = this
    JR.scall(SimpleGeographicMap, :jm_getCellTypeFromMapCellTypeInt, [this, p_cellTypeId])
  end

  def jm_getCellTypeFromMapCellTypeInt(this, a1), do: JR.scall(SimpleGeographicMap, :jm_getCellTypeFromMapCellTypeInt, [this, a1])


  def jm_getCellTypeAt(this, p_cellPosition) do
    _ = this
    JR.scall(SimpleGeographicMap, :jm_getCellTypeAt, [this, p_cellPosition])
  end


  def jm_getForegroundBasicColor(this) do
    _ = this
    JR.scall(SimpleGeographicMap, :jm_getForegroundBasicColor, [this])
  end


  def jm_getBackgroundBasicColor(this) do
    _ = this
    JR.scall(SimpleGeographicMap, :jm_getBackgroundBasicColor, [this])
  end
end


