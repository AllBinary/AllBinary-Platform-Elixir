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
# package org.allbinary.input.motion.button

defmodule TouchButtonsPaintable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Paintable
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :foregroundBasicColor, nil)
    JR.put(this, :foregroundColor, 0)
    JR.put(this, :basicSetColorUtil, nil)
    JR.put(this, :touchButtonFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        JR.rput(this, :basicSetColorUtil, BasicColorSetUtil.jm_getInstance())
        JR.rput(this, :touchButtonFactory, TouchButtonFactory.jm_getInstance())
    nil
  end


  def jnew(p_basicColor) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_basicColor)
    this
  end

  def jinit(this, p_basicColor) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      Paintable.jinit(this)
      jinitfields(this)
        JR.rput(this, :foregroundBasicColor, p_basicColor)
        JR.put(this, :foregroundColor, JR.call(p_basicColor, :jm_intValue, []))
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_list = JR.call(JR.get(this, :touchButtonFactory), :jm_getList, [])
        JR.call(JR.get(this, :basicSetColorUtil), :jm_setBasicColorP3, [p_graphics, JR.get(this, :foregroundBasicColor), JR.get(this, :foregroundColor)])
        JR.lset(f, :touchButton, nil)
        JR.lset(f, :index, JR.call(l_list, :jm_size, []))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            JR.lset(f, :touchButton, JR.aget(JR.get(l_list, :objectArray), JR.lget(f, :index)))
            JR.call(JR.lget(f, :touchButton), :jm_paint, [p_graphics])
        end)
        JR.lset(f, :index, JR.call(l_list, :jm_size, []))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            JR.lset(f, :touchButton, JR.aget(JR.get(l_list, :objectArray), JR.lget(f, :index)))
            JR.call(JR.lget(f, :touchButton), :jm_paintHint, [p_graphics])
        end)
    end)
  end
end


