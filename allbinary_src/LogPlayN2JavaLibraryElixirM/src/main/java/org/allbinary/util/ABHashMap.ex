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

defmodule ABHashMap do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: J.HashMap
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_get), do: JObject
  def jparam_type(:jm_containsKey), do: JObject
  def jparam_type(:jm_putAll), do: Map
  def jparam_type(:jm_remove), do: JObject
  def jparam_type(:jm_containsValue), do: JObject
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
    J.HashMap.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_size(this) do
    _ = this
    JR.scall(J.HashMap, :jm_size, [this])
  end


  def jm_isEmpty(this) do
    _ = this
    JR.scall(J.HashMap, :jm_isEmpty, [this])
  end


  def jm_get(this, p_key) do
    _ = this
    JR.scall(J.HashMap, :jm_get, [this, p_key])
  end


  def jm_containsKey(this, p_key) do
    _ = this
    JR.scall(J.HashMap, :jm_containsKey, [this, p_key])
  end


  def jm_put(this, p_key, p_value) do
    _ = this
    JR.scall(J.HashMap, :jm_put, [this, p_key, p_value])
  end


  def jm_putAll(this, p_map) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(J.HashMap, :jm_putAll, [this, p_map])
    end)
  end


  def jm_remove(this, p_key) do
    _ = this
    JR.scall(J.HashMap, :jm_remove, [this, p_key])
  end


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(J.HashMap, :jm_clear, [this])
    end)
  end


  def jm_containsValue(this, p_value) do
    _ = this
    JR.scall(J.HashMap, :jm_containsValue, [this, p_value])
  end


  def jm_keySet(this) do
    _ = this
    JR.scall(J.HashMap, :jm_keySet, [this])
  end


  def jm_entrySet(this) do
    _ = this
    JR.scall(J.HashMap, :jm_entrySet, [this])
  end


  def jm_getOrDefault(this, p_key, p_defaultValue) do
    _ = this
    JR.scall(J.HashMap, :jm_getOrDefault, [this, p_key, p_defaultValue])
  end


  def jm_putIfAbsent(this, p_key, p_value) do
    _ = this
    JR.scall(J.HashMap, :jm_putIfAbsent, [this, p_key, p_value])
  end


  def jm_clone(this) do
    _ = this
    JR.scall(J.HashMap, :jm_clone, [this])
  end
end


