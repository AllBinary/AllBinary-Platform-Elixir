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
# package org.allbinary.image.opengles

defmodule OpenGLESDeviceImageTranslate do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: OpenGLESImageTranslate
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :translateX, 0.0)
    JR.put(this, :translateY, 0.0)
    JR.put(this, :translateX2, 0.0)
    JR.put(this, :translateY2, 0.0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :translateX, 0.0)
        JR.put(this, :translateY, 0.0)
        JR.put(this, :translateX2, 0.0)
        JR.put(this, :translateY2, 0.0)
    nil
  end

  def jinit(this) do
    OpenGLESImageTranslate.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_translate(this, p_gl, p_openGLESImage, p_x, p_y) when is_number(p_x) and is_number(p_y) do
    p_x = JR.f32(p_x)
    p_y = JR.f32(p_y)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(p_openGLESImage, :imageProcessor), :jm_translate, [p_gl, (JR.get(this, :translateX) + ((JR.get(JR.get(p_openGLESImage, :openGLESImageProperties), :scaleX) * p_x))), (JR.get(this, :translateY) + ((JR.get(JR.get(p_openGLESImage, :openGLESImageProperties), :scaleY) * p_y)))])
    end)
  end

  def jm_translate(this, a1, a2, a3, a4), do: JR.scall(OpenGLESImageTranslate, :jm_translate, [this, a1, a2, a3, a4])


  def jm_translate2(this, p_gl, p_openGLESImage) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(p_openGLESImage, :imageProcessor), :jm_translate, [p_gl, JR.get(this, :translateX2), JR.get(this, :translateY2)])
    end)
  end
end


