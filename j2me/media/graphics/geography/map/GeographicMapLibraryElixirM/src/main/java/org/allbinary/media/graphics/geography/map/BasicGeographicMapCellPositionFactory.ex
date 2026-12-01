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

defmodule BasicGeographicMapCellPositionFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_visit), do: GeographicMapCellPositionFactoryInitVisitorInterface
  def jparam_type(:jm_getInstance), do: GeographicMapCellPosition
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :geographicMapCellPositionArray, nil)
    JR.put(this, :geographicMapInterface, nil)
    JR.put(this, :geographicMapCellPositionFactoryInterface, nil)
    JR.put(this, :columns, 0)
    JR.put(this, :rows, 0)
    JR.put(this, :tiledLayer, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
        
        
        
    nil
  end


  def jnew(p_geographicMapInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_geographicMapInterface)
    this
  end

  def jinit(this, p_geographicMapInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :geographicMapInterface, JR.lget(f, :geographicMapInterface))
        JR.put(this, :geographicMapCellPositionFactoryInterface, JR.call(JR.get(this, :geographicMapInterface), :jm_getGeographicMapCellPositionFactoryInterface, []))
        JR.put(this, :tiledLayer, JR.call(JR.get(this, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []))
        JR.put(this, :columns, JR.call(JR.get(this, :tiledLayer), :jm_getColumns, []))
        JR.put(this, :rows, JR.call(JR.get(this, :tiledLayer), :jm_getRows, []))
        JR.put(this, :geographicMapCellPositionArray, JR.anew_of(JR.get(this, :rows), fn -> JR.anew(JR.get(this, :columns), nil) end))
        JR.call(this, :jm_init, [])
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :tiledLayer, JR.get(this, :tiledLayer))
        JR.lset(f, :columns, JR.call(this, :jm_getColumns, []))
        JR.lset(f, :rows, JR.call(this, :jm_getRows, []))
        JR.lset(f, :width, JR.call(JR.lget(f, :tiledLayer), :jm_getCellWidth, []))
        JR.lset(f, :height, JR.call(JR.lget(f, :tiledLayer), :jm_getCellHeight, []))
        JR.lset(f, :column, 0)
        JR.jfor(fn -> (JR.lget(f, :column) < JR.lget(f, :columns)) end, fn -> JR.lpostinc(f, :column, 1) end, fn ->
            JR.lset(f, :row, 0)
            JR.jfor(fn -> (JR.lget(f, :row) < JR.lget(f, :rows)) end, fn -> JR.lpostinc(f, :row, 1) end, fn ->
                JR.call(this, :jm_createInstance, [JR.lget(f, :column), JR.lget(f, :row), JR.lget(f, :width), JR.lget(f, :height)])
            end)
        end)
    end)
  end


  def jm_visit(this, p_geographicMapCelPositionFactoryInitVisitorInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapCelPositionFactoryInitVisitorInterface, p_geographicMapCelPositionFactoryInitVisitorInterface)
        JR.lset(f, :tiledLayer, JR.get(this, :tiledLayer))
        JR.lset(f, :columns, JR.call(this, :jm_getColumns, []))
        JR.lset(f, :rows, JR.call(this, :jm_getRows, []))
        try do
            JR.lset(f, :cellPosition, nil)
            JR.lset(f, :column, 0)
            JR.jfor(fn -> (JR.lget(f, :column) < JR.lget(f, :columns)) end, fn -> JR.lpostinc(f, :column, 1) end, fn ->
                JR.lset(f, :row, 0)
                JR.jfor(fn -> (JR.lget(f, :row) < JR.lget(f, :rows)) end, fn -> JR.lpostinc(f, :row, 1) end, fn ->
                    JR.lset(f, :cellPosition, JR.call(this, :jm_getAt, [JR.lget(f, :column), JR.lget(f, :row)]))
                    JR.call(JR.lget(f, :geographicMapCelPositionFactoryInitVisitorInterface), :jm_visit, [JR.lget(f, :tiledLayer), JR.lget(f, :cellPosition)])
                end)
            end)
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            JR.lset(f, :commonSeps, CommonSeps.jm_getInstance())
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(JR.lget(f, :commonSeps), :BRACKET_OPEN)]), :jm_appendint, [JR.lget(f, :rows)]), :jm_append, [JR.get(JR.lget(f, :commonSeps), :BRACKET_CLOSE)]), :jm_append, [JR.get(JR.lget(f, :commonSeps), :BRACKET_OPEN)]), :jm_appendint, [JR.lget(f, :columns)]), :jm_append, [JR.get(JR.lget(f, :commonSeps), :BRACKET_CLOSE)]), :jm_toString, []), this, "visit", JR.lget(f, :e)])
            throw({:jexception, JR.lget(f, :e)})
        end
    end)
  end


  def jm_getAt(this, p_i_column, p_i_row) when is_integer(p_i_column) and is_integer(p_i_row) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :i_column, p_i_column)
      JR.lset(f, :i_row, p_i_row)
        throw({:jreturn, JR.aget(JR.aget(JR.get(this, :geographicMapCellPositionArray), JR.lget(f, :i_row)), JR.lget(f, :i_column))})
    end)
  end


  def jm_getInstance(this, p_anotherMapGeographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :anotherMapGeographicMapCellPosition, p_anotherMapGeographicMapCellPosition)
        throw({:jreturn, JR.call(this, :jm_getAt, [JR.call(JR.lget(f, :anotherMapGeographicMapCellPosition), :jm_getColumn, []), JR.call(JR.lget(f, :anotherMapGeographicMapCellPosition), :jm_getRow, [])])})
    end)
  end


  def jm_createInstance(this, p_i_column, p_i_row, p_width, p_height) when is_integer(p_i_column) and is_integer(p_i_row) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :i_column, p_i_column)
      JR.lset(f, :i_row, p_i_row)
      JR.lset(f, :width, p_width)
      JR.lset(f, :height, p_height)
        JR.lset(f, :cellPositionCanBeNull, JR.aget(JR.aget(JR.get(this, :geographicMapCellPositionArray), JR.lget(f, :i_row)), JR.lget(f, :i_column)))
        if (JR.lget(f, :cellPositionCanBeNull) == nil) do
            JR.lset(f, :cellPositionCanBeNull, JR.call(JR.get(this, :geographicMapCellPositionFactoryInterface), :jm_getInstance, [JR.get(this, :geographicMapInterface), JR.lget(f, :i_column), JR.lget(f, :i_row), JR.get(this, :columns), JR.get(this, :rows), JR.lget(f, :width), JR.lget(f, :height)]))
            JR.aset(JR.aget(JR.get(this, :geographicMapCellPositionArray), JR.lget(f, :i_row)), JR.lget(f, :i_column), JR.lget(f, :cellPositionCanBeNull))
        end
        throw({:jreturn, JR.lget(f, :cellPositionCanBeNull)})
    end)
  end


  def jm_getColumns(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :columns)})
    end)
  end


  def jm_getRows(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :rows)})
    end)
  end
end


