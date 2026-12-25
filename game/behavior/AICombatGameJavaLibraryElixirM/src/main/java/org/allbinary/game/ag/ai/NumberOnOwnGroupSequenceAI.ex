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

defmodule NumberOnOwnGroupSequenceAI do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: SequenceAI
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processAI), do: AllBinaryLayerManager
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :numberOnSameTeam, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_numberOnSameTeam, p_artificialIntelligenceInterface, p_ownerLayerInterface, p_gameInput) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_numberOnSameTeam, p_artificialIntelligenceInterface, p_ownerLayerInterface, p_gameInput)
    this
  end

  def jinit(this, p_numberOnSameTeam, p_artificialIntelligenceInterface, p_ownerLayerInterface, p_gameInput) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        SequenceAI.jinit(this, p_artificialIntelligenceInterface, p_ownerLayerInterface, p_gameInput)
        NumberOnOwnGroupSequenceAI.jinitfields(this)
        JR.rput(this, :numberOnSameTeam, p_numberOnSameTeam)
    end)
  end


  def jm_processAI(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_layerInterface = JR.call(this, :jm_getOwnerLayerInterface, [])
        l_index = JR.call(this, :jm_getIndex, [])
        if (JR.alength(JR.get(this, :numberOnSameTeam)) > l_index) do
            l_size = JR.call(GroupLayerManagerListener.jm_getInstance(), :jm_getGroupSizeFromInterface, [l_layerInterface])
            if (JR.call(JR.aget(JR.get(this, :numberOnSameTeam), l_index), :jm_intValue, []) > l_size) do
                JR.call(this, :jm_next, [])
            end
        end
        JR.scall(SequenceAI, :jm_processAI, [this, p_allBinaryLayerManager])
    end)
  end
end


