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
# package org.allbinary.image.opengles

defmodule ModifierOpenGLESImageProcessor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: OpenGLESImageProcessor
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instanceC(), do: JR.static_get(__MODULE__, :instanceC, fn -> nil end)
  def jstatic_set_instanceC(value), do: JR.static_put(__MODULE__, :instanceC, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instanceC, fn -> jstatic_set_instanceC(ModifierOpenGLESImageProcessor.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    nil
  end

  def jinit(this) do
    OpenGLESImageProcessor.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    ModifierOpenGLESImageProcessor.jstatic_instanceC()
  end


  def jm_colorMask(this, p_gl, p_red, p_green, p_blue, p_alpha) when is_number(p_red) and is_number(p_green) and is_number(p_blue) and is_number(p_alpha) do
    p_red = JR.f32(p_red)
    p_green = JR.f32(p_green)
    p_blue = JR.f32(p_blue)
    p_alpha = JR.f32(p_alpha)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_gl, :jm_glColor4f, [p_red, p_green, p_blue, p_alpha])
    end)
  end

  def jm_colorMask(this, a1, a2, a3, a4, a5), do: JR.scall(OpenGLESImageProcessor, :jm_colorMask, [this, a1, a2, a3, a4, a5])
end


