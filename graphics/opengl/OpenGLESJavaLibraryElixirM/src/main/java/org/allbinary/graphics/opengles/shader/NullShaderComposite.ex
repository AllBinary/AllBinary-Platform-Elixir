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

  def jsuper(), do: ShaderComposite
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> NullShaderComposite_Anon_instance_1.jnew(JR.get(OpenGLCapabilities.jm_getInstance(), :VERSION_2_0), JR.afrom([Shader.jnew(), Shader.jnew()]), CompositeShaderUpdater.jm_getInstance(), ShaderInitializer.jm_getInstance(), ModelViewProjection.jm_getInstance(), NullOpenGLProcessorFactory.jm_getInstance(), NullOpenGLProcessorFactory.jm_getInstance(), NullOpenGLProcessorFactory.jm_getInstance()) end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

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
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, NullShaderComposite.jstatic_instance()})
    end)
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
      JR.lset(f, :requiresOpenGLVersion, p_requiresOpenGLVersion)
      JR.lset(f, :shaderArray, p_shaderArray)
      JR.lset(f, :compositeShaderUpdater, p_compositeShaderUpdater)
      JR.lset(f, :shaderInitializer, p_shaderInitializer)
      JR.lset(f, :modelViewProjection, p_modelViewProjection)
      JR.lset(f, :colorOpenGLProcessor, p_colorOpenGLProcessor)
      JR.lset(f, :vertexOpenGLProcessor, p_vertexOpenGLProcessor)
      JR.lset(f, :disableProgramShaderOpenGLProcessor, p_disableProgramShaderOpenGLProcessor)
        ShaderComposite.jinit(this, JR.lget(f, :requiresOpenGLVersion), JR.lget(f, :shaderArray), JR.lget(f, :compositeShaderUpdater), JR.lget(f, :shaderInitializer), JR.lget(f, :modelViewProjection), JR.lget(f, :colorOpenGLProcessor), JR.lget(f, :vertexOpenGLProcessor), JR.lget(f, :disableProgramShaderOpenGLProcessor))
        NullShaderComposite.jinitfields(this)
        JR.put(this, :useProgramShaderOpenGLProcessor, NullOpenGLProcessorFactory.jm_getInstance())
    end)
  end
end


