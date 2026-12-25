# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.platform.opengles

defmodule PlatformTextureBaseFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NULL_PLATFORM_TEXTURE_BASE_FACTORY(), do: JR.static_get(__MODULE__, :NULL_PLATFORM_TEXTURE_BASE_FACTORY, fn -> nil end)
  def jstatic_set_NULL_PLATFORM_TEXTURE_BASE_FACTORY(value), do: JR.static_put(__MODULE__, :NULL_PLATFORM_TEXTURE_BASE_FACTORY, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_PLATFORM_TEXTURE_BASE_FACTORY, fn -> jstatic_set_NULL_PLATFORM_TEXTURE_BASE_FACTORY(PlatformTextureBaseFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :commonStrings, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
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


  def jm_load(this, p_gl, p_target, p_level, p_image, p_border, p_flip) when is_integer(p_target) and is_integer(p_level) and is_integer(p_border) and is_boolean(p_flip) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


