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

defmodule GameConfigurationTextInput do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_update, 1), do: true
  def jstatic_method?(:jm_getHashtable, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setText), do: String
  def jparam_type(:jm_setLabel), do: String
  def jparam_type(_), do: nil

def jstatic_hashtable(), do: JR.static_get(__MODULE__, :hashtable, fn -> nil end)
  def jstatic_set_hashtable(value), do: JR.static_put(__MODULE__, :hashtable, value)
def jstatic_SIMULATOR_IP(), do: JR.static_get(__MODULE__, :SIMULATOR_IP, fn -> nil end)
  def jstatic_set_SIMULATOR_IP(value), do: JR.static_put(__MODULE__, :SIMULATOR_IP, value)
def jstatic_SIMULATOR_PORT(), do: JR.static_get(__MODULE__, :SIMULATOR_PORT, fn -> nil end)
  def jstatic_set_SIMULATOR_PORT(value), do: JR.static_put(__MODULE__, :SIMULATOR_PORT, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :hashtable, fn -> jstatic_set_hashtable(JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, [])) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SIMULATOR_IP, fn -> jstatic_set_SIMULATOR_IP(GameConfigurationTextInput.jnew("IP: ", "192.168.1.3")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SIMULATOR_PORT, fn -> jstatic_set_SIMULATOR_PORT(GameConfigurationTextInput.jnew("Port: ", "8010")) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :label, nil)
    JR.put(this, :text, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :label, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.rput(this, :text, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
    nil
  end


  def jnew(p_label, p_text) when (is_binary(p_label) or is_nil(p_label)) and (is_binary(p_text) or is_nil(p_text)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_label, p_text)
    this
  end

  def jinit(this, p_label, p_text) when (is_binary(p_label) or is_nil(p_label)) and (is_binary(p_text) or is_nil(p_text)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setText, [p_text])
        JR.call(this, :jm_setLabel, [p_label])
        JR.call(GameConfigurationTextInput.jstatic_hashtable(), :jm_put, [JR.call(this, :jm_getLabel, []), this])
    end)
  end


  def jm_update(p_textField) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        l_anyType = JR.call(p_textField, :jm_getLabel, [])
        l_gameConfigurationTextInput = JR.call(GameConfigurationTextInput.jstatic_hashtable(), :jm_get, [l_anyType])
        JR.call(l_gameConfigurationTextInput, :jm_setText, [JR.call(p_textField, :jm_getString, [])])
    end)
  end


  def jm_setText(this, p_text) when (is_binary(p_text) or is_nil(p_text)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :text, p_text)
    end)
  end


  def jm_getText(this) do
    _ = this
    JR.get(this, :text)
  end


  def jm_setLabel(this, p_label) when (is_binary(p_label) or is_nil(p_label)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :label, p_label)
    end)
  end


  def jm_getLabel(this) do
    _ = this
    JR.get(this, :label)
  end


  def jm_getHashtable() do
    JR.class_init(__MODULE__)
    GameConfigurationTextInput.jstatic_hashtable()
  end
end


