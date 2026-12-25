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
# package org.allbinary.game.configuration.feature

defmodule Feature do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 1), do: true
  def jstatic_method?(:jm_add, 2), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_hashtable(), do: JR.static_get(__MODULE__, :hashtable, fn -> nil end)
  def jstatic_set_hashtable(value), do: JR.static_put(__MODULE__, :hashtable, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :hashtable, fn -> jstatic_set_hashtable(JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, [])) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :name, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_name) when (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name)
    this
  end

  def jinit(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :name, p_name)
        Feature.jm_add(p_name, this)
        JR.call(ChangedGameFeatureListener.jm_getInstance(), :jm_add, [this])
    end)
  end


  def jm_getInstance(p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.class_init(__MODULE__)
    JR.call(Feature.jstatic_hashtable(), :jm_get, [p_name])
  end


  def jm_add(p_name, p_gameFeature) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        JR.call(Feature.jstatic_hashtable(), :jm_put, [p_name, p_gameFeature])
    end)
  end


  def jm_toString(this) do
    _ = this
    JR.call(this, :jm_getName, [])
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end
end


