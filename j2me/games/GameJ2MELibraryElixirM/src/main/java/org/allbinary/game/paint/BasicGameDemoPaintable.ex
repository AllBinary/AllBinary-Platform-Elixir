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

defmodule BasicGameDemoPaintable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: StatePaintable
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_setCurrentStatePaintable), do: Paintable
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :mainDemoStatePaintable, nil)
    JR.put(this, :ownershipPaintable, nil)
    JR.put(this, :helpPaintableInterface, nil)
    JR.put(this, :currentStatePaintable, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        JR.rput(this, :currentStatePaintable, NullPaintable.jm_getInstance())
    nil
  end


  def jnew(p_mainDemoStatePaintable, p_ownershipPaintable, p_helpPaintableInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_mainDemoStatePaintable, p_ownershipPaintable, p_helpPaintableInterface)
    this
  end

  def jinit(this, p_mainDemoStatePaintable, p_ownershipPaintable, p_helpPaintableInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      StatePaintable.jinit(this)
      jinitfields(this)
        JR.rput(this, :mainDemoStatePaintable, p_mainDemoStatePaintable)
        JR.call(this, :jm_setCurrentStatePaintable, [NullPaintable.jm_getInstance()])
        JR.rput(this, :ownershipPaintable, p_ownershipPaintable)
        JR.rput(this, :helpPaintableInterface, p_helpPaintableInterface)
    end)
  end


  def jm_setState(this, p_state) when is_integer(p_state) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_state == 0) do
            JR.call(this, :jm_setCurrentStatePaintable, [JR.call(this, :jm_getMainDemoStatePaintable, [])])
        else
            if (p_state == 1) do
            JR.call(this, :jm_setCurrentStatePaintable, [JR.get(this, :helpPaintableInterface)])
        else
            JR.call(this, :jm_setCurrentStatePaintable, [JR.get(this, :ownershipPaintable)])
        end
        end
    end)
  end

  def jm_setState(this, a1), do: JR.scall(StatePaintable, :jm_setState, [this, a1])


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(this, :jm_getCurrentStatePaintable, []), :jm_paint, [p_graphics])
    end)
  end


  def jm_getHelpPaintableInterface(this) do
    _ = this
    JR.get(this, :helpPaintableInterface)
  end


  def jm_setCurrentStatePaintable(this, p_currentStatePaintable) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :currentStatePaintable, p_currentStatePaintable)
    end)
  end


  def jm_getCurrentStatePaintable(this) do
    _ = this
    JR.get(this, :currentStatePaintable)
  end


  def jm_getMainDemoStatePaintable(this) do
    _ = this
    JR.get(this, :mainDemoStatePaintable)
  end
end


