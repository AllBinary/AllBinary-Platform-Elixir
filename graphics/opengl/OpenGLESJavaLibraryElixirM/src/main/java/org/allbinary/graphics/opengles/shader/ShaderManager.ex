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

defmodule ShaderManager do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(ShaderManager.jnew(-1, -1)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :commonStrings, nil)
    JR.put(this, :LOAD_SHADER, nil)
    JR.put(this, :__VERSION__, nil)
    JR.put(this, :GL_VERTEX_SHADER, 0)
    JR.put(this, :GL_FRAGMENT_SHADER, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :LOAD_SHADER, "loadShader")
        JR.rput(this, :__VERSION__, "__VERSION__")
        
        
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    ShaderManager.jstatic_instance()
  end


  def jnew(p_GL_VERTEX_SHADER, p_GL_FRAGMENT_SHADER) when is_integer(p_GL_VERTEX_SHADER) and is_integer(p_GL_FRAGMENT_SHADER) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_GL_VERTEX_SHADER, p_GL_FRAGMENT_SHADER)
    this
  end

  def jinit(this, p_GL_VERTEX_SHADER, p_GL_FRAGMENT_SHADER) when is_integer(p_GL_VERTEX_SHADER) and is_integer(p_GL_FRAGMENT_SHADER) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :GL_VERTEX_SHADER, p_GL_VERTEX_SHADER)
        JR.put(this, :GL_FRAGMENT_SHADER, p_GL_FRAGMENT_SHADER)
    end)
  end


  def jm_load(this, p_gl, p_resource, p_shaderAsStringArray, p_shaderType) when (is_binary(p_resource) or is_nil(p_resource)) and is_integer(p_shaderType) do
    _ = this
    -1
  end


  def jm_loadShader(this, p_gl, p_resource, p_stringList, p_shaderType) when (is_binary(p_resource) or is_nil(p_resource)) and is_integer(p_shaderType) do
    _ = this
    -1
  end
end


