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

defmodule RandomPatrolFlockingFiringAIFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [ArtificialIntelligenceInterfaceFactoryInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance(this, p_hashtable, p_ownerLayerInterface, p_gameInput) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_artificialIntelligenceInterface = JR.anew(2, nil)
        JR.aset(l_artificialIntelligenceInterface, 0, RandomPatrolAI.jnew(p_hashtable, p_ownerLayerInterface, p_gameInput))
        JR.aset(l_artificialIntelligenceInterface, 1, TimedFireAI.jnew(1800, p_ownerLayerInterface, p_gameInput))
        throw({:jreturn, ArrayAI.jnew(l_artificialIntelligenceInterface, p_ownerLayerInterface, p_gameInput)})
    end)
  end
end


