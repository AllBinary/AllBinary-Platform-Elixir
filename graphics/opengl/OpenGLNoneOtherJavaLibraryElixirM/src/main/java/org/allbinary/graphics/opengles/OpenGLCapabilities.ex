#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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

defmodule OpenGLCapabilities do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_initCapabilities), do: JObject
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(OpenGLCapabilities.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :CUSTOM_GL_SURFACE_VIEW, false)
    JR.put(this, :VERSION_1_0, nil)
    JR.put(this, :VERSION_1_1, nil)
    JR.put(this, :VERSION_2_0, nil)
    JR.put(this, :VERSION_3_0, nil)
    JR.put(this, :VERSION_3_1, nil)
    JR.put(this, :VERSION_3_2, nil)
    JR.put(this, :VERSION_HIGHER_THAN_EXISTS, nil)
    JR.put(this, :glVersion, nil)
    JR.put(this, :shaderVersion, 0)
    JR.put(this, :glInstanceVersion, nil)
    JR.put(this, :maxTextureSize, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :CUSTOM_GL_SURFACE_VIEW, true)
        JR.rput(this, :VERSION_1_0, "1.0")
        JR.rput(this, :VERSION_1_1, "1.1")
        JR.rput(this, :VERSION_2_0, "2.0")
        JR.rput(this, :VERSION_3_0, "3.0")
        JR.rput(this, :VERSION_3_1, "3.1")
        JR.rput(this, :VERSION_3_2, "3.2")
        JR.rput(this, :VERSION_HIGHER_THAN_EXISTS, "999.999")
        JR.rput(this, :glVersion, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.put(this, :shaderVersion, 0)
        JR.rput(this, :glInstanceVersion, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.put(this, :maxTextureSize, 64)
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    OpenGLCapabilities.jstatic_instance()
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_isInitialized(this) do
    _ = this
    true
  end


  def jm_initCapabilities(this, p_gl) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_isGlExtensionDrawTexture(this) do
    _ = this
    false
  end


  def jm_getGlVersion(this) do
    _ = this
    JR.get(this, :glVersion)
  end


  def jm_isVertexBufferObjectSupport(this) do
    _ = this
    false
  end


  def jm_isTextureSizeValid(this, p_widthAndHeight) when is_integer(p_widthAndHeight) do
    _ = this
    true
  end
end


