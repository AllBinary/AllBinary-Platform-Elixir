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
# package org.allbinary.util

defmodule HashtableUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getKeysAsArray), do: ABHashtable
  def jparam_type(:jm_getKeysAsList), do: ABHashtable
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(HashtableUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :enumerationUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :enumerationUtil, EnumerationUtil.jm_getInstance())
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
    HashtableUtil.jstatic_instance()
  end


  def jm_putAll(this, p_fromHashtable, p_hashtable) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_enumeration = JR.call(p_fromHashtable, :jm_keys, [])
        JR.lset(f, :keyCanBeNull, nil)
        JR.lset(f, :valueCanBeNull, nil)
        JR.jwhile(fn -> JR.call(JR.get(this, :enumerationUtil), :jm_hasMoreElements, [l_enumeration]) end, fn ->
            JR.lset(f, :keyCanBeNull, JR.call(JR.get(this, :enumerationUtil), :jm_nextElement, [l_enumeration]))
            JR.lset(f, :valueCanBeNull, JR.call(p_hashtable, :jm_get, [JR.lget(f, :keyCanBeNull)]))
            if (JR.lget(f, :valueCanBeNull) == nil) do
                nil
            else
                JR.call(p_hashtable, :jm_put, [JR.lget(f, :keyCanBeNull), JR.lget(f, :valueCanBeNull)])
            end
        end)
    end)
  end


  def jm_getKeysAsArray(this, p_hashtable) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_objectArray = JR.anew(JR.call(p_hashtable, :jm_size, []), nil)
        JR.lset(f, :index, 0)
        l_enumeration = JR.call(p_hashtable, :jm_keys, [])
        JR.jwhile(fn -> JR.call(JR.get(this, :enumerationUtil), :jm_hasMoreElements, [l_enumeration]) end, fn ->
            JR.aset(l_objectArray, JR.lpostinc(f, :index, 1, :int32), JR.call(JR.get(this, :enumerationUtil), :jm_nextElement, [l_enumeration]))
        end)
        throw({:jreturn, l_objectArray})
    end)
  end


  def jm_getKeysAsList(this, p_hashtable) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_list = BasicArrayListS.jnew(JR.call(p_hashtable, :jm_size, []))
        l_enumeration = JR.call(p_hashtable, :jm_keys, [])
        JR.jwhile(fn -> JR.call(JR.get(this, :enumerationUtil), :jm_hasMoreElements, [l_enumeration]) end, fn ->
            JR.call(l_list, :jm_add, [JR.call(JR.get(this, :enumerationUtil), :jm_nextElement, [l_enumeration])])
        end)
        throw({:jreturn, l_list})
    end)
  end
end


