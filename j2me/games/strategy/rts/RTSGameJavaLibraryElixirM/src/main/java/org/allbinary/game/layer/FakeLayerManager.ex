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
# Generated Code Do Not Modify
# package org.allbinary.game.layer

defmodule FakeLayerManager do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: AllBinaryGameLayerManager
  def jinterfaces(), do: [GeographicMapCompositeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :geographicMapInterfaceArray, nil)
    JR.put(this, :cachedGeographicMapCellTypes, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :geographicMapInterfaceArray, BasicGeographicMap.jstatic_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY())
        JR.put(this, :cachedGeographicMapCellTypes, GeographicMapCellType.jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY())
    nil
  end


  def jnew(p_gameInfo) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_gameInfo)
    this
  end

  def jinit(this, p_gameInfo) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :gameInfo, p_gameInfo)
        AllBinaryGameLayerManager.jinit(this, JR.get(BasicColorFactory.jm_getInstance(), :BLACK), JR.get(BasicColorFactory.jm_getInstance(), :WHITE), JR.lget(f, :gameInfo))
        FakeLayerManager.jinitfields(this)
    end)
  end


  def jm_getGeographicMapInterface(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :geographicMapInterfaceArray)})
    end)
  end


  def jm_setGeographicMapInterface(this, p_geographicMapInterfaceArray) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterfaceArray, p_geographicMapInterfaceArray)
        JR.put(this, :geographicMapInterfaceArray, JR.lget(f, :geographicMapInterfaceArray))
        JR.put(this, :cachedGeographicMapCellTypes, JR.anew(JR.alength(JR.get(this, :geographicMapInterfaceArray)), nil))
    end)
  end


  def jm_geographicMapCellTypeArray(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :cachedGeographicMapCellTypes)})
    end)
  end
end


