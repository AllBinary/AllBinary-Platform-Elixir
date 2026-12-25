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

defmodule NullShaderComposite do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ShaderComposite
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(NullShaderComposite_Anon_instance_1.jnew(JR.get(OpenGLCapabilities.jm_getInstance(), :VERSION_2_0), JR.afrom([Shader.jnew(), Shader.jnew()]), CompositeShaderUpdater.jm_getInstance(), ShaderInitializer.jm_getInstance(), ModelViewProjection.jm_getInstance(), NullOpenGLProcessorFactory.jm_getInstance(), NullOpenGLProcessorFactory.jm_getInstance(), NullOpenGLProcessorFactory.jm_getInstance())) end)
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


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    NullShaderComposite.jstatic_instance()
  end


  def jnew(p_requiresOpenGLVersion, p_shaderArray, p_compositeShaderUpdater, p_shaderInitializer, p_modelViewProjection, p_colorOpenGLProcessor, p_vertexOpenGLProcessor, p_disableProgramShaderOpenGLProcessor) when (is_binary(p_requiresOpenGLVersion) or is_nil(p_requiresOpenGLVersion)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_requiresOpenGLVersion, p_shaderArray, p_compositeShaderUpdater, p_shaderInitializer, p_modelViewProjection, p_colorOpenGLProcessor, p_vertexOpenGLProcessor, p_disableProgramShaderOpenGLProcessor)
    this
  end

  def jinit(this, p_requiresOpenGLVersion, p_shaderArray, p_compositeShaderUpdater, p_shaderInitializer, p_modelViewProjection, p_colorOpenGLProcessor, p_vertexOpenGLProcessor, p_disableProgramShaderOpenGLProcessor) when (is_binary(p_requiresOpenGLVersion) or is_nil(p_requiresOpenGLVersion)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        ShaderComposite.jinit(this, p_requiresOpenGLVersion, p_shaderArray, p_compositeShaderUpdater, p_shaderInitializer, p_modelViewProjection, p_colorOpenGLProcessor, p_vertexOpenGLProcessor, p_disableProgramShaderOpenGLProcessor)
        NullShaderComposite.jinitfields(this)
        JR.rput(this, :useProgramShaderOpenGLProcessor, NullOpenGLProcessorFactory.jm_getInstance())
    end)
  end
end


