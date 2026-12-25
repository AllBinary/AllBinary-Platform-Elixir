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
# package org.allbinary.game.ai

defmodule BasicAI do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ArtificialIntelligence
  def jinterfaces(), do: [GameKeyEventSourceInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processAI), do: AllBinaryLayerManager
  def jparam_type(_), do: nil

def jstatic_AI_VISITOR(), do: JR.static_get(__MODULE__, :AI_VISITOR, fn -> nil end)
  def jstatic_set_AI_VISITOR(value), do: JR.static_put(__MODULE__, :AI_VISITOR, value)
def jstatic_ID(), do: JR.static_get(__MODULE__, :ID, fn -> nil end)
  def jstatic_set_ID(value), do: JR.static_put(__MODULE__, :ID, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :AI_VISITOR, fn -> jstatic_set_AI_VISITOR(JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [2])) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :ID, fn -> jstatic_set_ID(JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [1])) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :gameKeyEventFactory, nil)
    JR.put(this, :ownerLayerInterface, nil)
    JR.put(this, :gameInput, nil)
    JR.put(this, :lastKey, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :gameKeyEventFactory, GameKeyEventFactory.jm_getInstance())
        
        
        JR.put(this, :lastKey, -1)
    nil
  end


  def jnew(p_ownerLayerInterface, p_gameInput) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_ownerLayerInterface, p_gameInput)
    this
  end

  def jinit(this, p_ownerLayerInterface, p_gameInput) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      ArtificialIntelligence.jinit(this)
      jinitfields(this)
        JR.rput(this, :ownerLayerInterface, p_ownerLayerInterface)
        JR.rput(this, :gameInput, p_gameInput)
    end)
  end


  def jm_processAI(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED))})
    end)
  end


  def jm_processKeyAI(this, p_key) when is_integer(p_key) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_key != -1) do
            JR.call(JR.get(this, :gameInput), :jm_add, [JR.call(JR.get(this, :gameKeyEventFactory), :jm_getInstanceForKey, [this, p_key])])
        end
    end)
  end

  def jm_processKeyAI(this, a1), do: JR.scall(ArtificialIntelligence, :jm_processKeyAI, [this, a1])


  def jm_setLastKey(this, p_lastKey) when is_integer(p_lastKey) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :lastKey, p_lastKey)
    end)
  end

  def jm_setLastKey(this, a1), do: JR.scall(ArtificialIntelligence, :jm_setLastKey, [this, a1])


  def jm_getLastKey(this) do
    _ = this
    JR.get(this, :lastKey)
  end


  def jm_getOwnerLayerInterface(this) do
    _ = this
    JR.get(this, :ownerLayerInterface)
  end


  def jm_getGameInput(this) do
    _ = this
    JR.get(this, :gameInput)
  end


  def jm_getName(this) do
    _ = this
    JR.class_name(this)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :NEW_LINE)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [" LastKey: "])
        JR.call(l_stringBuffer, :jm_append, [CanvasUtil.jm_getKeyName(JR.call(this, :jm_getLastKey, []))])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_getSourceId(this) do
    _ = this
    1
  end
end


