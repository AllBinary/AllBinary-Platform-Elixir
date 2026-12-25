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

defmodule OpenGLVUtilBase do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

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

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_glTexEnvix(this, p_gl, p_target, p_pname, p_param) when is_integer(p_target) and is_integer(p_pname) and is_integer(p_param) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_glTexParameterix(this, p_gl, p_target, p_pname, p_param) when is_integer(p_target) and is_integer(p_pname) and is_integer(p_param) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_glGenerateMipmap(this, p_gl, p_textureId, p_target, p_generateMipMap) when is_integer(p_textureId) and is_integer(p_target) and is_boolean(p_generateMipMap) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


