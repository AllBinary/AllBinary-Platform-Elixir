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

  def jsuper(), do: JObject
  def jparam_type(_), do: nil

def jstatic_NULL_PLATFORM_TEXTURE_BASE_FACTORY(), do: JR.static_get(__MODULE__, :NULL_PLATFORM_TEXTURE_BASE_FACTORY, fn -> PlatformTextureBaseFactory.jnew() end)
  def jstatic_set_NULL_PLATFORM_TEXTURE_BASE_FACTORY(value), do: JR.static_put(__MODULE__, :NULL_PLATFORM_TEXTURE_BASE_FACTORY, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :commonStrings, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :commonStrings, CommonStrings.jm_getInstance())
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
      f = JR.frame()
      _ = f
      JR.lset(f, :gl, p_gl)
      JR.lset(f, :target, p_target)
      JR.lset(f, :level, p_level)
      JR.lset(f, :image, p_image)
      JR.lset(f, :border, p_border)
      JR.lset(f, :flip, p_flip)
        nil
    end)
  end
end


