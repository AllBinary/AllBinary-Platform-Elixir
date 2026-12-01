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
# package org.allbinary.logic.util.event.handler

defmodule BasicEventHandlerInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jparam_type(:jm_addListenerInterface), do: EventListenerInterface
  def jparam_type(:jm_addListeners), do: BasicArrayList
  def jparam_type(:jm_fireEvent), do: AllBinaryEventObject
  def jparam_type(:jm_removeListener), do: EventListenerInterface
  def jparam_type(_), do: nil



  def jm_addListenerInterface(this, p_eventListenerInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :eventListenerInterface, p_eventListenerInterface)
      throw({:jexception, JR.exception("AbstractMethodError", "addListenerInterface")})
    end)
  end


  def jm_addListeners(this, p_basicArrayList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :basicArrayList, p_basicArrayList)
      throw({:jexception, JR.exception("AbstractMethodError", "addListeners")})
    end)
  end


  def jm_fireEvent(this, p_eventObject) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :eventObject, p_eventObject)
      throw({:jexception, JR.exception("AbstractMethodError", "fireEvent")})
    end)
  end


  def jm_removeAllListeners(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "removeAllListeners")})
    end)
  end


  def jm_removeListener(this, p_eventListenerInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :eventListenerInterface, p_eventListenerInterface)
      throw({:jexception, JR.exception("AbstractMethodError", "removeListener")})
    end)
  end
end


