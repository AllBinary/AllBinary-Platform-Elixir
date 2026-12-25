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
# package org.allbinary.logic.string

defmodule StringUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getNonNull), do: String
  def jparam_type(:jm_toString), do: JObject
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(StringUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :INIT_STRING, nil)
    JR.put(this, :NULL_STRING, nil)
    JR.put(this, :EMPTY_STRING, nil)
    JR.put(this, :ONE_EMPTY_STRING_ARRAY, nil)
    JR.put(this, :ONE_EMPTY_STRING_ARRAY_OF_ARRAYS, nil)
    JR.put(this, :stringArray, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :INIT_STRING, JR.new_string(""))
        JR.rput(this, :NULL_STRING, "null")
        JR.rput(this, :EMPTY_STRING, "")
        JR.rput(this, :ONE_EMPTY_STRING_ARRAY, JR.afrom([JR.get(this, :EMPTY_STRING)]))
        JR.rput(this, :ONE_EMPTY_STRING_ARRAY_OF_ARRAYS, JR.anew_of(0, fn -> JR.anew(0, nil) end))
        JR.rput(this, :stringArray, JR.anew(0, nil))
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    StringUtil.jstatic_instance()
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


  def jm_getNonNull(this, p_string) when (is_binary(p_string) or is_nil(p_string)) do
    _ = this
    p_string
  end


  def jm_getArrayInstance(this) do
    _ = this
    JR.get(this, :stringArray)
  end


  def jm_count(this, p_string, p_aChar) when (is_binary(p_string) or is_nil(p_string)) and is_integer(p_aChar) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :count, 0)
        l_size = JR.string_length(p_string)
        (jloop_n66896 = fn jloop_n66896, l_index ->
          if (l_index < l_size) do
            if (JR.char_at(p_string, l_index) == p_aChar) do
                JR.lpostinc(f, :count, 1, :int32)
            end
            jloop_n66896.(jloop_n66896, JR.int32(l_index + 1))
          end
        end
        jloop_n66896.(jloop_n66896, 0))
        throw({:jreturn, JR.lget(f, :count)})
    end)
  end


  def jm_toString(this, p_anyType) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_anyType != nil) do
            throw({:jreturn, JR.call(p_anyType, :jm_toString, [])})
        else
            throw({:jreturn, JR.get(this, :NULL_STRING)})
        end
    end)
  end
end


