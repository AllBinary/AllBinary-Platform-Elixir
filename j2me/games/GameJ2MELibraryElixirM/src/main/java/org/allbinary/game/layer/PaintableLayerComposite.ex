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
# package org.allbinary.game.layer

defmodule PaintableLayerComposite do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: Paintable
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_paintThreed), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :paintableArray, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_paintableArray) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_paintableArray)
    this
  end

  def jinit(this, p_paintableArray) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :paintableArray, p_paintableArray)
      Paintable.jinit(this)
      jinitfields(this)
        JR.put(this, :paintableArray, JR.lget(f, :paintableArray))
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
        JR.lset(f, :index, JR.alength(JR.get(this, :paintableArray)))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1) >= 0) end, fn -> nil end, fn ->
            JR.call(JR.aget(JR.get(this, :paintableArray), JR.lget(f, :index)), :jm_paint, [JR.lget(f, :graphics)])
        end)
    end)
  end


  def jm_paintThreed(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
        JR.lset(f, :paintableInterface, nil)
        JR.lset(f, :index, JR.alength(JR.get(this, :paintableArray)))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1) >= 0) end, fn -> nil end, fn ->
            JR.lset(f, :paintableInterface, JR.aget(JR.get(this, :paintableArray), JR.lget(f, :index)))
            JR.call(JR.lget(f, :paintableInterface), :jm_paintThreed, [JR.lget(f, :graphics)])
        end)
    end)
  end
end


