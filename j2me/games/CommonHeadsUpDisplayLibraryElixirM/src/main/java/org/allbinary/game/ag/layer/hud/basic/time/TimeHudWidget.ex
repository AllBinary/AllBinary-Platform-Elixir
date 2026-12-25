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
# package org.allbinary.game.ag.layer.hud.basic.time

defmodule TimeHudWidget do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicHud
  def jstatic_method?(:jm_getInstance, 4), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :TIME_STRING, nil)
    JR.put(this, :TIME_CHAR_ARRAY, nil)
    JR.put(this, :offset, 0)
    JR.put(this, :string, nil)
    JR.put(this, :totalDigits, 0)
    JR.put(this, :timer, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :TIME_STRING, "Time ")
        JR.rput(this, :TIME_CHAR_ARRAY, JR.afrom([?T, ?i, ?m, ?e, ?\s]))
        
        JR.rput(this, :string, JR.get(PrimitiveLongSingleton.jm_getInstance(), :ZERO))
        JR.put(this, :totalDigits, 1)
        
    nil
  end


  def jm_getInstance(p_location, p_direction, p_basicColor, p_timer) when is_integer(p_location) and is_integer(p_direction) do
    TimeHudWidget.jnew(p_location, p_direction, 2, p_basicColor, p_timer)
  end

  def jm_getInstance(a1, a2, a3, a4), do: JR.scall(BasicHud, :jm_getInstance, [a1, a2, a3, a4])


  def jnew(p_location, p_direction, p_bufferZone, p_basicColor, p_timer) when is_integer(p_location) and is_integer(p_direction) and is_integer(p_bufferZone) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_location, p_direction, p_bufferZone, p_basicColor, p_timer)
    this
  end

  def jinit(this, p_location, p_direction, p_bufferZone, p_basicColor, p_timer) when is_integer(p_location) and is_integer(p_direction) and is_integer(p_bufferZone) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicHud.jinit(this, p_location, p_direction, p_bufferZone, p_basicColor)
        TimeHudWidget.jinitfields(this)
        JR.rput(this, :timer, p_timer)
        __MODULE__.jm_set(this)
        JR.rput(this, :updateMaxHeight, 14)
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_font = JR.call(p_graphics, :jm_getFont, [])
        JR.rput(this, :updateMaxWidth, JR.int32(JR.call(l_font, :jm_getSize, []) * 5))
        JR.put(this, :offset, JR.int32(JR.call(l_font, :jm_stringWidth, [JR.get(this, :TIME_STRING)]) + MyFontProcessor.jm_defaultStringWidth(l_font, 3)))
        JR.scall(BasicHud, :jm_updateMeasurement, [this, p_graphics])
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :timer), :jm_update, [])
        __MODULE__.jm_set(this)
    end)
  end


  def jm_set(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :string, JR.call(JR.get(this, :timer), :jm_getTimeChars, []))
        JR.put(this, :totalDigits, JR.call(JR.get(this, :timer), :jm_getCurrentTotalDigits, []))
    end)
  end


  def jm_getTimer(this) do
    _ = this
    JR.get(this, :timer)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(BasicHud, :jm_paintDX, [this, p_graphics, JR.get(this, :TIME_CHAR_ARRAY), 0, JR.alength(JR.get(this, :TIME_CHAR_ARRAY)), JR.get(this, :string), 0, JR.get(this, :totalDigits), JR.get(this, :offset)])
    end)
  end
end


