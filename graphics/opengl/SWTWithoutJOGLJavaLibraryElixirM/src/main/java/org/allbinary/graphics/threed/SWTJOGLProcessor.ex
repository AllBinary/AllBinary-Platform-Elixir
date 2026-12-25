# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.graphics.threed

#SWTWithoutJOGL
defmodule SWTJOGLProcessor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [J.Runnable]
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setRenderer), do: JObject
  def jparam_type(:jm_onSurfaceChangedForEvent), do: JObject
  def jparam_type(:jm_addListeners), do: MIDlet
  def jparam_type(:jm_setRatioProcessor), do: RatioProcessor
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(SWTJOGLProcessor.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :glHolder, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :glHolder, SWTJOGLProcessor_Anon_glHolder_1.jnew())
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
    SWTJOGLProcessor.jstatic_instance()
  end


  def jm_init(this, p_display, p_comp) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_isHolderCreated(this) do
    _ = this
    JR.get(JR.get(this, :glHolder), :isCreated)
  end


  def jm_setRenderer(this, p_renderer) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_isJOGL(this) do
    _ = this
    false
  end


  def jm_createSurface(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_onSurfaceCreated(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_onSurfaceChangedForEvent(this, p_event) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_onSurfaceChanged(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_onSurfaceChangedWH(this, p_width, p_height) when is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_addListener(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_addListeners(this, p_midlet) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_run(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_setCustom(this, p_width, p_height, p_ratio) when is_integer(p_width) and is_integer(p_height) and is_number(p_ratio) do
    p_ratio = JR.f32(p_ratio)
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_setRatioProcessor(this, p_ratioProcessor) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_charWidth(this, p_font, p_ch) when is_integer(p_ch) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_charsWidth(this, p_font, p_ch, p_offset, p_length) when is_integer(p_offset) and is_integer(p_length) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_stringWidth(this, p_font, p_str) when (is_binary(p_str) or is_nil(p_str)) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_substringWidth(this, p_font, p_str, p_offset, p_len) when (is_binary(p_str) or is_nil(p_str)) and is_integer(p_offset) and is_integer(p_len) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end
end


