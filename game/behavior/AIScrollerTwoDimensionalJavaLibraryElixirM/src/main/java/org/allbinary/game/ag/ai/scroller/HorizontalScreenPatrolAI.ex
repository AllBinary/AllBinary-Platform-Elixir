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
# package org.allbinary.game.ag.ai.scroller

defmodule HorizontalScreenPatrolAI do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicAI
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processAI), do: AllBinaryLayerManager
  def jparam_type(_), do: nil

def jstatic_SOUND(), do: JR.static_get(__MODULE__, :SOUND, fn -> nil end)
  def jstatic_set_SOUND(value), do: JR.static_put(__MODULE__, :SOUND, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SOUND, fn -> jstatic_set_SOUND(JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [433])) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :keyDirection, 0)
    JR.put(this, :displayInfoSingleton, nil)
    JR.put(this, :firingX, 0)
    JR.put(this, :firedIndex, 0)
    JR.put(this, :MAX_FIRE, 0)
    JR.put(this, :timeDelayHelper, nil)
    JR.put(this, :secondaryPlayerQueue, nil)
    JR.put(this, :sound, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :keyDirection, MidpCanvas.jstatic_LEFT())
        JR.rput(this, :displayInfoSingleton, DisplayInfoSingleton.jm_getInstance())
        JR.put(this, :firingX, JR.call(JR.get(this, :displayInfoSingleton), :jm_getLastHalfWidth, []))
        JR.put(this, :firedIndex, 0)
        JR.put(this, :MAX_FIRE, 28)
        JR.rput(this, :timeDelayHelper, TimeDelayHelper.jnew(240))
        JR.rput(this, :secondaryPlayerQueue, SecondaryPlayerQueueFactory.jm_getInstance())
        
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
        HorizontalScreenPatrolAI.jinitfields(this)
        JR.rput(this, :sound, JR.call(p_hashtable, :jm_get, [HorizontalScreenPatrolAI.jstatic_SOUND()]))
        if (JR.get(this, :sound) == nil) do
            throw({:jexception, JR.exception("Exception", "No Sound Provided!!")})
        end
    end)
  end


  def jm_processAI(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(BasicAI, :jm_processKeyAI, [this, JR.get(this, :keyDirection)])
        if JR.call(JR.get(this, :timeDelayHelper), :jm_isTimeTNT, []) do
            l_layerInterface = JR.call(this, :jm_getOwnerLayerInterface, [])
            l_currentOwnerLayerX = JR.call(l_layerInterface, :jm_getXP, [])
            if (l_currentOwnerLayerX < JR.int32(-JR.call(l_layerInterface, :jm_getWidth, []))) do
                l_y = JR.call(MyRandomFactory.jm_getInstance(), :jm_getAbsoluteNextIntAllowZero, [50])
                JR.call(l_layerInterface, :jm_setPosition, [JR.int32(JR.int32(JR.call(JR.get(this, :displayInfoSingleton), :jm_getLastWidth, []) + JR.call(l_layerInterface, :jm_getWidth, [])) + 50), l_y, JR.call(l_layerInterface, :jm_getZP, [])])
                JR.put(this, :firedIndex, 0)
                JR.put(this, :firingX, JR.int32(JR.call(JR.get(this, :displayInfoSingleton), :jm_getLastHalfWidth, []) + JR.call(MyRandomFactory.jm_getInstance(), :jm_getNextInt, [JR.call(JR.get(this, :displayInfoSingleton), :jm_getLastHalfWidth, [])])))
                JR.call(JR.get(this, :secondaryPlayerQueue), :jm_add, [JR.get(this, :sound)])
            end
            if ((l_currentOwnerLayerX < JR.get(this, :firingX)) && (l_currentOwnerLayerX > JR.int32(-JR.call(l_layerInterface, :jm_getWidth, [])))) do
                JR.scall(BasicAI, :jm_processKeyAI, [this, MidpCanvas.jstatic_KEY_NUM1()])
                l_gameLayerManager = p_allBinaryLayerManager
                JR.lset(f, :FIRE, Bitwise.bsr((JR.int32(JR.call(JR.call(l_gameLayerManager, :jm_getGameInfo, []), :jm_getCurrentLevel, []) + 12)), 2))
                if (JR.lget(f, :FIRE) > JR.get(this, :MAX_FIRE)) do
                    JR.lset(f, :FIRE, JR.get(this, :MAX_FIRE))
                end
                if (JR.get(this, :firedIndex) > JR.lget(f, :FIRE)) do
                    JR.put(this, :firedIndex, 0)
                    JR.put(this, :firingX, J.Integer.jstatic_MIN_VALUE())
                end
                JR.postinc(this, :firedIndex, 1, :int32)
            end
        end
    end)
  end


  def jm_nextDirection(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


