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
# package org.allbinary.game.ag.ai.tactical

defmodule BasicRandomAIFactory do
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
        l_visitor = JR.call(p_hashtable, :jm_get, [BasicAI.jstatic_AI_VISITOR()])
        if (l_visitor == nil) do
            throw({:jexception, JR.exception("Exception", "No Visitor Provided")})
        end
        l_inputProbability = JR.call(p_hashtable, :jm_get, [InputProbability.jstatic_INPUT_PROBABILITY()])
        throw({:jreturn, BasicRandomAI.jnew(p_ownerLayerInterface, p_gameInput, l_inputProbability, l_visitor)})
    end)
  end
end


