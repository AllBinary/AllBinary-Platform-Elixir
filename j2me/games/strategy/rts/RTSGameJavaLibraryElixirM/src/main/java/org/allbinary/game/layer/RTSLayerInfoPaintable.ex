# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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

defmodule RTSLayerInfoPaintable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: InitUpdatePaintable
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_updateRTSLayerInfoInit), do: InitUpdatePaintable
  def jparam_type(:jm_updateRTSLayerInfoSelection), do: SelectionHudPaintable
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :initUpdatePaintable, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :initUpdatePaintable, NullInitUpdatePaintable.jm_getInstance())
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
      InitUpdatePaintable.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :initUpdatePaintable), :jm_update, [])
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :initUpdatePaintable), :jm_paint, [p_graphics])
    end)
  end


  def jm_updateRTSLayerInfoInit(this, p_hudPaintable) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :initUpdatePaintable, p_hudPaintable)
    end)
  end


  def jm_updateRTSLayerInfoSelection(this, p_hudPaintable) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_hudPaintable, :jm_updateSelectionInfo, [])
        JR.rput(this, :initUpdatePaintable, p_hudPaintable)
    end)
  end
end


