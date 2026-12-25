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
# package org.allbinary.game.displayable.canvas

defmodule InGameMenuBehavior do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BaseMenuBehavior
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_initSpecialPaint), do: AllBinaryGameCanvas
  def jparam_type(:jm_initMenu), do: AllBinaryGameCanvas
  def jparam_type(:jm_updateMenu), do: AllBinaryGameCanvas
  def jparam_type(:jm_popupMenu), do: AllBinaryGameCanvas
  def jparam_type(:jm_closeMenu), do: AllBinaryGameCanvas
  def jparam_type(_), do: nil

def jstatic_instanceC(), do: JR.static_get(__MODULE__, :instanceC, fn -> nil end)
  def jstatic_set_instanceC(value), do: JR.static_put(__MODULE__, :instanceC, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instanceC, fn -> jstatic_set_instanceC(InGameMenuBehavior.jnew()) end)
    end)
    nil
  end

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

  def jinit(this) do
    BaseMenuBehavior.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    InGameMenuBehavior.jstatic_instanceC()
  end


  def jm_onDisplayChangeEvent(this, p_allBinaryGameCanvas, p_displayChangeEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_allBinaryGameCanvas, :jm_updateMenuFromEvent, [p_displayChangeEvent])
    end)
  end


  def jm_initSpecialPaint(this, p_allBinaryGameCanvas) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_allBinaryGameCanvas, :jm_setNonBotPaintableP, [GameCanvasNonBotPaintable.jnew(p_allBinaryGameCanvas)])
    end)
  end


  def jm_initMenu(this, p_allBinaryGameCanvas) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_allBinaryGameCanvas, :jm_initMenu2, [])
    end)
  end


  def jm_updateMenu(this, p_allBinaryGameCanvas) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_allBinaryGameCanvas, :jm_initMenu2, [])
    end)
  end


  def jm_popupMenu(this, p_allBinaryGameCanvas) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_allBinaryGameCanvas, :jm_popupMenu2, [])
    end)
  end


  def jm_closeMenu(this, p_allBinaryGameCanvas) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_allBinaryGameCanvas, :jm_closeMenu2, [])
    end)
  end
end


