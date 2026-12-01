# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer.waypoint.event

defmodule WaypointEventHandlerFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 1), do: true
  def jstatic_method?(:jm_removeAll, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_eventHandlerArray(), do: JR.static_get(__MODULE__, :eventHandlerArray, fn -> JR.afrom([WaypointEventHandler.jnew(), WaypointEventHandler.jnew(), WaypointEventHandler.jnew(), WaypointEventHandler.jnew(), WaypointEventHandler.jnew(), WaypointEventHandler.jnew(), WaypointEventHandler.jnew(), WaypointEventHandler.jnew(), WaypointEventHandler.jnew(), WaypointEventHandler.jnew()]) end)
  def jstatic_set_eventHandlerArray(value), do: JR.static_put(__MODULE__, :eventHandlerArray, value)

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


  def jm_getInstance(p_groupInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :groupInterface, p_groupInterface)
        JR.lset(f, :groupId, JR.int32(JR.call(JR.lget(f, :groupInterface), :jm_getGroupId, [])))
        throw({:jreturn, JR.aget(WaypointEventHandlerFactory.jstatic_eventHandlerArray(), JR.lget(f, :groupId))})
    end)
  end


  def jm_removeAll() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        JR.lset(f, :index, JR.int32(JR.alength(WaypointEventHandlerFactory.jstatic_eventHandlerArray()) - 1))
        JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
            JR.call(JR.aget(WaypointEventHandlerFactory.jstatic_eventHandlerArray(), JR.lget(f, :index)), :jm_removeAllListeners, [])
        end)
    end)
  end
end


