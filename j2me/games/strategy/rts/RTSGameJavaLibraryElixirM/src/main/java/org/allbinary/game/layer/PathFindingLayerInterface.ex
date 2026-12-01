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
# package org.allbinary.game.layer

defmodule PathFindingLayerInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jinterfaces(), do: [WaypointLayerInterface, GameKeyEventSourceInterface, GroupInterfaceCompositeInterface, DestroyableInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_handleCost), do: PathFindingLayerInterface
  def jparam_type(:jm_setTarget), do: PathFindingLayerInterface
  def jparam_type(_), do: nil



  def jm_getEndGeographicMapCellPositionList(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getEndGeographicMapCellPositionList")})
    end)
  end


  def jm_shouldHandleStartSameAsEnd(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "shouldHandleStartSameAsEnd")})
    end)
  end


  def jm_getGeographicMapCellPositionArea(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getGeographicMapCellPositionArea")})
    end)
  end


  def jm_getHudPaintable(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getHudPaintable")})
    end)
  end


  def jm_handleCost(this, p_ownerLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :ownerLayer, p_ownerLayer)
      throw({:jexception, JR.exception("AbstractMethodError", "handleCost")})
    end)
  end


  def jm_getParentLayer(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getParentLayer")})
    end)
  end


  def jm_getRTSLayer2LogHelper(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getRTSLayer2LogHelper")})
    end)
  end


  def jm_setTarget(this, p_targetGameLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :targetGameLayer, p_targetGameLayer)
      throw({:jexception, JR.exception("AbstractMethodError", "setTarget")})
    end)
  end
end


