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
# package org.allbinary.layer.event

defmodule LayerManagerEventListenerInterface do
  def jsuper(), do: JObject
  def jinterfaces(), do: [EventListenerInterface]


  def jm_onCreateLayerManagerEvent(this, p_layerManagerEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :layerManagerEvent, p_layerManagerEvent)
      throw({:jexception, JR.exception("AbstractMethodError", "onCreateLayerManagerEvent")})
    end)
  end


  def jm_onDeleteLayerManagerEvent(this, p_layerManagerEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :layerManagerEvent, p_layerManagerEvent)
      throw({:jexception, JR.exception("AbstractMethodError", "onDeleteLayerManagerEvent")})
    end)
  end
end


