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

defmodule RTSLayerEvent do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AllBinaryEventObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setRtsLayer), do: PathFindingLayerInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :rtsLayer, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :rtsLayer, NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER())
    nil
  end


  def jnew(p_rtsLayer) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_rtsLayer)
    this
  end

  def jinit(this, p_rtsLayer) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AllBinaryEventObject.jinit(this, p_rtsLayer)
        RTSLayerEvent.jinitfields(this)
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["RTSLayerEvent: \n"])
        JR.call(l_stringBuffer, :jm_append, ["RTSLayer: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.call(this, :jm_getRtsLayer, []), :jm_toString, [])])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_getRtsLayer(this) do
    _ = this
    JR.get(this, :rtsLayer)
  end


  def jm_setRtsLayer(this, p_rtsLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :rtsLayer, p_rtsLayer)
    end)
  end
end


