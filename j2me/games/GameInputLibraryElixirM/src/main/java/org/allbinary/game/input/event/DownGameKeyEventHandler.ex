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

  def jrc(), do: 1
  def jsuper(), do: DownGameKeyEventHandlerBase
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_removeListenerSingleThreaded), do: EventListenerInterface
  def jparam_type(:jm_removeListener), do: EventListenerInterface
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)
def jstatic_instanceArray(), do: JR.static_get(__MODULE__, :instanceArray, fn -> nil end)
  def jstatic_set_instanceArray(value), do: JR.static_put(__MODULE__, :instanceArray, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(DownGameKeyEventHandler.jnew()) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instanceArray, fn -> jstatic_set_instanceArray(JR.afrom([DownGameKeyEventHandlerBase.jnew(), DownGameKeyEventHandlerBase.jnew(), DownGameKeyEventHandlerBase.jnew(), DownGameKeyEventHandlerBase.jnew(), DownGameKeyEventHandlerBase.jnew(), DownGameKeyEventHandlerBase.jnew()])) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :playerInputIdFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :playerInputIdFactory, LocalPlayerInputIdFactory.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    DownGameKeyEventHandler.jstatic_instance()
  end


  def jm_getInstanceForDevice(this, p_deviceId) when is_integer(p_deviceId) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_playerInputId = JR.call(JR.get(this, :playerInputIdFactory), :jm_getPlayerForDevice, [p_deviceId])
        throw({:jreturn, JR.aget(DownGameKeyEventHandler.jstatic_instanceArray(), l_playerInputId)})
    end)
  end

  def jm_getInstanceForDevice(this, a1), do: JR.scall(DownGameKeyEventHandlerBase, :jm_getInstanceForDevice, [this, a1])


  def jm_getInstanceForPlayer(this, p_playerInputId) when is_integer(p_playerInputId) do
    _ = this
    JR.aget(DownGameKeyEventHandler.jstatic_instanceArray(), p_playerInputId)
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
      _ = nil
        JR.scall(DownGameKeyEventHandlerBase, :jm_removeAllListeners, [this])
        (jloop_n67548 = fn jloop_n67548, l_index ->
          if (l_index >= 0) do
            JR.call(JR.aget(DownGameKeyEventHandler.jstatic_instanceArray(), l_index), :jm_removeAllListeners, [])
            jloop_n67548.(jloop_n67548, JR.int32(l_index - 1))
          end
        end
        jloop_n67548.(jloop_n67548, JR.int32(JR.alength(DownGameKeyEventHandler.jstatic_instanceArray()) - 1)))
    end)
  end


  def jm_removeListenerSingleThreaded(this, p_eventListenerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(DownGameKeyEventHandlerBase, :jm_removeListenerSingleThreaded, [this, p_eventListenerInterface])
        (jloop_n67749 = fn jloop_n67749, l_index ->
          if (l_index >= 0) do
            JR.call(JR.aget(DownGameKeyEventHandler.jstatic_instanceArray(), l_index), :jm_removeListenerSingleThreaded, [p_eventListenerInterface])
            jloop_n67749.(jloop_n67749, JR.int32(l_index - 1))
          end
        end
        jloop_n67749.(jloop_n67749, JR.int32(JR.alength(DownGameKeyEventHandler.jstatic_instanceArray()) - 1)))
    end)
  end


  def jm_removeListener(this, p_eventListenerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            JR.scall(DownGameKeyEventHandlerBase, :jm_removeListener, [this, p_eventListenerInterface])
            (jloop_n67989 = fn jloop_n67989, l_index ->
              if (l_index >= 0) do
                JR.call(JR.aget(DownGameKeyEventHandler.jstatic_instanceArray(), l_index), :jm_removeListener, [p_eventListenerInterface])
                jloop_n67989.(jloop_n67989, JR.int32(l_index - 1))
              end
            end
            jloop_n67989.(jloop_n67989, JR.int32(JR.alength(DownGameKeyEventHandler.jstatic_instanceArray()) - 1)))
        end)
    end)
  end
end


