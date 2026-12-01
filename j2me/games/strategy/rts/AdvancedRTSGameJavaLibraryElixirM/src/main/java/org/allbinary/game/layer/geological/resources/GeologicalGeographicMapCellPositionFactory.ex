# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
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

defmodule GeologicalGeographicMapCellPositionFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jinterfaces(), do: [GeographicMapCellPositionFactoryInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :resourcePerMapCellType, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_resourcePerMapCellType) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_resourcePerMapCellType)
    this
  end

  def jinit(this, p_resourcePerMapCellType) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :resourcePerMapCellType, p_resourcePerMapCellType)
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :resourcePerMapCellType, JR.lget(f, :resourcePerMapCellType))
    end)
  end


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
        JR.lset(f, :tiledLayer, JR.call(JR.lget(f, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []))
        JR.lset(f, :resources, JR.add(JR.aget(JR.get(this, :resourcePerMapCellType), JR.call(JR.lget(f, :tiledLayer), :jm_getCell, [JR.lget(f, :i_column), JR.lget(f, :i_row)])), JR.call(MyRandomFactory.jm_getInstance(), :jm_getAbsoluteNextInt, [1000])))
        throw({:jreturn, GeologicalGeographicMapCellPosition.jnew(JR.lget(f, :i_column), JR.lget(f, :i_row), JR.lget(f, :columns), JR.lget(f, :rows), JR.lget(f, :width), JR.lget(f, :height), GeologicalResource.jnew(JR.lget(f, :resources)))})
    end)
  end
end


