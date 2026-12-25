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
# package org.allbinary.game.paint

defmodule MainGameDemoStatePaintable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Paintable
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :ownershipPaintableInterface, nil)
    JR.put(this, :menuPaintableInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_ownershipPaintableInterface, p_menuPaintableInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_ownershipPaintableInterface, p_menuPaintableInterface)
    this
  end

  def jinit(this, p_ownershipPaintableInterface, p_menuPaintableInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      Paintable.jinit(this)
      jinitfields(this)
        JR.rput(this, :ownershipPaintableInterface, p_ownershipPaintableInterface)
        JR.rput(this, :menuPaintableInterface, p_menuPaintableInterface)
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :menuPaintableInterface), :jm_paint, [p_graphics])
        JR.call(JR.get(this, :ownershipPaintableInterface), :jm_paint, [p_graphics])
    end)
  end


  def jm_getOwnershipPaintableInterface(this) do
    _ = this
    JR.get(this, :ownershipPaintableInterface)
  end


  def jm_getMenuPaintableInterface(this) do
    _ = this
    JR.get(this, :menuPaintableInterface)
  end
end


