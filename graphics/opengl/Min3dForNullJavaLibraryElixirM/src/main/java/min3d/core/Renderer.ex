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
# package min3d.core

defmodule Renderer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onDrawFrame), do: GL10
  def jparam_type(_), do: nil



  def jm_onSurfaceCreated(this, p_gl, p_config) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :gl, p_gl)
      JR.lset(f, :config, p_config)
      throw({:jexception, JR.exception("AbstractMethodError", "onSurfaceCreated")})
    end)
  end


  def jm_onSurfaceChanged(this, p_gl, p_width, p_height) when is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :gl, p_gl)
      JR.lset(f, :width, p_width)
      JR.lset(f, :height, p_height)
      throw({:jexception, JR.exception("AbstractMethodError", "onSurfaceChanged")})
    end)
  end


  def jm_onDrawFrame(this, p_gl) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :gl, p_gl)
      throw({:jexception, JR.exception("AbstractMethodError", "onDrawFrame")})
    end)
  end
end


