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

defmodule TileLayerPositionIntoViewPosition do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: ViewPosition
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setTiledLayer), do: AllBinaryTiledLayer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :tiledLayer, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :tiledLayer, NullLayer.jm_getInstance())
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
        TileLayerPositionIntoViewPosition.jinitfields(this)
    end)
  end


  def jm_getX(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, (JR.scall(ViewPosition, :jm_getX, [this]) - JR.call(JR.get(this, :tiledLayer), :jm_getXP, []))})
    end)
  end


  def jm_getY(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, (JR.scall(ViewPosition, :jm_getY, [this]) - JR.call(JR.get(this, :tiledLayer), :jm_getYP, []))})
    end)
  end


  def jm_getZ(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, (JR.scall(ViewPosition, :jm_getZ, [this]) - JR.call(JR.get(this, :tiledLayer), :jm_getZP, []))})
    end)
  end


  def jm_setTiledLayer(this, p_tiledLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :tiledLayer, p_tiledLayer)
        JR.put(this, :tiledLayer, JR.lget(f, :tiledLayer))
    end)
  end
end


