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
# package org.allbinary.graphics.draw

defmodule CanvasDrawLineString do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [UpdateMyFontInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(_), do: nil

def jstatic_NULL_CANVAS_DRAW_LINE_STRING(), do: JR.static_get(__MODULE__, :NULL_CANVAS_DRAW_LINE_STRING, fn -> nil end)
  def jstatic_set_NULL_CANVAS_DRAW_LINE_STRING(value), do: JR.static_put(__MODULE__, :NULL_CANVAS_DRAW_LINE_STRING, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_CANVAS_DRAW_LINE_STRING, fn -> jstatic_set_NULL_CANVAS_DRAW_LINE_STRING(CanvasDrawLineString.jnew(0, 0)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :drawStringUtil, nil)
    JR.put(this, :myFontProcessor, nil)
    JR.put(this, :x, 0)
    JR.put(this, :y, 0)
    JR.put(this, :fontHeight, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :drawStringUtil, DrawStringUtil.jm_getInstance())
        JR.rput(this, :myFontProcessor, UpdateMyFontProcessor.jnew(this))
        
        
        JR.put(this, :fontHeight, 0)
    nil
  end


  def jnew(p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_x, p_y)
    this
  end

  def jinit(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :x, p_x)
        JR.put(this, :y, p_y)
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_font = JR.call(p_graphics, :jm_getFont, [])
        JR.put(this, :fontHeight, JR.call(l_font, :jm_getHeight, []))
        JR.rput(this, :myFontProcessor, MyFontProcessor.jm_getInstance())
    end)
  end


  def jm_paint(this, p_graphics, p_string, p_line) when (is_binary(p_string) or is_nil(p_string)) and is_integer(p_line) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :myFontProcessor), :jm_process, [p_graphics])
        JR.call(JR.get(this, :drawStringUtil), :jm_drawCenterString, [p_graphics, p_string, 0, JR.string_length(p_string), JR.get(this, :x), JR.int32(JR.get(this, :y) + (JR.int32(p_line * JR.get(this, :fontHeight))))])
    end)
  end
end


