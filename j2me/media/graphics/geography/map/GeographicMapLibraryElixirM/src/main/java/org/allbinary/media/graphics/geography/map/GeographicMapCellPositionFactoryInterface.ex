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

defmodule GeographicMapCellPositionFactoryInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil



  def jm_getInstance(this, p_geographicMapInterface, p_i_column, p_i_row, p_columns, p_rows, p_width, p_height) when is_integer(p_i_column) and is_integer(p_i_row) and is_integer(p_columns) and is_integer(p_rows) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
      JR.lset(f, :i_column, p_i_column)
      JR.lset(f, :i_row, p_i_row)
      JR.lset(f, :columns, p_columns)
      JR.lset(f, :rows, p_rows)
      JR.lset(f, :width, p_width)
      JR.lset(f, :height, p_height)
      throw({:jexception, JR.exception("AbstractMethodError", "getInstance")})
    end)
  end
end


