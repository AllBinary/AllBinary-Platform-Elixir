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
# package org.allbinary.logic

#ActualPlatform
defmodule StdUtil do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(StdUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :EMPTY_VECTOR, nil)
    JR.put(this, :NULL_TABLE, nil)
    JR.put(this, :NULL_MAP, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :EMPTY_VECTOR, __MODULE__.jm_createVector(this))
        JR.rput(this, :NULL_TABLE, __MODULE__.jm_createHashtable(this))
        JR.rput(this, :NULL_MAP, __MODULE__.jm_createHashMap(this))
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
    StdUtil.jstatic_instance()
  end


  def jm_createStack(this) do
    _ = this
    ABStack.jnew()
  end


  def jm_createVector(this) do
    _ = this
    ABVector.jnew()
  end


  def jm_createHashtable(this) do
    _ = this
    ABHashtable.jnew()
  end


  def jm_createHashMap(this) do
    _ = this
    ABHashMap.jnew()
  end
end


