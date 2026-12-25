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

defmodule DiveAndDirectionalTrackingAIFactory do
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
      f = JR.frame()
      _ = f
        JR.lset(f, :visitorCanBeNull, JR.call(p_hashtable, :jm_get, [BasicAI.jstatic_AI_VISITOR()]))
        if (JR.lget(f, :visitorCanBeNull) == nil) do
            JR.lset(f, :visitorCanBeNull, ThrustAIVisitorFactory.jm_getInstance())
        end
        l_hashtable2 = JR.call(BasicProbabilityAIDataFactory.jnew(), :jm_getInstance, [])
        JR.call(l_hashtable2, :jm_put, [BasicAI.jstatic_AI_VISITOR(), LastKeyAIVisitorFactory.jm_getInstance()])
        l_artificialIntelligenceInterface = JR.call(BasicRandomAIFactory.jnew(), :jm_getInstance, [l_hashtable2, p_ownerLayerInterface, p_gameInput])
        throw({:jreturn, DiveAndDirectionalTrackingAI.jnew(p_ownerLayerInterface, l_artificialIntelligenceInterface, p_gameInput, JR.lget(f, :visitorCanBeNull))})
    end)
  end
end


