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
# package org.allbinary.graphics

defmodule CellPosition do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: V
  def jstatic_method?(:jm_toStringCellPosition, 1), do: true
  def jstatic_method?(:jm_toStringColRow, 2), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :id, 0)
    JR.put(this, :column, 0)
    JR.put(this, :row, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_column, p_row, p_columns, p_rows) when is_integer(p_column) and is_integer(p_row) and is_integer(p_columns) and is_integer(p_rows) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_column, p_row, p_columns, p_rows)
    this
  end

  def jinit(this, p_column, p_row, p_columns, p_rows) when is_integer(p_column) and is_integer(p_row) and is_integer(p_columns) and is_integer(p_rows) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      V.jinit(this)
      jinitfields(this)
        JR.put(this, :column, p_column)
        JR.put(this, :row, p_row)
        JR.put(this, :id, JR.int32((JR.int32(p_row * p_columns)) + p_column))
    end)
  end


  def jm_getColumn(this) do
    _ = this
    JR.get(this, :column)
  end


  def jm_getRow(this) do
    _ = this
    JR.get(this, :row)
  end


  def jm_toString(this) do
    _ = this
    CellPosition.jm_toStringColRow(JR.call(this, :jm_getColumn, []), JR.call(this, :jm_getRow, []))
  end


  def jm_toStringCellPosition(p_basicGeographicMapCellPosition) do
    CellPosition.jm_toStringColRow(JR.call(p_basicGeographicMapCellPosition, :jm_getColumn, []), JR.call(p_basicGeographicMapCellPosition, :jm_getRow, []))
  end


  def jm_toStringColRow(p_i_column, p_i_row) when is_integer(p_i_column) and is_integer(p_i_row) do
    JR.method(fn ->
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        l_commonSeps = CommonSeps.jm_getInstance()
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :PARENTHESIS_OPEN)])
        JR.call(l_stringBuffer, :jm_appendint, [p_i_column])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :COMMA)])
        JR.call(l_stringBuffer, :jm_appendint, [p_i_row])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :PARENTHESIS_CLOSE)])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end

  def jm_toStringColRow(a1, a2), do: JR.scall(V, :jm_toStringColRow, [a1, a2])


  def jm_getId(this) do
    _ = this
    JR.get(this, :id)
  end
end


