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
# package org.allbinary.game.view

defmodule StaticTileLayerIntoPositionViewPosition do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: ViewPosition
  def jstatic_method?(:jm_setTiledLayer, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_tiledLayer(), do: JR.static_get(__MODULE__, :tiledLayer, fn -> NullLayer.jm_getInstance() end)
  def jstatic_set_tiledLayer(value), do: JR.static_put(__MODULE__, :tiledLayer, value)
def jstatic_layer(), do: JR.static_get(__MODULE__, :layer, fn -> AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER() end)
  def jstatic_set_layer(value), do: JR.static_put(__MODULE__, :layer, value)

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


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        ViewPosition.jinit(this, 0, 0, 0)
        StaticTileLayerIntoPositionViewPosition.jinitfields(this)
    end)
  end


  def jm_getX(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, (JR.scall(ViewPosition, :jm_getX, [this]) - JR.call(StaticTileLayerIntoPositionViewPosition.jstatic_tiledLayer(), :jm_getXP, []))})
    end)
  end


  def jm_getY(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, (JR.scall(ViewPosition, :jm_getY, [this]) - JR.call(StaticTileLayerIntoPositionViewPosition.jstatic_tiledLayer(), :jm_getYP, []))})
    end)
  end


  def jm_getZ(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, (JR.scall(ViewPosition, :jm_getZ, [this]) - JR.call(StaticTileLayerIntoPositionViewPosition.jstatic_tiledLayer(), :jm_getZP, []))})
    end)
  end


  def jm_setTiledLayer(p_tiledLayer) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :tiledLayer, p_tiledLayer)
        StaticTileLayerIntoPositionViewPosition.jstatic_set_tiledLayer(JR.lget(f, :tiledLayer))
    end)
  end
end


