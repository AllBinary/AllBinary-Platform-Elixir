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

defmodule ShaderStrings do
  def jsuper(), do: JObject
def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> ShaderStrings.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    JR.put(this, :NO_PROGRAM_HANDLE, nil)
    JR.put(this, :UNIFORM_BLOCK_HANDLE, nil)
    JR.put(this, :UNIFORM_HANDLE, nil)
    JR.put(this, :UNIFORM_ATTRIBUTE_HANDLE, nil)
        JR.put(this, :NO_PROGRAM_HANDLE, "No program handle")
        JR.put(this, :UNIFORM_BLOCK_HANDLE, "Uniform Block Handle: ")
        JR.put(this, :UNIFORM_HANDLE, "Uniform Handle: ")
        JR.put(this, :UNIFORM_ATTRIBUTE_HANDLE, "Uniform Attribute Handle: ")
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
        throw({:jreturn, ShaderStrings.jstatic_instance()})
    end)
  end
end


