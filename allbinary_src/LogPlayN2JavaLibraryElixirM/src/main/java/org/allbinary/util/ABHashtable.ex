# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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

defmodule ABHashtable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: J.Hashtable
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_contains), do: JObject
  def jparam_type(:jm_containsValue), do: JObject
  def jparam_type(:jm_containsKey), do: JObject
  def jparam_type(:jm_get), do: JObject
  def jparam_type(:jm_equals), do: JObject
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


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        J.Hashtable.jinit(this)
        ABHashtable.jinitfields(this)
    end)
  end


  def jm_size(this) do
    _ = this
    JR.scall(J.Hashtable, :jm_size, [this])
  end


  def jm_isEmpty(this) do
    _ = this
    JR.scall(J.Hashtable, :jm_isEmpty, [this])
  end


  def jm_elements(this) do
    _ = this
    JR.scall(J.Hashtable, :jm_elements, [this])
  end


  def jm_contains(this, p_value) do
    _ = this
    JR.scall(J.Hashtable, :jm_contains, [this, p_value])
  end


  def jm_containsValue(this, p_value) do
    _ = this
    JR.scall(J.Hashtable, :jm_containsValue, [this, p_value])
  end


  def jm_containsKey(this, p_key) do
    _ = this
    JR.scall(J.Hashtable, :jm_containsKey, [this, p_key])
  end


  def jm_get(this, p_key) do
    _ = this
    JR.scall(J.Hashtable, :jm_get, [this, p_key])
  end


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(J.Hashtable, :jm_clear, [this])
    end)
  end


  def jm_clone(this) do
    _ = this
    JR.scall(J.Hashtable, :jm_clone, [this])
  end


  def jm_toString(this) do
    _ = this
    JR.scall(J.Hashtable, :jm_toString, [this])
  end


  def jm_equals(this, p_obj) do
    _ = this
    JR.scall(J.Hashtable, :jm_equals, [this, p_obj])
  end


  def jm_hashCode(this) do
    _ = this
    JR.scall(J.Hashtable, :jm_hashCode, [this])
  end
end


