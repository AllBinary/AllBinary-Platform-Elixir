# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer.geological.resources

defmodule GeologicalGeographicMapCellPosition do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: GeographicMapCellPosition
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :geologicalResource, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_column, p_row, p_columns, p_rows, p_width, p_height, p_geologicalResource) when is_integer(p_column) and is_integer(p_row) and is_integer(p_columns) and is_integer(p_rows) and is_integer(p_width) and is_integer(p_height) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_column, p_row, p_columns, p_rows, p_width, p_height, p_geologicalResource)
    this
  end

  def jinit(this, p_column, p_row, p_columns, p_rows, p_width, p_height, p_geologicalResource) when is_integer(p_column) and is_integer(p_row) and is_integer(p_columns) and is_integer(p_rows) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :column, p_column)
      JR.lset(f, :row, p_row)
      JR.lset(f, :columns, p_columns)
      JR.lset(f, :rows, p_rows)
      JR.lset(f, :width, p_width)
      JR.lset(f, :height, p_height)
      JR.lset(f, :geologicalResource, p_geologicalResource)
        GeographicMapCellPosition.jinit(this, JR.lget(f, :column), JR.lget(f, :row), JR.lget(f, :columns), JR.lget(f, :rows), JR.lget(f, :width), JR.lget(f, :height))
        GeologicalGeographicMapCellPosition.jinitfields(this)
        JR.put(this, :geologicalResource, JR.lget(f, :geologicalResource))
    end)
  end


  def jm_getGeologicalResource(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :geologicalResource)})
    end)
  end
end


