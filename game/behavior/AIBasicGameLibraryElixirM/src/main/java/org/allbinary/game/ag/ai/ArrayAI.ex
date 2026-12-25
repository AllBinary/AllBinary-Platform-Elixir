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

defmodule ArrayAI do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicAI
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processAI), do: AllBinaryLayerManager
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :artificialIntelligenceInterfaceArray, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_artificialIntelligenceInterface, p_ownerLayerInterface, p_gameInput) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_artificialIntelligenceInterface, p_ownerLayerInterface, p_gameInput)
    this
  end

  def jinit(this, p_artificialIntelligenceInterface, p_ownerLayerInterface, p_gameInput) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicAI.jinit(this, p_ownerLayerInterface, p_gameInput)
        ArrayAI.jinitfields(this)
        JR.rput(this, :artificialIntelligenceInterfaceArray, p_artificialIntelligenceInterface)
    end)
  end


  def jm_processAI(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_size = JR.alength(JR.get(this, :artificialIntelligenceInterfaceArray))
        (jloop_n70263 = fn jloop_n70263, l_index ->
          if (l_index < l_size) do
            JR.call(JR.aget(JR.get(this, :artificialIntelligenceInterfaceArray), l_index), :jm_processAI, [p_allBinaryLayerManager])
            jloop_n70263.(jloop_n70263, JR.int32(l_index + 1))
          end
        end
        jloop_n70263.(jloop_n70263, 0))
    end)
  end


  def jm_getArtificialIntelligenceInterface(this) do
    _ = this
    JR.get(this, :artificialIntelligenceInterfaceArray)
  end
end


