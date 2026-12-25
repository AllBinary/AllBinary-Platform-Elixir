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

defmodule TimedFireAI do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicAI
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processAI), do: AllBinaryLayerManager
  def jparam_type(_), do: nil

def jstatic_TIME(), do: JR.static_get(__MODULE__, :TIME, fn -> nil end)
  def jstatic_set_TIME(value), do: JR.static_put(__MODULE__, :TIME, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :TIME, fn -> jstatic_set_TIME(JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [1])) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :maxFireDelayTimeHelper, nil)
    JR.put(this, :delay, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :maxFireDelayTimeHelper, TimeDelayHelper.jnew(0))
        
    nil
  end


  def jnew(p_delay, p_ownerLayerInterface, p_gameInput) when is_integer(p_delay) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_delay, p_ownerLayerInterface, p_gameInput)
    this
  end

  def jinit(this, p_delay, p_ownerLayerInterface, p_gameInput) when is_integer(p_delay) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicAI.jinit(this, p_ownerLayerInterface, p_gameInput)
        TimedFireAI.jinitfields(this)
        JR.put(this, :delay, p_delay)
    end)
  end


  def jm_processAI(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_timeFiredInterface = JR.call(this, :jm_getOwnerLayerInterface, [])
        if (JR.call(JR.get(this, :maxFireDelayTimeHelper), :jm_isTime, [JR.get(GameTickTimeDelayHelperFactory.jm_getInstance(), :startTime)]) && (JR.add(JR.call(l_timeFiredInterface, :jm_getLastFireTime, []), JR.get(JR.get(this, :maxFireDelayTimeHelper), :delay)) < JR.call(JR.get(this, :maxFireDelayTimeHelper), :jm_getStartTime, []))) do
            JR.scall(BasicAI, :jm_processKeyAI, [this, MidpCanvas.jstatic_KEY_NUM1()])
            JR.rput(JR.get(this, :maxFireDelayTimeHelper), :delay, JR.get(this, :delay))
        end
    end)
  end
end


