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

defmodule KeyValueDrawCharArray do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [UpdateMyFontInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :myFontProcessor, nil)
    JR.put(this, :LABEL, nil)
    JR.put(this, :labelX, 0)
    JR.put(this, :valueX, 0)
    JR.put(this, :value, nil)
    JR.put(this, :len, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :myFontProcessor, UpdateMyFontProcessor.jnew(this))
        
        
        
        JR.rput(this, :value, JR.call(CharArrayFactory.jm_getInstance(), :jm_getZeroCharArray, []))
        
    nil
  end


  def jnew(p_label, p_x) when (is_binary(p_label) or is_nil(p_label)) and is_integer(p_x) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_label, p_x)
    this
  end

  def jinit(this, p_label, p_x) when (is_binary(p_label) or is_nil(p_label)) and is_integer(p_x) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :LABEL, p_label)
        JR.put(this, :labelX, p_x)
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_labelWidth = JR.int32(JR.call(JR.call(p_graphics, :jm_getFont, []), :jm_stringWidth, [JR.get(this, :LABEL)]) - JR.string_length(JR.get(this, :LABEL)))
        JR.put(this, :valueX, JR.int32(l_labelWidth + JR.get(this, :labelX)))
        JR.rput(this, :myFontProcessor, MyFontProcessor.jm_getInstance())
    end)
  end


  def jm_paint(this, p_graphics, p_y) when is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :myFontProcessor), :jm_process, [p_graphics])
        JR.call(p_graphics, :jm_drawString, [JR.get(this, :LABEL), JR.get(this, :labelX), p_y, 0])
        JR.call(p_graphics, :jm_drawChars, [JR.get(this, :value), 0, JR.get(this, :len), JR.get(this, :valueX), p_y, 0])
    end)
  end


  def jm_update(this, p_value, p_len) when is_integer(p_len) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :value, p_value)
        JR.put(this, :len, p_len)
    end)
  end
end


