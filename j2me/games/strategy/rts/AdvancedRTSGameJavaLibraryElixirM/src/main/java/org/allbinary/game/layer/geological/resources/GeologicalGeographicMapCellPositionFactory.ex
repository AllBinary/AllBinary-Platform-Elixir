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

  def jrc(), do: 1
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
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :resourcePerMapCellType, p_resourcePerMapCellType)
    end)
  end


  def jm_getInstance(this, p_geographicMapInterface, p_i_column, p_i_row, p_columns, p_rows, p_width, p_height) when is_integer(p_i_column) and is_integer(p_i_row) and is_integer(p_columns) and is_integer(p_rows) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_tiledLayer = JR.call(p_geographicMapInterface, :jm_getAllBinaryTiledLayer, [])
        l_resources = JR.int32(JR.aget(JR.get(this, :resourcePerMapCellType), JR.call(l_tiledLayer, :jm_getCell, [p_i_column, p_i_row])) + JR.call(MyRandomFactory.jm_getInstance(), :jm_getAbsoluteNextInt, [1000]))
        throw({:jreturn, GeologicalGeographicMapCellPosition.jnew(p_i_column, p_i_row, p_columns, p_rows, p_width, p_height, GeologicalResource.jnew(l_resources))})
    end)
  end
end


