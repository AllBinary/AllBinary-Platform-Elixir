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
# package org.allbinary.graphics.opengles.shader

defmodule UniformTextureOpenGLProcessor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: OpenGLObject3dProcessor
  def jparam_type(_), do: nil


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


  def jnew(p_shaderComposite, p_handleIndex) when is_integer(p_handleIndex) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_shaderComposite, p_handleIndex)
    this
  end

  def jinit(this, p_shaderComposite, p_handleIndex) when is_integer(p_handleIndex) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :shaderComposite, p_shaderComposite)
      JR.lset(f, :handleIndex, p_handleIndex)
      OpenGLObject3dProcessor.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_process(this, p_gl, p_unused, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :gl, p_gl)
      JR.lset(f, :unused, p_unused)
      JR.lset(f, :index, p_index)
        nil
    end)
  end

  def jm_process(this, a1, a2, a3), do: JR.scall(OpenGLObject3dProcessor, :jm_process, [this, a1, a2, a3])
end


