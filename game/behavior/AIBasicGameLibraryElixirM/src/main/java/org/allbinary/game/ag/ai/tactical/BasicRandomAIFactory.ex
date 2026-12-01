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

  def jsuper(), do: JObject
  def jinterfaces(), do: [ArtificialIntelligenceInterfaceFactoryInterface]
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
      JR.lset(f, :hashtable, p_hashtable)
      JR.lset(f, :ownerLayerInterface, p_ownerLayerInterface)
      JR.lset(f, :gameInput, p_gameInput)
        JR.lset(f, :visitor, JR.call(JR.lget(f, :hashtable), :jm_get, [BasicAI.jstatic_AI_VISITOR()]))
        if (JR.lget(f, :visitor) == nil) do
            throw({:jexception, JR.exception("Exception", "No Visitor Provided")})
        end
        JR.lset(f, :inputProbability, JR.call(JR.lget(f, :hashtable), :jm_get, [InputProbability.jstatic_INPUT_PROBABILITY()]))
        throw({:jreturn, BasicRandomAI.jnew(JR.lget(f, :ownerLayerInterface), JR.lget(f, :gameInput), JR.lget(f, :inputProbability), JR.lget(f, :visitor))})
    end)
  end
end


