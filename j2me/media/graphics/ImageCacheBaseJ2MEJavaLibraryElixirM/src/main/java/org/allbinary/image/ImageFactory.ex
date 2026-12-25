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
# package org.allbinary.image

#ImageCacheBaseJavaLibrary - J2ME
defmodule ImageFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_createImageUrl), do: String
  def jparam_type(:jm_createImageFromInputStream), do: J.InputStream
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(ImageFactory.jnew()) end)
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
    JR.class_init(__MODULE__)
    ImageFactory.jstatic_instance()
  end


  def jm_createImageUrl(this, p_url) when (is_binary(p_url) or is_nil(p_url)) do
    _ = this
    MidpImage.jm_createImage(p_url)
  end


  def jm_createImage(this, p_caller, p_width, p_height) when (is_binary(p_caller) or is_nil(p_caller)) and is_integer(p_width) and is_integer(p_height) do
    _ = this
    JR.call(MIDPUtil.jm_getInstance(), :jm_createImageWH, [p_width, p_height])
  end


  def jm_createImageFromInputStream(this, p_key, p_inputStream) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_image = JR.call(MIDPUtil.jm_getInstance(), :jm_createImageFromInputStream, [p_inputStream])
        throw({:jreturn, l_image})
    end)
  end


  def jm_createImageFromInputStream(this, p_inputStream) do
    _ = this
    JR.call(MIDPUtil.jm_getInstance(), :jm_createImageFromInputStream, [p_inputStream])
  end
end


