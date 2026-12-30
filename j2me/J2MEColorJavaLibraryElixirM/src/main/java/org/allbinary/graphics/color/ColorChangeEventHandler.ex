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
# package org.allbinary.graphics.color

defmodule ColorChangeEventHandler do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicEventHandler
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_CLASS_LOCK_OBJECT(), do: JR.static_get(__MODULE__, :CLASS_LOCK_OBJECT, fn -> nil end)
  def jstatic_set_CLASS_LOCK_OBJECT(value), do: JR.static_put(__MODULE__, :CLASS_LOCK_OBJECT, value)
def jstatic_eventHandler(), do: JR.static_get(__MODULE__, :eventHandler, fn -> nil end)
  def jstatic_set_eventHandler(value), do: JR.static_put(__MODULE__, :eventHandler, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :CLASS_LOCK_OBJECT, fn -> jstatic_set_CLASS_LOCK_OBJECT(JObject.jnew()) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :eventHandler, fn -> jstatic_set_eventHandler(ColorChangeEventHandler.jnew()) end)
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


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      BasicEventHandler.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_getInstance() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        JR.synchronized(ColorChangeEventHandler.jstatic_CLASS_LOCK_OBJECT(), fn ->
            throw({:jreturn, ColorChangeEventHandler.jstatic_eventHandler()})
        end)
    end)
  end
end


