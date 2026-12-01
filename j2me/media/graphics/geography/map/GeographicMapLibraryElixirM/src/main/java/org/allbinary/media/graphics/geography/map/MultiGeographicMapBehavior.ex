# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

defmodule MultiGeographicMapBehavior do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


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


  def jm_getCellTypeAt(this, p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterfaceArray, p_geographicMapInterfaceArray)
      JR.lset(f, :geographicMapCellTypeArray, p_geographicMapCellTypeArray)
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
        JR.lset(f, :size, JR.alength(JR.lget(f, :geographicMapInterfaceArray)))
        JR.lset(f, :cellType, GeographicMapCellType.jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE())
        JR.lset(f, :index, JR.lget(f, :size))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1) >= 0) end, fn -> nil end, fn ->
            JR.lset(f, :cellType, JR.call(JR.aget(JR.lget(f, :geographicMapInterfaceArray), JR.lget(f, :index)), :jm_getCellTypeAt, [JR.lget(f, :geographicMapCellPosition)]))
            JR.aset(JR.lget(f, :geographicMapCellTypeArray), JR.lget(f, :index), JR.lget(f, :cellType))
        end)
        throw({:jreturn, JR.lget(f, :geographicMapCellTypeArray)})
    end)
  end
end


