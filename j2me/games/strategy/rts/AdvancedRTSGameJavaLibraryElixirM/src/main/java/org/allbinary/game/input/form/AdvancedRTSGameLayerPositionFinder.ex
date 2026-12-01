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
# package org.allbinary.game.input.form

defmodule AdvancedRTSGameLayerPositionFinder do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jinterfaces(), do: [LayerPositionFinderInterface]
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getLayerInterface), do: GeographicMapCellPosition
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> AdvancedRTSGameLayerPositionFinder.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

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


  def jm_getInstance() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, AdvancedRTSGameLayerPositionFinder.jstatic_instance()})
    end)
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_getLayerInterface(this, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
        JR.lset(f, :layerInterface, JR.call(DropCellPositionHistory.jm_getInstance(), :jm_getLayerInterface, [JR.lget(f, :geographicMapCellPosition)]))
        if (JR.lget(f, :layerInterface) == AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER()) do
            JR.lset(f, :layerInterface, JR.call(WaypointCellPositionHistory.jm_getInstance(), :jm_getLayerInterface, [JR.lget(f, :geographicMapCellPosition)]))
        end
        throw({:jreturn, JR.lget(f, :layerInterface)})
    end)
  end
end


