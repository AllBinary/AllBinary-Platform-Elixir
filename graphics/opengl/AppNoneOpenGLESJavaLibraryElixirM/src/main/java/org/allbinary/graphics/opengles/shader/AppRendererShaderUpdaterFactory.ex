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

defmodule AppRendererShaderUpdaterFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ShaderUpdater
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setShaderComposite), do: JObject
  def jparam_type(_), do: nil

def jstatic_instanceC(), do: JR.static_get(__MODULE__, :instanceC, fn -> nil end)
  def jstatic_set_instanceC(value), do: JR.static_put(__MODULE__, :instanceC, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instanceC, fn -> jstatic_set_instanceC(AppRendererShaderUpdaterFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :NULL_SHADER_COMPOSITE_ARRAY, nil)
    JR.put(this, :shaderCompositeArray, nil)
    JR.put(this, :shaderOpenGLProcessorArray, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :NULL_SHADER_COMPOSITE_ARRAY, JR.anew(0, nil))
        JR.rput(this, :shaderCompositeArray, JR.get(this, :NULL_SHADER_COMPOSITE_ARRAY))
        JR.rput(this, :shaderOpenGLProcessorArray, JR.anew(0, nil))
    nil
  end

  def jinit(this) do
    ShaderUpdater.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    AppRendererShaderUpdaterFactory.jstatic_instanceC()
  end


  def jm_getTestShaders(this) do
    _ = this
    JR.get(this, :shaderOpenGLProcessorArray)
  end


  def jm_setShaderComposite(this, p_object3d) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


