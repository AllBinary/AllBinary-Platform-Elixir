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
# package org.allbinary.game.identification

defmodule GameGroup do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [GroupInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setName), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :name, nil)
    JR.put(this, :teamId, 0)
    JR.put(this, :string, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :name, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        
        JR.rput(this, :string, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
    nil
  end


  def jnew(p_teamName, p_teamId) when (is_binary(p_teamName) or is_nil(p_teamName)) and is_integer(p_teamId) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_teamName, p_teamId)
    this
  end

  def jinit(this, p_teamName, p_teamId) when (is_binary(p_teamName) or is_nil(p_teamName)) and is_integer(p_teamId) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :teamId, p_teamId)
        JR.call(this, :jm_setName, [p_teamName])
    end)
  end


  def jm_getGroupName(this) do
    _ = this
    JR.get(this, :name)
  end


  def jm_setName(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :name, p_name)
        l_groupCommonFactory = GroupCommonFactory.jm_getInstance()
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_groupCommonFactory, :GROUP_NAME_LABEL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :name)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_groupCommonFactory, :ID_LABEL)])
        JR.call(l_stringBuffer, :jm_appendshort, [JR.get(this, :teamId)])
        JR.rput(this, :string, JR.call(l_stringBuffer, :jm_toString, []))
    end)
  end


  def jm_getGroupId(this) do
    _ = this
    JR.get(this, :teamId)
  end


  def jm_toString(this) do
    _ = this
    JR.get(this, :string)
  end
end


