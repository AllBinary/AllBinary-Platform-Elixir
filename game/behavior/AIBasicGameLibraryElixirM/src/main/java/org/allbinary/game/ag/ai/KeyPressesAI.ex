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

defmodule KeyPressesAI do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicAI
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processAI), do: AllBinaryLayerManager
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :on, false)
    JR.put(this, :keys, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :on, true)
        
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
        BasicAI.jinit(this, p_ownerLayerInterface, p_gameInput)
        KeyPressesAI.jinitfields(this)
        JR.rput(this, :keys, JR.anew(JR.call(p_hashtable, :jm_size, []), nil))
        l_objectArray = JR.call(HashtableUtil.jm_getInstance(), :jm_getKeysAsArray, [p_hashtable])
        l_size = JR.alength(l_objectArray)
        (jloop_n71258 = fn jloop_n71258, l_index ->
          if (l_index < l_size) do
            JR.aset(JR.get(this, :keys), l_index, JR.call(p_hashtable, :jm_get, [JR.aget(l_objectArray, l_index)]))
            jloop_n71258.(jloop_n71258, JR.int32(l_index + 1))
          end
        end
        jloop_n71258.(jloop_n71258, 0))
    end)
  end


  def jm_processAI(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.get(this, :on) do
            (jloop_n71541 = fn jloop_n71541, l_index ->
              if (l_index < JR.alength(JR.get(this, :keys))) do
                JR.scall(BasicAI, :jm_processKeyAI, [this, JR.call(JR.aget(JR.get(this, :keys), l_index), :jm_intValue, [])])
                jloop_n71541.(jloop_n71541, JR.int32(l_index + 1))
              end
            end
            jloop_n71541.(jloop_n71541, 0))
        end
    end)
  end


  def jm_toggle(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(this, :jm_isOn, []) do
            __MODULE__.jm_setOn(this, false)
        else
            __MODULE__.jm_setOn(this, true)
        end
    end)
  end


  def jm_disable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_setOn(this, false)
    end)
  end


  def jm_enable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_setOn(this, true)
    end)
  end


  def jm_setOn(this, p_on) when is_boolean(p_on) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :on, p_on)
    end)
  end

  def jm_setOn(this, a1), do: JR.scall(BasicAI, :jm_setOn, [this, a1])


  def jm_isOn(this) do
    _ = this
    JR.get(this, :on)
  end
end


