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
# package org.allbinary.logic.communication.log

#ActualPlatform
defmodule LogFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstanceD, 0), do: true
  def jstatic_method?(:jm_getInstance, 4), do: true
  def jstatic_method?(:jm_getInstanceF, 3), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_LOG(), do: JR.static_get(__MODULE__, :LOG, fn -> nil end)
  def jstatic_set_LOG(value), do: JR.static_put(__MODULE__, :LOG, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :LOG, fn -> jstatic_set_LOG(Log.jnew(JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT))) end)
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


  def jm_getInstanceD() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        l_stringUtil = StringUtil.jm_getInstance()
        l_nullUtil = NullUtil.jm_getInstance()
        throw({:jreturn, Log.jnew(JR.get(l_stringUtil, :EMPTY_STRING), JR.get(l_nullUtil, :NULL_OBJECT), JR.get(l_stringUtil, :EMPTY_STRING), JR.get(l_nullUtil, :NULL_OBJECT))})
    end)
  end


  def jm_getInstance(p_specialMessage, p_anyType, p_functionName, p_exception) when (is_binary(p_specialMessage) or is_nil(p_specialMessage)) and (is_binary(p_functionName) or is_nil(p_functionName)) do
    JR.class_init(__MODULE__)
    Log.jnew(p_specialMessage, p_anyType, p_functionName, p_exception)
  end


  def jm_getInstanceF(p_specialMessage, p_anyType, p_functionName) when (is_binary(p_specialMessage) or is_nil(p_specialMessage)) and (is_binary(p_functionName) or is_nil(p_functionName)) do
    JR.class_init(__MODULE__)
    LogFactory.jstatic_LOG()
  end
end


