# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.graphics.font

defmodule MyFontProcessor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_defaultCharWidth, 1), do: true
  def jstatic_method?(:jm_defaultStringWidth, 2), do: true
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_process), do: Graphics
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(MyFontProcessor.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :fontLoaded, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :fontLoaded, false)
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


  def jm_defaultCharWidth(p_font) do
    JR.class_init(__MODULE__)
    JR.call(p_font, :jm_charWidth, [?C])
  end


  def jm_defaultStringWidth(p_font, p_size) when is_integer(p_size) do
    JR.class_init(__MODULE__)
    (MyFontProcessor.jm_defaultCharWidth(p_font) * p_size)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    MyFontProcessor.jstatic_instance()
  end


  def jm_isFontLoaded(this) do
    _ = this
    JR.get(this, :fontLoaded)
  end


  def jm_setFontLoaded(this, p_fontLoaded) when is_boolean(p_fontLoaded) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :fontLoaded, p_fontLoaded)
    end)
  end


  def jm_process(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


