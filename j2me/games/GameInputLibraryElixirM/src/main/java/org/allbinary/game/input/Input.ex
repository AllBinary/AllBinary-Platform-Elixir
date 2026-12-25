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
# package org.allbinary.game.input

defmodule JavaInput do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setName), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :id, 0)
    JR.put(this, :name, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :name, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
    nil
  end


  def jnew(p_id, p_name) when is_integer(p_id) and (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_id, p_name)
    this
  end

  def jinit(this, p_id, p_name) when is_integer(p_id) and (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        __MODULE__.jm_setId(this, p_id)
        __MODULE__.jm_setName(this, p_name)
    end)
  end


  def jm_getId(this) do
    _ = this
    JR.get(this, :id)
  end


  def jm_setId(this, p_key) when is_integer(p_key) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :id, p_key)
    end)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end


  def jm_setName(this, p_keyName) when (is_binary(p_keyName) or is_nil(p_keyName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :name, p_keyName)
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["Name: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [" Id: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(this, :jm_getId, [])])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


