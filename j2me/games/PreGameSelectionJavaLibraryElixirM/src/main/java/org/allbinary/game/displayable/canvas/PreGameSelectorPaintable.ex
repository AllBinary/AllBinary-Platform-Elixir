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
# package org.allbinary.game.displayable.canvas

defmodule PreGameSelectorPaintable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: InitUpdatePaintable
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :title, nil)
    JR.put(this, :canvasDrawLineString, nil)
    JR.put(this, :preGameScrollSelectionForm, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_title, p_preGameScrollSelectionForm) when (is_binary(p_title) or is_nil(p_title)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_title, p_preGameScrollSelectionForm)
    this
  end

  def jinit(this, p_title, p_preGameScrollSelectionForm) when (is_binary(p_title) or is_nil(p_title)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      InitUpdatePaintable.jinit(this)
      jinitfields(this)
        JR.rput(this, :title, p_title)
        l_displayInfo = DisplayInfoSingleton.jm_getInstance()
        JR.rput(this, :canvasDrawLineString, CanvasDrawLineString.jnew(JR.call(l_displayInfo, :jm_getLastHalfWidth, []), 0))
        JR.rput(this, :preGameScrollSelectionForm, p_preGameScrollSelectionForm)
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_displayInfo = DisplayInfoSingleton.jm_getInstance()
        JR.rput(this, :canvasDrawLineString, CanvasDrawLineString.jnew(JR.call(l_displayInfo, :jm_getLastHalfWidth, []), 0))
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_graphics, :jm_setColor, [JR.call(JR.get(BasicColorFactory.jm_getInstance(), :WHITE), :jm_intValue, [])])
        JR.call(JR.get(this, :canvasDrawLineString), :jm_paint, [p_graphics, JR.get(this, :title), 0])
        JR.call(JR.call(this, :jm_getPreGameSelectionForm, []), :jm_paint, [p_graphics])
    end)
  end


  def jm_getPreGameSelectionForm(this) do
    _ = this
    JR.get(this, :preGameScrollSelectionForm)
  end
end


