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
# package org.allbinary.game.ag.ai.sequence

defmodule SequenceAI do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: ArrayAI
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processAI), do: AllBinaryLayerManager
  def jparam_type(_), do: nil

def jstatic_SEQUENCE_AI(), do: JR.static_get(__MODULE__, :SEQUENCE_AI, fn -> "Sequence AI" end)
  def jstatic_set_SEQUENCE_AI(value), do: JR.static_put(__MODULE__, :SEQUENCE_AI, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :index, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_artificialIntelligenceInterfaceArray, p_ownerLayerInterface, p_gameInput) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_artificialIntelligenceInterfaceArray, p_ownerLayerInterface, p_gameInput)
    this
  end

  def jinit(this, p_artificialIntelligenceInterfaceArray, p_ownerLayerInterface, p_gameInput) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        ArrayAI.jinit(this, p_artificialIntelligenceInterfaceArray, p_ownerLayerInterface, p_gameInput)
        SequenceAI.jinitfields(this)
    end)
  end


  def jm_processAI(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.aget(JR.call(this, :jm_getArtificialIntelligenceInterface, []), JR.get(this, :index)), :jm_processAI, [p_allBinaryLayerManager])
    end)
  end


  def jm_next(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.postinc(this, :index, 1)
        l_artificialIntelligenceInterface = JR.call(this, :jm_getSelectedArtificialIntelligenceInterface, [])
        if (JR.call(l_artificialIntelligenceInterface, :jm_getId, []) == ArtificialIntelligence.jstatic_AI_ID()) do
            l_artificialIntelligenceTransitionInterface = l_artificialIntelligenceInterface
            JR.call(l_artificialIntelligenceTransitionInterface, :jm_transition, [])
        end
    end)
  end


  def jm_getIndex(this) do
    _ = this
    JR.get(this, :index)
  end


  def jm_setIndex(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :index, p_index)
    end)
  end

  def jm_setIndex(this, a1), do: JR.scall(ArrayAI, :jm_setIndex, [this, a1])


  def jm_getSelectedArtificialIntelligenceInterface(this) do
    _ = this
    JR.aget(JR.call(this, :jm_getArtificialIntelligenceInterface, []), JR.get(this, :index))
  end


  def jm_getName(this) do
    _ = this
    SequenceAI.jstatic_SEQUENCE_AI()
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.scall(ArrayAI, :jm_toString, [this])])
        JR.call(l_stringBuffer, :jm_append, [" Selected AI: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [JR.call(this, :jm_getSelectedArtificialIntelligenceInterface, [])])])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


