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

defmodule OpenGLESImageProcessor do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(OpenGLESImageProcessor.jnew()) end)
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
    OpenGLESImageProcessor.jstatic_instance()
  end


  def jm_translate(this, p_gl, p_translateX, p_translateY) when is_number(p_translateX) and is_number(p_translateY) do
    p_translateX = JR.f32(p_translateX)
    p_translateY = JR.f32(p_translateY)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_gl, :jm_glTranslatef, [p_translateX, p_translateY, 0])
    end)
  end


  def jm_rotate(this, p_gl, p_angle) when is_number(p_angle) do
    p_angle = JR.f32(p_angle)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_gl, :jm_glRotatef, [-p_angle, 0, 0, 1])
    end)
  end


  def jm_scale(this, p_gl, p_scaleX, p_scaleY) when is_number(p_scaleX) and is_number(p_scaleY) do
    p_scaleX = JR.f32(p_scaleX)
    p_scaleY = JR.f32(p_scaleY)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_gl, :jm_glScalef, [p_scaleX, p_scaleY, 1])
    end)
  end


  def jm_colorMask(this, p_gl, p_red, p_green, p_blue, p_alpha) when is_number(p_red) and is_number(p_green) and is_number(p_blue) and is_number(p_alpha) do
    p_red = JR.f32(p_red)
    p_green = JR.f32(p_green)
    p_blue = JR.f32(p_blue)
    p_alpha = JR.f32(p_alpha)
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


