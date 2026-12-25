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
# package org.allbinary.game.terrain

defmodule TerrainEvent do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AllBinaryEventObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setBasicTerrainInfo), do: BasicTerrainInfo
  def jparam_type(:jm_setBasicTerrainInfoForCircularStaticPool), do: BasicTerrainInfo
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :basicTerrainInfo, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :basicTerrainInfo, BasicTerrainInfo.jstatic_NULL_BASIC_TERRAIN_INFO())
    nil
  end


  def jnew(p_basicTerrainInfo) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_basicTerrainInfo)
    this
  end

  def jinit(this, p_basicTerrainInfo) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AllBinaryEventObject.jinit(this, p_basicTerrainInfo)
        TerrainEvent.jinitfields(this)
        JR.call(this, :jm_setBasicTerrainInfo, [JR.get(this, :basicTerrainInfo)])
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["TerrainEvent: \n"])
        JR.call(l_stringBuffer, :jm_append, ["LayerInterface: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :basicTerrainInfo), :jm_toString, [])])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_getBasicTerrainInfo(this) do
    _ = this
    JR.get(this, :basicTerrainInfo)
  end


  def jm_setBasicTerrainInfo(this, p_basicTerrainInfo) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :basicTerrainInfo, p_basicTerrainInfo)
    end)
  end


  def jm_setBasicTerrainInfoForCircularStaticPool(this, p_basicTerrainInfo) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :basicTerrainInfo, p_basicTerrainInfo)
    end)
  end
end


