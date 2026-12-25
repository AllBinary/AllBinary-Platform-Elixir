# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary

#Android
defmodule TsUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_hashCode), do: JObject
  def jparam_type(:jm_getClassClassLoader), do: JObject
  def jparam_type(:jm_getByteArray), do: String
  def jparam_type(:jm_isItemListener), do: Displayable
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(TsUtil.jnew()) end)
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


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    TsUtil.jstatic_instance()
  end


  def jm_longBitsToDouble(this, p_bits) when is_integer(p_bits) do
    _ = this
    J.Double.jm_longBitsToDouble(p_bits)
  end


  def jm_intBitsToFloat(this, p_bits) when is_integer(p_bits) do
    _ = this
    J.Float.jm_intBitsToFloat(p_bits)
  end


  def jm_hashCode(this, p_anyType) do
    _ = this
    JR.call(p_anyType, :jm_hashCode, [])
  end


  def jm_waitFor(this, p_any, p_timeoutMillis) when is_integer(p_timeoutMillis) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_anyType = p_any
        JR.call(l_anyType, :jm_wait, [p_timeoutMillis])
    end)
  end


  def jm_getRecord(this, p_anyType, p_recordId) when is_integer(p_recordId) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_recordStore = p_anyType
        JR.lset(f, :data, nil)
        JR.synchronized(this, fn ->
            JR.lset(f, :data, JR.anew(JR.call(l_recordStore, :jm_getRecordSize, [p_recordId]), 0, "B"))
            JR.call(l_recordStore, :jm_getRecord, [p_recordId, JR.lget(f, :data), 0])
        end)
        throw({:jreturn, (if (JR.alength(JR.lget(f, :data)) < 1), do: JR.get(NullUtil.jm_getInstance(), :NULL_BYTE_ARRAY), else: JR.lget(f, :data))})
    end)
  end


  def jm_compareTo(this, p_a, p_b) when (is_binary(p_a) or is_nil(p_a)) and (is_binary(p_b) or is_nil(p_b)) do
    _ = this
    JR.call(p_a, :jm_compareTo, [p_b])
  end


  def jm_equalIgnoreCase(this, p_a, p_b) when (is_binary(p_a) or is_nil(p_a)) and (is_binary(p_b) or is_nil(p_b)) do
    _ = this
    JR.call(p_a, :jm_equalsIgnoreCase, [p_b])
  end


  def jm_equalsNotstring(this, p_anyType, p_object2) do
    _ = this
    JR.call(p_anyType, :jm_equals, [p_object2])
  end


  def jm_getClassClassLoader(this, p_anyType) do
    _ = this
    JR.call(JR.class_name(p_anyType), :jm_getClassLoader, [])
  end


  def jm_toNumberFromChar(this, p_value) when is_integer(p_value) do
    _ = this
    JR.int32(p_value)
  end


  def jm_toNumber(this, p_value) when is_integer(p_value) do
    _ = this
    p_value
  end


  def jm_getByteArray(this, p_string) when (is_binary(p_string) or is_nil(p_string)) do
    _ = this
    JR.call(p_string, :jm_getBytes, [])
  end


  def jm_isItemListener(this, p_owner) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.instance_of(p_owner, Form) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_gc(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        J.System.jm_gc()
    end)
  end
end


