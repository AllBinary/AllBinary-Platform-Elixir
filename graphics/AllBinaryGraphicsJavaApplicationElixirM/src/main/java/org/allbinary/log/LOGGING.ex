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
# package org.allbinary.log

defmodule LOGGING do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_contains, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_logging(), do: JR.static_get(__MODULE__, :logging, fn -> nil end)
  def jstatic_set_logging(value), do: JR.static_put(__MODULE__, :logging, value)
def jstatic_GRAPHICSPAINT(), do: JR.static_get(__MODULE__, :GRAPHICSPAINT, fn -> nil end)
  def jstatic_set_GRAPHICSPAINT(value), do: JR.static_put(__MODULE__, :GRAPHICSPAINT, value)
def jstatic_GRAPHICSCREATION(), do: JR.static_get(__MODULE__, :GRAPHICSCREATION, fn -> nil end)
  def jstatic_set_GRAPHICSCREATION(value), do: JR.static_put(__MODULE__, :GRAPHICSCREATION, value)
def jstatic_GRAPHICSDELETION(), do: JR.static_get(__MODULE__, :GRAPHICSDELETION, fn -> nil end)
  def jstatic_set_GRAPHICSDELETION(value), do: JR.static_put(__MODULE__, :GRAPHICSDELETION, value)
def jstatic_LOADINGERROR(), do: JR.static_get(__MODULE__, :LOADINGERROR, fn -> nil end)
  def jstatic_set_LOADINGERROR(value), do: JR.static_put(__MODULE__, :LOADINGERROR, value)
def jstatic_MENUEVENT(), do: JR.static_get(__MODULE__, :MENUEVENT, fn -> nil end)
  def jstatic_set_MENUEVENT(value), do: JR.static_put(__MODULE__, :MENUEVENT, value)
def jstatic_MOUSEEVENT(), do: JR.static_get(__MODULE__, :MOUSEEVENT, fn -> nil end)
  def jstatic_set_MOUSEEVENT(value), do: JR.static_put(__MODULE__, :MOUSEEVENT, value)
def jstatic_KEYEVENT(), do: JR.static_get(__MODULE__, :KEYEVENT, fn -> nil end)
  def jstatic_set_KEYEVENT(value), do: JR.static_put(__MODULE__, :KEYEVENT, value)
def jstatic_ACTIONEVENT(), do: JR.static_get(__MODULE__, :ACTIONEVENT, fn -> nil end)
  def jstatic_set_ACTIONEVENT(value), do: JR.static_put(__MODULE__, :ACTIONEVENT, value)
def jstatic_ADJUSTMENTEVENT(), do: JR.static_get(__MODULE__, :ADJUSTMENTEVENT, fn -> nil end)
  def jstatic_set_ADJUSTMENTEVENT(value), do: JR.static_put(__MODULE__, :ADJUSTMENTEVENT, value)
def jstatic_COMPONENTEVENT(), do: JR.static_get(__MODULE__, :COMPONENTEVENT, fn -> nil end)
  def jstatic_set_COMPONENTEVENT(value), do: JR.static_put(__MODULE__, :COMPONENTEVENT, value)
def jstatic_CONTAINEREVENT(), do: JR.static_get(__MODULE__, :CONTAINEREVENT, fn -> nil end)
  def jstatic_set_CONTAINEREVENT(value), do: JR.static_put(__MODULE__, :CONTAINEREVENT, value)
def jstatic_FOCUSEVENT(), do: JR.static_get(__MODULE__, :FOCUSEVENT, fn -> nil end)
  def jstatic_set_FOCUSEVENT(value), do: JR.static_put(__MODULE__, :FOCUSEVENT, value)
def jstatic_HIERARCHYEVENT(), do: JR.static_get(__MODULE__, :HIERARCHYEVENT, fn -> nil end)
  def jstatic_set_HIERARCHYEVENT(value), do: JR.static_put(__MODULE__, :HIERARCHYEVENT, value)
def jstatic_INPUTEVENT(), do: JR.static_get(__MODULE__, :INPUTEVENT, fn -> nil end)
  def jstatic_set_INPUTEVENT(value), do: JR.static_put(__MODULE__, :INPUTEVENT, value)
def jstatic_INVOCATIONEVENT(), do: JR.static_get(__MODULE__, :INVOCATIONEVENT, fn -> nil end)
  def jstatic_set_INVOCATIONEVENT(value), do: JR.static_put(__MODULE__, :INVOCATIONEVENT, value)
def jstatic_ITEMEVENT(), do: JR.static_get(__MODULE__, :ITEMEVENT, fn -> nil end)
  def jstatic_set_ITEMEVENT(value), do: JR.static_put(__MODULE__, :ITEMEVENT, value)
def jstatic_PAINTEVENT(), do: JR.static_get(__MODULE__, :PAINTEVENT, fn -> nil end)
  def jstatic_set_PAINTEVENT(value), do: JR.static_put(__MODULE__, :PAINTEVENT, value)
def jstatic_TEXTEVENT(), do: JR.static_get(__MODULE__, :TEXTEVENT, fn -> nil end)
  def jstatic_set_TEXTEVENT(value), do: JR.static_put(__MODULE__, :TEXTEVENT, value)
def jstatic_WINDOWEVENT(), do: JR.static_get(__MODULE__, :WINDOWEVENT, fn -> nil end)
  def jstatic_set_WINDOWEVENT(value), do: JR.static_put(__MODULE__, :WINDOWEVENT, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :logging, fn -> jstatic_set_logging(BasicArrayListD.jnew()) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :GRAPHICSPAINT, fn -> jstatic_set_GRAPHICSPAINT(LOGGING.jnew("Graphics Paint")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :GRAPHICSCREATION, fn -> jstatic_set_GRAPHICSCREATION(LOGGING.jnew("Graphics Creation")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :GRAPHICSDELETION, fn -> jstatic_set_GRAPHICSDELETION(LOGGING.jnew("Graphics Deletion")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :LOADINGERROR, fn -> jstatic_set_LOADINGERROR(LOGGING.jnew("Loading Error")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :MENUEVENT, fn -> jstatic_set_MENUEVENT(LOGGING.jnew("Menu Action Event")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :MOUSEEVENT, fn -> jstatic_set_MOUSEEVENT(LOGGING.jnew("Mouse Action Event")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :KEYEVENT, fn -> jstatic_set_KEYEVENT(LOGGING.jnew("Keyboard Action Event")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :ACTIONEVENT, fn -> jstatic_set_ACTIONEVENT(LOGGING.jnew("Action Event")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :ADJUSTMENTEVENT, fn -> jstatic_set_ADJUSTMENTEVENT(LOGGING.jnew("Adjustment Action Event")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :COMPONENTEVENT, fn -> jstatic_set_COMPONENTEVENT(LOGGING.jnew("Component Action Event")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :CONTAINEREVENT, fn -> jstatic_set_CONTAINEREVENT(LOGGING.jnew("Container Action Event")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :FOCUSEVENT, fn -> jstatic_set_FOCUSEVENT(LOGGING.jnew("Focus Action Event")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :HIERARCHYEVENT, fn -> jstatic_set_HIERARCHYEVENT(LOGGING.jnew("Hierarchy Action Event")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :INPUTEVENT, fn -> jstatic_set_INPUTEVENT(LOGGING.jnew("Input Action Event")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :INVOCATIONEVENT, fn -> jstatic_set_INVOCATIONEVENT(LOGGING.jnew("Invocation Action Event")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :ITEMEVENT, fn -> jstatic_set_ITEMEVENT(LOGGING.jnew("Item Action Event")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :PAINTEVENT, fn -> jstatic_set_PAINTEVENT(LOGGING.jnew("Paint Action Event")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :TEXTEVENT, fn -> jstatic_set_TEXTEVENT(LOGGING.jnew("Text Action Event")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :WINDOWEVENT, fn -> jstatic_set_WINDOWEVENT(LOGGING.jnew("Window Action Event")) end)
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


  def jnew(p_value) when (is_binary(p_value) or is_nil(p_value)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_value)
    this
  end

  def jinit(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :name, p_value)
        JR.call(LOGGING.jstatic_logging(), :jm_add, [p_value])
    end)
  end


  def jm_contains(p_logType) do
    JR.class_init(__MODULE__)
    JR.call(LOGGING.jstatic_logging(), :jm_contains, [JR.call(p_logType, :jm_toString, [])])
  end


  def jm_toString(this) do
    _ = this
    JR.get(this, :name)
  end
end


