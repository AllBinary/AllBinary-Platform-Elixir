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

defmodule KeyValueDrawString do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jinterfaces(), do: [UpdateMyFontInterface]
  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(:jm_update), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :myFontProcessor, nil)
    JR.put(this, :LABEL, nil)
    JR.put(this, :labelX, 0)
    JR.put(this, :valueX, 0)
    JR.put(this, :value, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :myFontProcessor, UpdateMyFontProcessor.jnew(this))
        
        
        
        JR.put(this, :value, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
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
      JR.lset(f, :label, p_label)
      JR.lset(f, :x, p_x)
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :LABEL, JR.lget(f, :label))
        JR.put(this, :labelX, JR.lget(f, :x))
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
        JR.lset(f, :labelWidth, (JR.call(JR.call(JR.lget(f, :graphics), :jm_getFont, []), :jm_stringWidth, [JR.get(this, :LABEL)]) - byte_size(JR.get(this, :LABEL))))
        JR.put(this, :valueX, JR.int32(JR.lget(f, :labelWidth) + JR.get(this, :labelX)))
        JR.put(this, :myFontProcessor, MyFontProcessor.jm_getInstance())
    end)
  end


  def jm_paint(this, p_graphics, p_y) when is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
      JR.lset(f, :y, p_y)
        JR.call(JR.get(this, :myFontProcessor), :jm_process, [JR.lget(f, :graphics)])
        JR.call(JR.lget(f, :graphics), :jm_drawString, [JR.get(this, :LABEL), JR.get(this, :labelX), JR.lget(f, :y), 0])
        JR.call(JR.lget(f, :graphics), :jm_drawString, [JR.get(this, :value), JR.get(this, :valueX), JR.lget(f, :y), 0])
    end)
  end


  def jm_update(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :value, p_value)
        JR.put(this, :value, JR.lget(f, :value))
    end)
  end
end


