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

defmodule ShaderComposite do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_init), do: GL10
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :disableProgramShaderOpenGLProcessor, nil)
    JR.put(this, :requiresOpenGLVersion, nil)
    JR.put(this, :shaderArray, nil)
    JR.put(this, :shaderInitializer, nil)
    JR.put(this, :compositeShaderUpdater, nil)
    JR.put(this, :modelViewProjection, nil)
    JR.put(this, :colorOpenGLProcessor, nil)
    JR.put(this, :vertexOpenGLProcessor, nil)
    JR.put(this, :useProgramShaderOpenGLProcessor, nil)
    JR.put(this, :shaderMatrixOpenGLProcessor, nil)
    JR.put(this, :colorEnableVertexAttribArrayOpenGLProcessor, nil)
    JR.put(this, :normalEnableVertexAttribArrayOpenGLProcessor, nil)
    JR.put(this, :vertexEnableVertexAttribArrayOpenGLProcessor, nil)
    JR.put(this, :textureEnableVertexAttribArrayOpenGLProcessor, nil)
    JR.put(this, :colorDisableVertexAttribArrayOpenGLProcessor, nil)
    JR.put(this, :normalDisableVertexAttribArrayOpenGLProcessor, nil)
    JR.put(this, :vertexDisableVertexAttribArrayOpenGLProcessor, nil)
    JR.put(this, :textureDisableVertexAttribArrayOpenGLProcessor, nil)
    JR.put(this, :uniformLightPositionOpenGLProcessor, nil)
    JR.put(this, :uniformLightColorOpenGLProcessor, nil)
    JR.put(this, :uniformCameraPositionOpenGLProcessor, nil)
    JR.put(this, :uniformTextureUnitOpenGLProcessor, nil)
    JR.put(this, :programHandle, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
        JR.rput(this, :useProgramShaderOpenGLProcessor, NullOpenGLProcessorFactory.jm_getInstance())
        JR.rput(this, :shaderMatrixOpenGLProcessor, NullOpenGLProcessorFactory.jm_getInstance())
        JR.rput(this, :colorEnableVertexAttribArrayOpenGLProcessor, NullOpenGLProcessorFactory.jm_getInstance())
        JR.rput(this, :normalEnableVertexAttribArrayOpenGLProcessor, NullOpenGLProcessorFactory.jm_getInstance())
        JR.rput(this, :vertexEnableVertexAttribArrayOpenGLProcessor, NullOpenGLProcessorFactory.jm_getInstance())
        JR.rput(this, :textureEnableVertexAttribArrayOpenGLProcessor, NullOpenGLProcessorFactory.jm_getInstance())
        JR.rput(this, :colorDisableVertexAttribArrayOpenGLProcessor, NullOpenGLProcessorFactory.jm_getInstance())
        JR.rput(this, :normalDisableVertexAttribArrayOpenGLProcessor, NullOpenGLProcessorFactory.jm_getInstance())
        JR.rput(this, :vertexDisableVertexAttribArrayOpenGLProcessor, NullOpenGLProcessorFactory.jm_getInstance())
        JR.rput(this, :textureDisableVertexAttribArrayOpenGLProcessor, NullOpenGLProcessorFactory.jm_getInstance())
        JR.rput(this, :uniformLightPositionOpenGLProcessor, NullOpenGLTextureProcessor.jm_getInstance())
        JR.rput(this, :uniformLightColorOpenGLProcessor, NullOpenGLTextureProcessor.jm_getInstance())
        JR.rput(this, :uniformCameraPositionOpenGLProcessor, NullOpenGLTextureProcessor.jm_getInstance())
        JR.rput(this, :uniformTextureUnitOpenGLProcessor, NullOpenGLTextureProcessor.jm_getInstance())
        
    nil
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
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :requiresOpenGLVersion, p_requiresOpenGLVersion)
        JR.rput(this, :shaderArray, p_shaderArray)
        JR.rput(this, :shaderInitializer, p_shaderInitializer)
        JR.rput(this, :compositeShaderUpdater, p_compositeShaderUpdater)
        JR.rput(this, :modelViewProjection, p_modelViewProjection)
        JR.rput(this, :colorOpenGLProcessor, p_colorOpenGLProcessor)
        JR.rput(this, :vertexOpenGLProcessor, p_vertexOpenGLProcessor)
        JR.rput(this, :disableProgramShaderOpenGLProcessor, p_disableProgramShaderOpenGLProcessor)
    end)
  end


  def jm_init(this, p_gl) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :programHandle, JR.call(JR.get(this, :shaderInitializer), :jm_init, [p_gl, JR.get(this, :shaderArray), JR.call(StringUtil.jm_getInstance(), :jm_getArrayInstance, [])]))
    end)
  end
end


