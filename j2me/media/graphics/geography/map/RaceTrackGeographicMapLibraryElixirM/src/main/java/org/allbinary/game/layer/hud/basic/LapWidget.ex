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
# package org.allbinary.game.layer.hud.basic

defmodule LapWidget do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicHud
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_update), do: LapInfo
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :LAP_STR, nil)
    JR.put(this, :OF_STR, nil)
    JR.put(this, :string, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :LAP_STR, "Lap ")
        JR.rput(this, :OF_STR, " of ")
        JR.rput(this, :string, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
    nil
  end


  def jnew(p_location, p_direction, p_basicColor) when is_integer(p_location) and is_integer(p_direction) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_location, p_direction, p_basicColor)
    this
  end

  def jinit(this, p_location, p_direction, p_basicColor) when is_integer(p_location) and is_integer(p_direction) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicHud.jinit(this, p_location, p_direction, 2, p_basicColor)
        LapWidget.jinitfields(this)
        JR.rput(this, :updateMaxHeight, 15)
        JR.rput(this, :updateMaxWidth, 40)
    end)
  end


  def jm_update(this, p_lapInfo) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :LAP_STR)])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(p_lapInfo, :jm_getCurrentLap, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :OF_STR)])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(p_lapInfo, :jm_getTotalLaps, [])])
        JR.rput(this, :string, JR.call(l_stringBuffer, :jm_toString, []))
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(BasicHud, :jm_paintString, [this, p_graphics, JR.get(this, :string)])
    end)
  end
end


