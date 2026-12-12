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
# package org.allbinary.game.ag.ai

defmodule MultiKeyPressesAI do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: KeyPressesAI
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processAI), do: AllBinaryLayerManager
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :toggleTimeHelper, nil)
    JR.put(this, :gameTickTimeDelayHelper, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :toggleTimeHelper, TimeDelayHelper.jnew(600))
        JR.put(this, :gameTickTimeDelayHelper, GameTickTimeDelayHelperFactory.jm_getInstance())
    nil
  end


  def jnew(p_hashtable, p_ownerLayerInterface, p_gameInput) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_hashtable, p_ownerLayerInterface, p_gameInput)
    this
  end

  def jinit(this, p_hashtable, p_ownerLayerInterface, p_gameInput) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        KeyPressesAI.jinit(this, p_hashtable, p_ownerLayerInterface, p_gameInput)
        MultiKeyPressesAI.jinitfields(this)
        JR.call(this, :jm_update, [])
    end)
  end


  def jm_processAI(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_gameInput = JR.call(this, :jm_getGameInput, [])
        l_keys = JR.get(this, :keys)
        l_size = JR.alength(l_keys)
        if JR.call(this, :jm_isOn, []) do
            (jloop_n66538 = fn jloop_n66538, l_index ->
              if (l_index < l_size) do
                JR.lset(f, :key, JR.call(JR.aget(l_keys, l_index), :jm_intValue, []))
                if (JR.lget(f, :key) != -1) do
                    JR.call(l_gameInput, :jm_add, [JR.call(JR.get(this, :gameKeyEventFactory), :jm_getInstanceForKey, [this, JR.lget(f, :key)])])
                end
                jloop_n66538.(jloop_n66538, JR.int32(l_index + 1))
              end
            end
            jloop_n66538.(jloop_n66538, 0))
        else
            (jloop_n66317 = fn jloop_n66317, l_index ->
              if (l_index < l_size) do
                JR.lset(f, :key, JR.call(JR.aget(l_keys, l_index), :jm_intValue, []))
                if (JR.lget(f, :key) != -1) do
                    JR.call(l_gameInput, :jm_addForRemoval, [JR.call(JR.get(this, :gameKeyEventFactory), :jm_getInstanceForKey, [this, JR.lget(f, :key)])])
                end
                jloop_n66317.(jloop_n66317, JR.int32(l_index + 1))
              end
            end
            jloop_n66317.(jloop_n66317, 0))
        end
    end)
  end


  def jm_toggle(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :toggleTimeHelper), :jm_isTime, [JR.get(JR.get(this, :gameTickTimeDelayHelper), :startTime)]) do
            JR.scall(KeyPressesAI, :jm_toggle, [this])
            JR.call(this, :jm_update, [])
        end
    end)
  end


  def jm_disable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :toggleTimeHelper), :jm_isTime, [JR.get(JR.get(this, :gameTickTimeDelayHelper), :startTime)]) do
            JR.scall(KeyPressesAI, :jm_disable, [this])
            JR.call(this, :jm_update, [])
        end
    end)
  end


  def jm_enable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :toggleTimeHelper), :jm_isTime, [JR.get(JR.get(this, :gameTickTimeDelayHelper), :startTime)]) do
            JR.scall(KeyPressesAI, :jm_enable, [this])
            JR.call(this, :jm_update, [])
        end
    end)
  end
end


