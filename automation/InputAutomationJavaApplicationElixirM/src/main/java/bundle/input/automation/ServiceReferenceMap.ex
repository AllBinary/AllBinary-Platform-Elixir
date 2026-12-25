#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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
# package bundle.input.automation

defmodule ServiceReferenceMap do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [Map]
  def jstatic_method?(:jm_toString, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_containsKey), do: JObject
  def jparam_type(:jm_containsValue), do: JObject
  def jparam_type(:jm_get), do: JObject
  def jparam_type(:jm_remove), do: JObject
  def jparam_type(:jm_putAll), do: Map
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :serviceReference, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_serviceReference) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_serviceReference)
    this
  end

  def jinit(this, p_serviceReference) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :serviceReference, p_serviceReference)
    end)
  end


  def jm_size(this) do
    _ = this
    -1
  end


  def jm_isEmpty(this) do
    _ = this
    false
  end


  def jm_containsKey(this, p_key) do
    _ = this
    false
  end


  def jm_containsValue(this, p_value) do
    _ = this
    false
  end


  def jm_get(this, p_key) do
    _ = this
    JR.call(JR.get(this, :serviceReference), :jm_getProperty, [p_key])
  end


  def jm_put(this, p_key, p_value) do
    _ = this
    nil
  end


  def jm_remove(this, p_key) do
    _ = this
    nil
  end


  def jm_putAll(this, p_m) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_keySet(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_keyStringArray = JR.call(JR.get(this, :serviceReference), :jm_getPropertyKeys, [])
        throw({:jreturn, nil})
    end)
  end


  def jm_values(this) do
    _ = this
    nil
  end


  def jm_entrySet(this) do
    _ = this
    nil
  end


  def jm_toString(p_map) do
    JR.method(fn ->
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


