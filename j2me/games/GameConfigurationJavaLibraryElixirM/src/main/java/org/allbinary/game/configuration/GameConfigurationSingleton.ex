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
# package org.allbinary.game.configuration

defmodule GameConfigurationSingleton do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getInstanceByName), do: String
  def jparam_type(:jm_add), do: GameConfiguration
  def jparam_type(_), do: nil

def jstatic_SINGLETON(), do: JR.static_get(__MODULE__, :SINGLETON, fn -> nil end)
  def jstatic_set_SINGLETON(value), do: JR.static_put(__MODULE__, :SINGLETON, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SINGLETON, fn -> jstatic_set_SINGLETON(GameConfigurationSingleton.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :list, nil)
    JR.put(this, :hashtable, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GameConfigurationSingleton.jstatic_SINGLETON()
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
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :list, BasicArrayListD.jnew())
        JR.rput(this, :hashtable, JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, []))
    end)
  end


  def jm_getInstanceByName(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    _ = this
    JR.call(JR.get(this, :hashtable), :jm_get, [p_name])
  end


  def jm_getOptionsBasicArrayList(this) do
    _ = this
    JR.get(this, :list)
  end


  def jm_add(this, p_gameConfiguration) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :list), :jm_add, [p_gameConfiguration])
    end)
  end


  def jm_getHashtable(this) do
    _ = this
    JR.get(this, :hashtable)
  end
end


