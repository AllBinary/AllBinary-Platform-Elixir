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
# package org.allbinary.graphics.color

defmodule BasicColorFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(BasicColorFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :NULL_COLOR, nil)
    JR.put(this, :TAN, nil)
    JR.put(this, :SKIN_PINK, nil)
    JR.put(this, :RED, nil)
    JR.put(this, :LIGHT_RED, nil)
    JR.put(this, :DARK_GREEN, nil)
    JR.put(this, :GREEN, nil)
    JR.put(this, :LIGHT_GREEN, nil)
    JR.put(this, :PURPLE, nil)
    JR.put(this, :BLUE, nil)
    JR.put(this, :LIGHT_BLUE, nil)
    JR.put(this, :VERY_LIGHT_BLUE, nil)
    JR.put(this, :PUCE, nil)
    JR.put(this, :AQUA, nil)
    JR.put(this, :YELLOW, nil)
    JR.put(this, :PINK, nil)
    JR.put(this, :BLACK, nil)
    JR.put(this, :GREY, nil)
    JR.put(this, :LIGHT_GREY, nil)
    JR.put(this, :DARK_GREY, nil)
    JR.put(this, :ORANGE, nil)
    JR.put(this, :BROWN, nil)
    JR.put(this, :WHITE, nil)
    JR.put(this, :TRANSPARENT_COLOR, nil)
    JR.put(this, :TRANSPARENT_GREY, nil)
    JR.put(this, :TRANSPARENT_BLACK, nil)
    JR.put(this, :TRANSPARENT_RED, nil)
    JR.put(this, :CLEAR_COLOR, nil)
    JR.put(this, :BORDER_COLOR, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :NULL_COLOR, JR.call(this, :jm_createInstanceARGB, [255, 255, 255, 255, "null color"]))
        JR.rput(this, :TAN, JR.call(this, :jm_createInstance, [JR.int32(0xE9D8B5)]))
        JR.rput(this, :SKIN_PINK, JR.call(this, :jm_createInstance, [JR.int32(0xFDCECE)]))
        JR.rput(this, :RED, JR.call(this, :jm_createInstanceAN, [JR.get(BasicColorUtil.jm_getInstance(), :ALPHA), JR.int32(0xFF0000), "red"]))
        JR.rput(this, :LIGHT_RED, JR.call(this, :jm_createInstanceAN, [JR.get(BasicColorUtil.jm_getInstance(), :ALPHA), JR.int32(0xFFA0A0), "light red"]))
        JR.rput(this, :DARK_GREEN, JR.call(this, :jm_createInstance, [JR.int32(0x00FF00)]))
        JR.rput(this, :GREEN, JR.call(this, :jm_createInstanceAN, [JR.get(BasicColorUtil.jm_getInstance(), :ALPHA), JR.int32(0x00DD00), "green"]))
        JR.rput(this, :LIGHT_GREEN, JR.call(this, :jm_createInstance, [JR.int32(0x007700)]))
        JR.rput(this, :PURPLE, JR.call(this, :jm_createInstanceAN, [JR.get(BasicColorUtil.jm_getInstance(), :ALPHA), JR.int32(0x400040), "purple"]))
        JR.rput(this, :BLUE, JR.call(this, :jm_createInstanceAN, [JR.get(BasicColorUtil.jm_getInstance(), :ALPHA), JR.int32(0x0000FF), "blue"]))
        JR.rput(this, :LIGHT_BLUE, JR.call(this, :jm_createInstance, [JR.int32(0x00aaff)]))
        JR.rput(this, :VERY_LIGHT_BLUE, JR.call(this, :jm_createInstance, [JR.int32(0x000033)]))
        JR.rput(this, :PUCE, JR.call(this, :jm_createInstance, [JR.int32(0xFF00AA)]))
        JR.rput(this, :AQUA, JR.call(this, :jm_createInstance, [JR.int32(0x00FFFF)]))
        JR.rput(this, :YELLOW, JR.call(this, :jm_createInstanceAN, [JR.get(BasicColorUtil.jm_getInstance(), :ALPHA), JR.int32(0xFFFF00), "yellow"]))
        JR.rput(this, :PINK, JR.call(this, :jm_createInstance, [JR.int32(0xFF00FF)]))
        JR.rput(this, :BLACK, JR.call(this, :jm_createInstanceAN, [JR.get(BasicColorUtil.jm_getInstance(), :ALPHA), JR.int32(0x000000), "black"]))
        JR.rput(this, :GREY, JR.call(this, :jm_createInstanceAN, [JR.get(BasicColorUtil.jm_getInstance(), :ALPHA), JR.int32(0xAAAAAA), "grey"]))
        JR.rput(this, :LIGHT_GREY, JR.call(this, :jm_createInstance, [JR.int32(0xC0C0C0)]))
        JR.rput(this, :DARK_GREY, JR.call(this, :jm_createInstance, [JR.int32(0x404040)]))
        JR.rput(this, :ORANGE, JR.call(this, :jm_createInstance, [JR.int32(0xe07718)]))
        JR.rput(this, :BROWN, JR.call(this, :jm_createInstance, [JR.int32(0x956B00)]))
        JR.rput(this, :WHITE, JR.call(this, :jm_createInstance, [JR.int32(0xFFFFFF)]))
        JR.rput(this, :TRANSPARENT_COLOR, JR.call(this, :jm_createInstanceAN, [JR.int32(0x00000000), JR.int32(0x000000), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)]))
        JR.rput(this, :TRANSPARENT_GREY, JR.call(this, :jm_createInstanceAN, [JR.int32(0x52000000), JR.int32(0xECECEC), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)]))
        JR.rput(this, :TRANSPARENT_BLACK, JR.call(this, :jm_createInstanceAN, [JR.int32(0x52000000), JR.int32(0x000000), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)]))
        JR.rput(this, :TRANSPARENT_RED, JR.call(this, :jm_createInstanceAN, [JR.int32(0x52000000), JR.int32(0xFF0000), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)]))
        JR.rput(this, :CLEAR_COLOR, JR.get(this, :BLACK))
        JR.rput(this, :BORDER_COLOR, JR.get(this, :WHITE))
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    BasicColorFactory.jstatic_instance()
  end


  def jm_createInstance(this, p_value) when is_integer(p_value) do
    _ = this
    BasicColor.jnew(JR.get(BasicColorUtil.jm_getInstance(), :ALPHA), p_value, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
  end


  def jm_createInstanceA(this, p_alphaValue, p_value) when is_integer(p_alphaValue) and is_integer(p_value) do
    _ = this
    BasicColor.jnew(p_alphaValue, p_value, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
  end


  def jm_createInstanceAN(this, p_alphaValue, p_value, p_name) when is_integer(p_alphaValue) and is_integer(p_value) and (is_binary(p_name) or is_nil(p_name)) do
    _ = this
    BasicColor.jnew(p_alphaValue, p_value, p_name)
  end


  def jm_createInstanceARGB(this, p_alphaValue, p_r, p_g, p_b, p_name) when is_integer(p_alphaValue) and is_integer(p_r) and is_integer(p_g) and is_integer(p_b) and (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_ALPHA_MASK = JR.int32(0xFF000000)
        throw({:jreturn, BasicColor.jnew(p_alphaValue, JR.int32(JR.int32(JR.int32((Bitwise.band((JR.int32(Bitwise.bsl(p_alphaValue, 24))), l_ALPHA_MASK)) + (Bitwise.band((JR.int32(Bitwise.bsl(p_r, 16))), JR.int32(0x00FF0000)))) + (Bitwise.band((JR.int32(Bitwise.bsl(p_g, 8))), JR.int32(0x0000FF00)))) + (Bitwise.band(p_b, JR.int32(0x000000FF)))), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))})
    end)
  end
end


