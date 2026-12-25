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
# package org.allbinary.input.automation.module.generic.configuration.profile

defmodule GenericProfileDataWorkerType do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [GenericProfileDataWorkerTypeInterface]
  def jstatic_method?(:jm_getInstance, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setName), do: String
  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(_), do: nil

def jstatic_hashMap(), do: JR.static_get(__MODULE__, :hashMap, fn -> nil end)
  def jstatic_set_hashMap(value), do: JR.static_put(__MODULE__, :hashMap, value)
def jstatic_SAVED_CAPTURE(), do: JR.static_get(__MODULE__, :SAVED_CAPTURE, fn -> nil end)
  def jstatic_set_SAVED_CAPTURE(value), do: JR.static_put(__MODULE__, :SAVED_CAPTURE, value)
def jstatic_SCREEN_CAPTURE(), do: JR.static_get(__MODULE__, :SCREEN_CAPTURE, fn -> nil end)
  def jstatic_set_SCREEN_CAPTURE(value), do: JR.static_put(__MODULE__, :SCREEN_CAPTURE, value)
def jstatic_COMPARISON(), do: JR.static_get(__MODULE__, :COMPARISON, fn -> nil end)
  def jstatic_set_COMPARISON(value), do: JR.static_put(__MODULE__, :COMPARISON, value)
def jstatic_MOTION(), do: JR.static_get(__MODULE__, :MOTION, fn -> nil end)
  def jstatic_set_MOTION(value), do: JR.static_put(__MODULE__, :MOTION, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :hashMap, fn -> jstatic_set_hashMap(JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SAVED_CAPTURE, fn -> jstatic_set_SAVED_CAPTURE(SavedCaptureGenericProfileDataWorkerType.jstatic_SAVED_CAPTURE()) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SCREEN_CAPTURE, fn -> jstatic_set_SCREEN_CAPTURE(GenericProfileDataWorkerType.jnew("Screen " <> JR.str(JR.call(InputImageType.jstatic_CAPTURE(), :jm_getName, [])))) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :COMPARISON, fn -> jstatic_set_COMPARISON(GenericProfileDataWorkerType.jnew(JR.call(InputImageType.jstatic_COMPARISON(), :jm_getName, []))) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :MOTION, fn -> jstatic_set_MOTION(GenericProfileDataWorkerType.jnew(JR.call(InputImageType.jstatic_MOTION(), :jm_getName, []))) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :name, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_name) when (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name)
    this
  end

  def jinit(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setName, [p_name])
        JR.call(GenericProfileDataWorkerType.jstatic_hashMap(), :jm_put, [JR.call(this, :jm_getName, []), this])
    end)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end


  def jm_setName(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :name, p_name)
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_node = ModDomHelper.jm_createTextNode(p_document, GenericProfileDataWorkerData.jstatic_NAME(), JR.get(this, :name))
        throw({:jreturn, l_node})
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, "GenericProfileDataWorkerType: " <> JR.str(JR.call(this, :jm_getName, []))})
    end)
  end


  def jm_getInstance(p_node) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        l_name = DomNodeHelper.jm_getTextNodeValue(p_node)
        throw({:jreturn, JR.call(GenericProfileDataWorkerType.jstatic_hashMap(), :jm_get, [l_name])})
    end)
  end
end


