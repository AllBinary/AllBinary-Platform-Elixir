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

defmodule SimpleGeographicMapCellPositionFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [GeographicMapCellPositionFactoryInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION(), do: JR.static_get(__MODULE__, :NULL_GEOGRAPHIC_MAP_CELL_POSITION, fn -> nil end)
  def jstatic_set_NULL_GEOGRAPHIC_MAP_CELL_POSITION(value), do: JR.static_put(__MODULE__, :NULL_GEOGRAPHIC_MAP_CELL_POSITION, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_GEOGRAPHIC_MAP_CELL_POSITION, fn -> jstatic_set_NULL_GEOGRAPHIC_MAP_CELL_POSITION(GeographicMapCellPosition.jnew(-1, -1, -1, -1, -1, -1)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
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


  def jm_getInstance(this, p_geographicMapInterface, p_i_column, p_i_row, p_columns, p_rows, p_width, p_height) when is_integer(p_i_column) and is_integer(p_i_row) and is_integer(p_columns) and is_integer(p_rows) and is_integer(p_width) and is_integer(p_height) do
    _ = this
    GeographicMapCellPosition.jnew(p_i_column, p_i_row, p_columns, p_rows, p_width, p_height)
  end
end


