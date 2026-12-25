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

  def jrc(), do: 1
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
        CellPosition.jinit(this, p_column, p_row, p_columns, p_rows)
        GeographicMapCellPosition.jinitfields(this)
        l_x = JR.int32(JR.call(this, :jm_getColumn, []) * p_width)
        l_y = JR.int32(JR.call(this, :jm_getRow, []) * p_height)
        l_pointFactory = PointFactory.jm_getInstance()
        JR.rput(this, :point, JR.call(l_pointFactory, :jm_createXY, [l_x, l_y]))
        JR.rput(this, :midPoint, JR.call(l_pointFactory, :jm_createXY, [JR.int32(l_x + (Bitwise.bsr(p_width, 1))), JR.int32(l_y + (Bitwise.bsr(p_height, 1)))]))
    end)
  end


  def jm_getPoint(this) do
    _ = this
    JR.get(this, :point)
  end


  def jm_getMidPoint(this) do
    _ = this
    JR.get(this, :midPoint)
  end


  def jm_setMidPoint(this, p_midPoint) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :midPoint, p_midPoint)
    end)
  end
end


