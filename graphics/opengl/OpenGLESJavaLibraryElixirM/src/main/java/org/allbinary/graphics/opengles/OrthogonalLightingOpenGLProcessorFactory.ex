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
# package org.allbinary.graphics.opengles

defmodule OrthogonalLightingOpenGLProcessorFactory do
  def jsuper(), do: JObject
def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> OrthogonalLightingOpenGLProcessorFactory.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    JR.put(this, :sceneLightingOrthogonalModeOpenGLProcessor, nil)
    JR.put(this, :sceneLightsOrthogonalModeOpenGLProcessor, nil)
        JR.put(this, :sceneLightingOrthogonalModeOpenGLProcessor, NullOpenGLProcessorFactory.jm_getInstance())
        JR.put(this, :sceneLightsOrthogonalModeOpenGLProcessor, NullOpenGLProcessorFactory.jm_getInstance())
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
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, OrthogonalLightingOpenGLProcessorFactory.jstatic_instance()})
    end)
  end
end


