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
# package org.allbinary.logic.java.bool

defmodule BooleanUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getFromString), do: String
  def jparam_type(:jm_isStringBoolean), do: String
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> BooleanUtil.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :tsUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :tsUtil, TsUtil.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    BooleanUtil.jstatic_instance()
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
        nil
    end)
  end


  def jm_getFromString(this, p_booleanString) when (is_binary(p_booleanString) or is_nil(p_booleanString)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringValidationUtil = StringValidationUtil.jm_getInstance()
        l_booleanFactory = BooleanFactory.jm_getInstance()
        if JR.call(l_stringValidationUtil, :jm_isEmpty, [p_booleanString]) do
            throw({:jreturn, false})
        end
        l_booleanStringLowerCase = String.downcase(p_booleanString)
        if (JR.call(JR.get(this, :tsUtil), :jm_compareTo, [l_booleanStringLowerCase, JR.get(l_booleanFactory, :TRUE_STRING)]) == 0) do
            throw({:jreturn, true})
        else
            if (JR.call(JR.get(this, :tsUtil), :jm_compareTo, [l_booleanStringLowerCase, JR.get(l_booleanFactory, :FALSE_STRING)]) == 0) do
            throw({:jreturn, false})
        else
            throw({:jexception, JR.exception("Exception", "Invalid booleanString - Must be true or false")})
        end
        end
    end)
  end


  def jm_isStringBoolean(this, p_booleanString) when (is_binary(p_booleanString) or is_nil(p_booleanString)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_booleanFactory = BooleanFactory.jm_getInstance()
        l_booleanStringLowerCase = String.downcase(p_booleanString)
        if ((JR.call(l_booleanStringLowerCase, :jm_compareTo, [JR.get(l_booleanFactory, :TRUE_STRING)]) == 0) || (JR.call(l_booleanStringLowerCase, :jm_compareTo, [JR.get(l_booleanFactory, :FALSE_STRING)]) == 0)) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_toStringFromBooleanArray(this, p_booleanArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringMaker = StringMaker.jnew()
        l_size = JR.alength(p_booleanArray)
        (jloop_n66704 = fn jloop_n66704, l_index ->
          if (l_index < l_size) do
            JR.call(l_stringMaker, :jm_appendboolean, [JR.aget(p_booleanArray, l_index)])
            jloop_n66704.(jloop_n66704, JR.int32(l_index + 1))
          end
        end
        jloop_n66704.(jloop_n66704, 0))
        throw({:jreturn, JR.call(l_stringMaker, :jm_toString, [])})
    end)
  end
end


