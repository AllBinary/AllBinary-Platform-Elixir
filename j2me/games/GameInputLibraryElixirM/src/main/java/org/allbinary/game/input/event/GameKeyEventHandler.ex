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
# package org.allbinary.game.input.event

defmodule GameKeyEventHandler do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addListener), do: EventListenerInterface
  def jparam_type(:jm_removeListener), do: EventListenerInterface
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(GameKeyEventHandler.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :lockObject, nil)
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :pressGameKeyEventHandler, nil)
    JR.put(this, :upGameKeyEventHandler, nil)
    JR.put(this, :downGameKeyEventHandler, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :lockObject, SynchObject.jnew())
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :pressGameKeyEventHandler, PressGameKeyEventHandler.jm_getInstance())
        JR.rput(this, :upGameKeyEventHandler, UpGameKeyEventHandler.jm_getInstance())
        JR.rput(this, :downGameKeyEventHandler, DownGameKeyEventHandler.jm_getInstance())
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
    GameKeyEventHandler.jstatic_instance()
  end


  def jm_removeAllListeners(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            JR.call(JR.get(this, :pressGameKeyEventHandler), :jm_removeAllListeners, [])
            JR.call(JR.get(this, :upGameKeyEventHandler), :jm_removeAllListeners, [])
            JR.call(JR.get(this, :downGameKeyEventHandler), :jm_removeAllListeners, [])
        end)
    end)
  end


  def jm_addListenerForPlayer(this, p_eventListenerInterface, p_playerInputId) when is_integer(p_playerInputId) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(p_eventListenerInterface, :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :ADD_LISTENER)])
        JR.call(JR.get(this, :pressGameKeyEventHandler), :jm_addListenerSingleThreaded, [p_eventListenerInterface])
        JR.call(JR.call(JR.get(this, :upGameKeyEventHandler), :jm_getInstanceForPlayer, [p_playerInputId]), :jm_addListenerSingleThreaded, [p_eventListenerInterface])
        JR.call(JR.call(JR.get(this, :downGameKeyEventHandler), :jm_getInstanceForPlayer, [p_playerInputId]), :jm_addListenerSingleThreaded, [p_eventListenerInterface])
    end)
  end


  def jm_addListener(this, p_eventListenerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(p_eventListenerInterface, :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :ADD_LISTENER)])
        JR.call(JR.get(this, :pressGameKeyEventHandler), :jm_addListenerSingleThreaded, [p_eventListenerInterface])
        JR.call(JR.get(this, :upGameKeyEventHandler), :jm_addListenerSingleThreaded, [p_eventListenerInterface])
        JR.call(JR.get(this, :downGameKeyEventHandler), :jm_addListenerSingleThreaded, [p_eventListenerInterface])
    end)
  end


  def jm_removeListener(this, p_eventListenerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(p_eventListenerInterface, :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :REMOVE_LISTENER)])
        JR.call(JR.get(this, :pressGameKeyEventHandler), :jm_removeListenerSingleThreaded, [p_eventListenerInterface])
        JR.call(JR.get(this, :upGameKeyEventHandler), :jm_removeListenerSingleThreaded, [p_eventListenerInterface])
        JR.call(JR.get(this, :downGameKeyEventHandler), :jm_removeListenerSingleThreaded, [p_eventListenerInterface])
    end)
  end
end


