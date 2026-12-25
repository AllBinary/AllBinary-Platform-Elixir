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
  def jstatic_method?(:jm_getInstanceNoF, 3), do: true
  def jstatic_method?(:jm_getInstance, 4), do: true
  def jstatic_method?(:jm_getInstanceF, 3), do: true
  def jstatic_method?(_, _), do: false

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
      _ = nil
        l_stringUtil = StringUtil.jm_getInstance()
        l_nullUtil = NullUtil.jm_getInstance()
        throw({:jreturn, Log.jnew(JR.get(l_stringUtil, :EMPTY_STRING), JR.get(l_nullUtil, :NULL_OBJECT), JR.get(l_stringUtil, :EMPTY_STRING), JR.get(l_nullUtil, :NULL_OBJECT))})
    end)
  end


  def jm_getInstanceNoF(p_specialMessage, p_anyType, p_exception) when (is_binary(p_specialMessage) or is_nil(p_specialMessage)) do
    Log.jnew(p_specialMessage, p_anyType, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), p_exception)
  end


  def jm_getInstance(p_specialMessage, p_anyType, p_functionName, p_exception) when (is_binary(p_specialMessage) or is_nil(p_specialMessage)) and (is_binary(p_functionName) or is_nil(p_functionName)) do
    Log.jnew(p_specialMessage, p_anyType, p_functionName, p_exception)
  end


  def jm_getInstanceF(p_specialMessage, p_anyType, p_functionName) when (is_binary(p_specialMessage) or is_nil(p_specialMessage)) and (is_binary(p_functionName) or is_nil(p_functionName)) do
    JR.method(fn ->
      _ = nil
        l_nullUtil = NullUtil.jm_getInstance()
        throw({:jreturn, Log.jnew(p_specialMessage, p_anyType, p_functionName, JR.get(l_nullUtil, :NULL_OBJECT))})
    end)
  end
end


