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

defmodule GeographicMapCellPosition do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: CellPosition
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setMidPoint), do: GPoint
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :point, nil)
    JR.put(this, :midPoint, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_column, p_row, p_columns, p_rows, p_width, p_height) when is_integer(p_column) and is_integer(p_row) and is_integer(p_columns) and is_integer(p_rows) and is_integer(p_width) and is_integer(p_height) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_column, p_row, p_columns, p_rows, p_width, p_height)
    this
  end

  def jinit(this, p_column, p_row, p_columns, p_rows, p_width, p_height) when is_integer(p_column) and is_integer(p_row) and is_integer(p_columns) and is_integer(p_rows) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :column, p_column)
      JR.lset(f, :row, p_row)
      JR.lset(f, :columns, p_columns)
      JR.lset(f, :rows, p_rows)
      JR.lset(f, :width, p_width)
      JR.lset(f, :height, p_height)
        CellPosition.jinit(this, JR.lget(f, :column), JR.lget(f, :row), JR.lget(f, :columns), JR.lget(f, :rows))
        GeographicMapCellPosition.jinitfields(this)
        JR.lset(f, :x, (JR.call(this, :jm_getColumn, []) * JR.lget(f, :width)))
        JR.lset(f, :y, (JR.call(this, :jm_getRow, []) * JR.lget(f, :height)))
        JR.lset(f, :pointFactory, PointFactory.jm_getInstance())
        JR.put(this, :point, JR.call(JR.lget(f, :pointFactory), :jm_createXY, [JR.lget(f, :x), JR.lget(f, :y)]))
        JR.put(this, :midPoint, JR.call(JR.lget(f, :pointFactory), :jm_createXY, [JR.int32(JR.lget(f, :x) + (Bitwise.bsr(JR.lget(f, :width), 1))), JR.int32(JR.lget(f, :y) + (Bitwise.bsr(JR.lget(f, :height), 1)))]))
    end)
  end


  def jm_getPoint(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :point)})
    end)
  end


  def jm_getMidPoint(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :midPoint)})
    end)
  end


  def jm_setMidPoint(this, p_midPoint) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :midPoint, p_midPoint)
        JR.put(this, :midPoint, JR.lget(f, :midPoint))
    end)
  end
end


