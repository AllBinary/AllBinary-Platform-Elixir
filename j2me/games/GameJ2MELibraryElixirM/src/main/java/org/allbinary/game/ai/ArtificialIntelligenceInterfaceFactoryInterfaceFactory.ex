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

defmodule ArtificialIntelligenceInterfaceFactoryInterfaceFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getInstanceFromCollection), do: ABHashtable
  def jparam_type(:jm_add), do: ArtificialIntelligenceInterfaceFactoryInterface
  def jparam_type(_), do: nil

def jstatic_SINGLETON(), do: JR.static_get(__MODULE__, :SINGLETON, fn -> nil end)
  def jstatic_set_SINGLETON(value), do: JR.static_put(__MODULE__, :SINGLETON, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SINGLETON, fn -> jstatic_set_SINGLETON(ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :list, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :list, JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getImmutableInstance, []))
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


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :list, BasicArrayListD.jnew())
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jstatic_SINGLETON()
  end


  def jm_getInstanceFromCollection(this, p_hashtable) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_typeInteger = JR.call(p_hashtable, :jm_get, [BasicAI.jstatic_ID()])
        l_type = JR.call(l_typeInteger, :jm_intValue, [])
        l_artificialIntelligenceInterfaceFactoryInterface = JR.aget(JR.get(JR.get(this, :list), :objectArray), JR.int32(l_type - 1))
        throw({:jreturn, l_artificialIntelligenceInterfaceFactoryInterface})
    end)
  end


  def jm_add(this, p_artificialIntelligenceInterfaceFactoryInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :list), :jm_add, [p_artificialIntelligenceInterfaceFactoryInterface])
    end)
  end
end


