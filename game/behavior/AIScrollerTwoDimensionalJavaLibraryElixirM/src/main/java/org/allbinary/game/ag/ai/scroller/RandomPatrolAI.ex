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

defmodule RandomPatrolAI do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasePatrolAI
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processAI), do: AllBinaryLayerManager
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :changedDirection, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :changedDirection, true)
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
        BasePatrolAI.jinit(this, p_hashtable, p_ownerLayerInterface, p_gameInput)
        RandomPatrolAI.jinitfields(this)
        __MODULE__.jm_updateRandomDistance(this)
    end)
  end


  def jm_updateRandomDistance(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :currentDistance, JR.call(MyRandomFactory.jm_getInstance(), :jm_getAbsoluteNextInt, [JR.call(JR.get(this, :maxDistance), :jm_intValue, [])]))
    end)
  end


  def jm_processAI(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(BasePatrolAI, :jm_update, [this])
        JR.scall(BasePatrolAI, :jm_processKeyAI, [this, JR.get(this, :keyDirection)])
        if JR.get(this, :changedDirection) do
            JR.scall(BasePatrolAI, :jm_processKeyAI, [this, MidpCanvas.jstatic_KEY_NUM1()])
            __MODULE__.jm_updateRandomDistance(this)
            JR.put(this, :changedDirection, false)
        end
    end)
  end


  def jm_nextDirection(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(BasePatrolAI, :jm_nextDirection, [this])
        JR.put(this, :changedDirection, true)
    end)
  end
end


