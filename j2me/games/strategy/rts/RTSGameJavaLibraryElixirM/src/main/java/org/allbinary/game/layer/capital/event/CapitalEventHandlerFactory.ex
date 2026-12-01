# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.layer.capital.event

defmodule CapitalEventHandlerFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 1), do: true
  def jstatic_method?(:jm_removeAll, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_capitalEventHandlerArray(), do: JR.static_get(__MODULE__, :capitalEventHandlerArray, fn -> JR.anew(10, nil) end)
  def jstatic_set_capitalEventHandlerArray(value), do: JR.static_put(__MODULE__, :capitalEventHandlerArray, value)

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


  # Java static initializers
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        JR.lset(f, :index, JR.int32(JR.alength(CapitalEventHandlerFactory.jstatic_capitalEventHandlerArray()) - 1))
        JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
            JR.aset(CapitalEventHandlerFactory.jstatic_capitalEventHandlerArray(), JR.lget(f, :index), CapitalEventHandler.jnew())
        end)
    end)
    nil
  end


  def jm_getInstance(p_groupInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :groupInterface, p_groupInterface)
        JR.lset(f, :groupId, JR.int32(JR.call(JR.lget(f, :groupInterface), :jm_getGroupId, [])))
        throw({:jreturn, JR.aget(CapitalEventHandlerFactory.jstatic_capitalEventHandlerArray(), JR.lget(f, :groupId))})
    end)
  end


  def jm_removeAll() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        JR.lset(f, :index, JR.int32(JR.alength(CapitalEventHandlerFactory.jstatic_capitalEventHandlerArray()) - 1))
        JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
            JR.call(JR.aget(CapitalEventHandlerFactory.jstatic_capitalEventHandlerArray(), JR.lget(f, :index)), :jm_removeAllListeners, [])
        end)
    end)
  end
end


