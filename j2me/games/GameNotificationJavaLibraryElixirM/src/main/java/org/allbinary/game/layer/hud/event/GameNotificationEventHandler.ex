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
# package org.allbinary.game.layer.hud.event

defmodule GameNotificationEventHandler do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicEventHandler
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(GameNotificationEventHandler.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :enabled, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :enabled, true)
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


  def jm_removeAllListeners(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.synchronized(JR.get(this, :lockObject), fn ->
            JR.lset(f, :eventListenerInterface, NullEventListener.jstatic_NULL_EVENT_LISTENER())
            l_list = JR.get(this, :eventListenerInterfaceList)
            if (JR.call(l_list, :jm_size, []) > 0) do
                JR.lset(f, :eventListenerInterface, JR.aget(JR.get(l_list, :objectArray), 0))
            end
            JR.scall(BasicEventHandler, :jm_removeAllListeners, [this])
            if (JR.lget(f, :eventListenerInterface) != NullEventListener.jstatic_NULL_EVENT_LISTENER()) do
                JR.call(this, :jm_addListenerInterface, [JR.lget(f, :eventListenerInterface)])
            end
        end)
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GameNotificationEventHandler.jstatic_instance()
  end


  def jm_process(this, p_eventObject, p_eventListenerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.get(this, :enabled) do
            throw({:jreturn, nil})
        end
        l_gameNotificationListenerInterface = p_eventListenerInterface
        JR.call(l_gameNotificationListenerInterface, :jm_onGameNotificationEvent, [p_eventObject])
    end)
  end
end


