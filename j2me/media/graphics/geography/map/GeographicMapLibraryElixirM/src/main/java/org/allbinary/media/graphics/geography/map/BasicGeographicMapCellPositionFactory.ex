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

  def jrc(), do: 1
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
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
        
        
        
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
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :geographicMapInterface, p_geographicMapInterface)
        JR.rput(this, :geographicMapCellPositionFactoryInterface, JR.call(JR.get(this, :geographicMapInterface), :jm_getGeographicMapCellPositionFactoryInterface, []))
        JR.rput(this, :tiledLayer, JR.call(JR.get(this, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []))
        JR.put(this, :columns, JR.call(JR.get(this, :tiledLayer), :jm_getColumns, []))
        JR.put(this, :rows, JR.call(JR.get(this, :tiledLayer), :jm_getRows, []))
        JR.rput(this, :geographicMapCellPositionArray, JR.anew_of(JR.get(this, :rows), fn -> JR.anew(JR.get(this, :columns), nil) end))
        __MODULE__.jm_init(this)
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_tiledLayer = JR.get(this, :tiledLayer)
        l_columns = JR.call(this, :jm_getColumns, [])
        l_rows = JR.call(this, :jm_getRows, [])
        l_width = JR.call(l_tiledLayer, :jm_getCellWidth, [])
        l_height = JR.call(l_tiledLayer, :jm_getCellHeight, [])
        (jloop_n70745 = fn jloop_n70745, l_column ->
          if (l_column < l_columns) do
            (jloop_n70753 = fn jloop_n70753, l_row ->
              if (l_row < l_rows) do
                JR.call(this, :jm_createInstance, [l_column, l_row, l_width, l_height])
                jloop_n70753.(jloop_n70753, JR.int32(l_row + 1))
              end
            end
            jloop_n70753.(jloop_n70753, 0))
            jloop_n70745.(jloop_n70745, JR.int32(l_column + 1))
          end
        end
        jloop_n70745.(jloop_n70745, 0))
    end)
  end


  def jm_visit(this, p_geographicMapCelPositionFactoryInitVisitorInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_tiledLayer = JR.get(this, :tiledLayer)
        l_columns = JR.call(this, :jm_getColumns, [])
        l_rows = JR.call(this, :jm_getRows, [])
        try do
            JR.lset(f, :cellPosition, nil)
            (jloop_n71149 = fn jloop_n71149, l_column ->
              if (l_column < l_columns) do
                (jloop_n71157 = fn jloop_n71157, l_row ->
                  if (l_row < l_rows) do
                    JR.lset(f, :cellPosition, JR.call(this, :jm_getAt, [l_column, l_row]))
                    JR.call(p_geographicMapCelPositionFactoryInitVisitorInterface, :jm_visit, [l_tiledLayer, JR.lget(f, :cellPosition)])
                    jloop_n71157.(jloop_n71157, JR.int32(l_row + 1))
                  end
                end
                jloop_n71157.(jloop_n71157, 0))
                jloop_n71149.(jloop_n71149, JR.int32(l_column + 1))
              end
            end
            jloop_n71149.(jloop_n71149, 0))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonSeps = CommonSeps.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(l_commonSeps, :BRACKET_OPEN)]), :jm_appendint, [l_rows]), :jm_append, [JR.get(l_commonSeps, :BRACKET_CLOSE)]), :jm_append, [JR.get(l_commonSeps, :BRACKET_OPEN)]), :jm_appendint, [l_columns]), :jm_append, [JR.get(l_commonSeps, :BRACKET_CLOSE)]), :jm_toString, []), this, "visit", JR.lget(f, :e)])
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getAt(this, p_i_column, p_i_row) when is_integer(p_i_column) and is_integer(p_i_row) do
    _ = this
    JR.aget(JR.aget(JR.get(this, :geographicMapCellPositionArray), p_i_row), p_i_column)
  end


  def jm_getInstance(this, p_anotherMapGeographicMapCellPosition) do
    _ = this
    JR.call(this, :jm_getAt, [JR.call(p_anotherMapGeographicMapCellPosition, :jm_getColumn, []), JR.call(p_anotherMapGeographicMapCellPosition, :jm_getRow, [])])
  end


  def jm_createInstance(this, p_i_column, p_i_row, p_width, p_height) when is_integer(p_i_column) and is_integer(p_i_row) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :cellPositionCanBeNull, JR.aget(JR.aget(JR.get(this, :geographicMapCellPositionArray), p_i_row), p_i_column))
        if (JR.lget(f, :cellPositionCanBeNull) == nil) do
            JR.lset(f, :cellPositionCanBeNull, JR.call(JR.get(this, :geographicMapCellPositionFactoryInterface), :jm_getInstance, [JR.get(this, :geographicMapInterface), p_i_column, p_i_row, JR.get(this, :columns), JR.get(this, :rows), p_width, p_height]))
            JR.aset(JR.aget(JR.get(this, :geographicMapCellPositionArray), p_i_row), p_i_column, JR.lget(f, :cellPositionCanBeNull))
        end
        throw({:jreturn, JR.lget(f, :cellPositionCanBeNull)})
    end)
  end


  def jm_getColumns(this) do
    _ = this
    JR.get(this, :columns)
  end


  def jm_getRows(this) do
    _ = this
    JR.get(this, :rows)
  end
end


