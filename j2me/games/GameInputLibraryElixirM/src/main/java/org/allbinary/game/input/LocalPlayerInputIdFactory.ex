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
# package org.allbinary.game.input

defmodule LocalPlayerInputIdFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(LocalPlayerInputIdFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :MAX_NUMBER_OF_PLAYERS, 0)
    JR.put(this, :MAX_FAST_DEVICEID, 0)
    JR.put(this, :deviceIdToplayerId, nil)
    JR.put(this, :playerIdToDeviceId, nil)
    JR.put(this, :playersInPlay, nil)
    JR.put(this, :totalDevicesMapped, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :MAX_NUMBER_OF_PLAYERS, 6)
        JR.put(this, :MAX_FAST_DEVICEID, 65)
        JR.rput(this, :deviceIdToplayerId, JR.anew(JR.get(this, :MAX_FAST_DEVICEID), 0, "I"))
        JR.rput(this, :playerIdToDeviceId, JR.anew(JR.get(this, :MAX_NUMBER_OF_PLAYERS), 0, "I"))
        JR.rput(this, :playersInPlay, JR.anew(JR.get(this, :MAX_NUMBER_OF_PLAYERS), false, "Z"))
        JR.put(this, :totalDevicesMapped, 0)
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
      JObject.jinit(this)
      jinitfields(this)
        (jloop_n67710 = fn jloop_n67710, l_index ->
          if (l_index >= 0) do
            JR.aset(JR.get(this, :deviceIdToplayerId), l_index, -1)
            jloop_n67710.(jloop_n67710, JR.int32(l_index - 1))
          end
        end
        jloop_n67710.(jloop_n67710, JR.int32(JR.alength(JR.get(this, :deviceIdToplayerId)) - 1)))
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    LocalPlayerInputIdFactory.jstatic_instance()
  end


  def jm_getDeviceId(this, p_playerInputId) when is_integer(p_playerInputId) do
    _ = this
    JR.aget(JR.get(this, :playerIdToDeviceId), p_playerInputId)
  end


  def jm_getPlayerForDevice(this, p_deviceId) when is_integer(p_deviceId) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :index, 0)
        if (p_deviceId < JR.get(this, :MAX_FAST_DEVICEID)) do
            l_playerInputId = JR.aget(JR.get(this, :deviceIdToplayerId), p_deviceId)
            if (l_playerInputId != -1) do
                throw({:jreturn, l_playerInputId})
            end
        else
            JR.lset(f, :index, JR.int32(JR.get(this, :totalDevicesMapped) - 1))
            JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1, :int32) end, fn ->
                if (JR.aget(JR.get(this, :playerIdToDeviceId), JR.lget(f, :index)) == p_deviceId) do
                    throw({:jreturn, JR.lget(f, :index)})
                end
            end)
        end
        JR.lset(f, :index, JR.get(this, :totalDevicesMapped))
        if (p_deviceId < JR.get(this, :MAX_FAST_DEVICEID)) do
            JR.aset(JR.get(this, :deviceIdToplayerId), p_deviceId, JR.lget(f, :index))
        else
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Added DeviceId: "]), :jm_appendint, [p_deviceId]), :jm_append, [" beyond fast Id list"]), :jm_toString, []), this, "getPlayerForDevice"])
        end
        JR.aset(JR.get(this, :playerIdToDeviceId), JR.lget(f, :index), p_deviceId)
        JR.call(AnalogLocationInputFactory.jm_getInstance(), :jm_addPlayer, [JR.get(this, :totalDevicesMapped)])
        JR.postinc(this, :totalDevicesMapped, 1, :int32)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Added DeviceId: "]), :jm_appendint, [p_deviceId]), :jm_append, [" at: "]), :jm_appendint, [JR.lget(f, :index)]), :jm_append, [" Total: "]), :jm_appendint, [JR.get(this, :totalDevicesMapped)]), :jm_toString, []), this, "getPlayerForDevice"])
        throw({:jreturn, JR.lget(f, :index)})
    end)
  end


  def jm_getTotalDevicesInPlay(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :total, 0)
        (jloop_n68854 = fn jloop_n68854, l_index ->
          if (l_index >= 0) do
            if (JR.aget(JR.get(this, :playersInPlay), l_index) == true) do
                JR.lpostinc(f, :total, 1, :int32)
            end
            jloop_n68854.(jloop_n68854, JR.int32(l_index - 1))
          end
        end
        jloop_n68854.(jloop_n68854, JR.int32(JR.get(this, :totalDevicesMapped) - 1)))
        throw({:jreturn, JR.lget(f, :total)})
    end)
  end


  def jm_isPlayerInPlay(this, p_playerInputId) when is_integer(p_playerInputId) do
    _ = this
    JR.aget(JR.get(this, :playersInPlay), p_playerInputId)
  end


  def jm_setPlayerInPlay(this, p_playerInputId) when is_integer(p_playerInputId) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Setting PlayerInPlay with playerInputId: "]), :jm_appendint, [p_playerInputId]), :jm_toString, []), this, "setPlayerInPlay"])
        JR.aset(JR.get(this, :playersInPlay), p_playerInputId, true)
    end)
  end


  def jm_setPlayerOutOfPlay(this, p_playerInputId) when is_integer(p_playerInputId) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Setting PlayerOutOfPlay with playerInputId: "]), :jm_appendint, [p_playerInputId]), :jm_toString, []), this, "setPlayerOutOfPlay"])
        JR.aset(JR.get(this, :playersInPlay), p_playerInputId, false)
    end)
  end


  def jm_getPlayersInPlay(this) do
    _ = this
    JR.get(this, :playersInPlay)
  end
end


