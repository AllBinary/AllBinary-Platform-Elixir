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
# package org.allbinary.graphics.opengles.renderer

defmodule AllBinaryRendererBase3 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_update), do: GL10
  def jparam_type(:jm_add), do: MidpImage
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :list, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :list, BasicArrayListD.jnew())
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


  def jm_update(this, p_gl) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.jwhile(fn -> (JR.call(JR.get(this, :list), :jm_size, []) > 0) end, fn ->
            l_openGLESImage = JR.call(JR.get(this, :list), :jm_removeAt, [0])
            if (l_openGLESImage != nil) do
                JR.call(l_openGLESImage, :jm_set, [p_gl])
            end
        end)
    end)
  end


  def jm_add(this, p_image) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :list), :jm_add, [p_image])
    end)
  end
end


