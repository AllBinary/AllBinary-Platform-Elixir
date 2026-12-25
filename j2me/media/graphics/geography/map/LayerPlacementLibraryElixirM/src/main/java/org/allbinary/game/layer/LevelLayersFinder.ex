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
# package org.allbinary.game.layer

defmodule LevelLayersFinder do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_get), do: ABHashtable
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(LevelLayersFinder.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :enumerationUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :enumerationUtil, EnumerationUtil.jm_getInstance())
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


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    LevelLayersFinder.jstatic_instance()
  end


  def jm_get(this, p_hashtable) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_smallIntegerSingletonFactory = SmallIntegerSingletonFactory.jm_getInstance()
        l_list = BasicArrayListD.jnew()
        l_enumeration = JR.call(p_hashtable, :jm_keys, [])
        JR.lset(f, :layerHashtableCanBeNull, nil)
        JR.lset(f, :integerCanBeNull, nil)
        JR.lset(f, :cachedIntegerCanBeNull, nil)
        JR.jwhile(fn -> JR.call(JR.get(this, :enumerationUtil), :jm_hasMoreElements, [l_enumeration]) end, fn ->
            JR.lset(f, :layerHashtableCanBeNull, JR.call(p_hashtable, :jm_get, [JR.call(JR.get(this, :enumerationUtil), :jm_nextElement, [l_enumeration])]))
            JR.lset(f, :integerCanBeNull, JR.call(JR.lget(f, :layerHashtableCanBeNull), :jm_get, [Layer.jstatic_ID()]))
            JR.lset(f, :cachedIntegerCanBeNull, JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [JR.call(JR.lget(f, :integerCanBeNull), :jm_intValue, [])]))
            if !JR.call(l_list, :jm_contains, [JR.lget(f, :cachedIntegerCanBeNull)]) do
                JR.call(l_list, :jm_add, [JR.lget(f, :cachedIntegerCanBeNull)])
            end
        end)
        throw({:jreturn, l_list})
    end)
  end
end


