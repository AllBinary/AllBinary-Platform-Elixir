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

defmodule DownGameKeyEventHandler do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: DownGameKeyEventHandlerBase
  def jparam_type(:jm_removeListenerSingleThreaded), do: EventListenerInterface
  def jparam_type(:jm_removeListener), do: EventListenerInterface
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> DownGameKeyEventHandler.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)
def jstatic_instanceArray(), do: JR.static_get(__MODULE__, :instanceArray, fn -> JR.afrom([DownGameKeyEventHandlerBase.jnew(), DownGameKeyEventHandlerBase.jnew(), DownGameKeyEventHandlerBase.jnew(), DownGameKeyEventHandlerBase.jnew(), DownGameKeyEventHandlerBase.jnew(), DownGameKeyEventHandlerBase.jnew()]) end)
  def jstatic_set_instanceArray(value), do: JR.static_put(__MODULE__, :instanceArray, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :playerInputIdFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :playerInputIdFactory, LocalPlayerInputIdFactory.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, DownGameKeyEventHandler.jstatic_instance()})
    end)
  end


  def jm_getInstanceForDevice(this, p_deviceId) when is_integer(p_deviceId) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :deviceId, p_deviceId)
        JR.lset(f, :playerInputId, JR.call(JR.get(this, :playerInputIdFactory), :jm_getPlayerForDevice, [JR.lget(f, :deviceId)]))
        throw({:jreturn, JR.aget(DownGameKeyEventHandler.jstatic_instanceArray(), JR.lget(f, :playerInputId))})
    end)
  end

  def jm_getInstanceForDevice(this, a1), do: JR.scall(DownGameKeyEventHandlerBase, :jm_getInstanceForDevice, [this, a1])


  def jm_getInstanceForPlayer(this, p_playerInputId) when is_integer(p_playerInputId) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :playerInputId, p_playerInputId)
        throw({:jreturn, JR.aget(DownGameKeyEventHandler.jstatic_instanceArray(), JR.lget(f, :playerInputId))})
    end)
  end

  def jm_getInstanceForPlayer(this, a1), do: JR.scall(DownGameKeyEventHandlerBase, :jm_getInstanceForPlayer, [this, a1])


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      DownGameKeyEventHandlerBase.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_removeAllListeners(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(DownGameKeyEventHandlerBase, :jm_removeAllListeners, [this])
        JR.lset(f, :index, JR.int32(JR.alength(DownGameKeyEventHandler.jstatic_instanceArray()) - 1))
        JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
            JR.call(JR.aget(DownGameKeyEventHandler.jstatic_instanceArray(), JR.lget(f, :index)), :jm_removeAllListeners, [])
        end)
    end)
  end


  def jm_removeListenerSingleThreaded(this, p_eventListenerInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :eventListenerInterface, p_eventListenerInterface)
        JR.scall(DownGameKeyEventHandlerBase, :jm_removeListenerSingleThreaded, [this, JR.lget(f, :eventListenerInterface)])
        JR.lset(f, :index, JR.int32(JR.alength(DownGameKeyEventHandler.jstatic_instanceArray()) - 1))
        JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
            JR.call(JR.aget(DownGameKeyEventHandler.jstatic_instanceArray(), JR.lget(f, :index)), :jm_removeListenerSingleThreaded, [JR.lget(f, :eventListenerInterface)])
        end)
    end)
  end


  def jm_removeListener(this, p_eventListenerInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :eventListenerInterface, p_eventListenerInterface)
        JR.scall(DownGameKeyEventHandlerBase, :jm_removeListener, [this, JR.lget(f, :eventListenerInterface)])
        JR.lset(f, :index, JR.int32(JR.alength(DownGameKeyEventHandler.jstatic_instanceArray()) - 1))
        JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
            JR.call(JR.aget(DownGameKeyEventHandler.jstatic_instanceArray(), JR.lget(f, :index)), :jm_removeListener, [JR.lget(f, :eventListenerInterface)])
        end)
    end)
  end
end


