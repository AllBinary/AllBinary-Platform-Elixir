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
# package org.allbinary.util

#ArkTs does not have this.  So this is for the ArkTs build.
defmodule EnumerationUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_hasMoreElements), do: J.Enumeration
  def jparam_type(:jm_nextElement), do: J.Enumeration
  def jparam_type(:jm_getAsArray), do: J.Enumeration
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(EnumerationUtil.jnew()) end)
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
    EnumerationUtil.jstatic_instance()
  end


  def jm_hasMoreElements(this, p_enumeration) do
    _ = this
    JR.call(p_enumeration, :jm_hasMoreElements, [])
  end


  def jm_nextElement(this, p_enumeration) do
    _ = this
    JR.call(p_enumeration, :jm_nextElement, [])
  end


  def jm_getAsArray(this, p_enumeration) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_basicArrayList = BasicArrayListD.jnew()
        JR.jwhile(fn -> JR.call(this, :jm_hasMoreElements, [p_enumeration]) end, fn ->
            JR.call(l_basicArrayList, :jm_add, [JR.call(this, :jm_nextElement, [p_enumeration])])
        end)
        throw({:jreturn, JR.call(l_basicArrayList, :jm_toArray, [])})
    end)
  end
end


