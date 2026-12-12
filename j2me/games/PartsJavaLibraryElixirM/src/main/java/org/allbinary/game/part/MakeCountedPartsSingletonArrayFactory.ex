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
# package org.allbinary.game.part

defmodule MakeCountedPartsSingletonArrayFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> MakeCountedPartsSingletonArrayFactory.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :list, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :list, JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getImmutableInstance, []))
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
    MakeCountedPartsSingletonArrayFactory.jstatic_instance()
  end


  def jm_getUpdated(this, p_partInterfaceArray) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.put(this, :list, BasicArrayListD.jnew())
        (jloop_n66116 = fn jloop_n66116, l_index ->
          if (l_index < JR.alength(p_partInterfaceArray)) do
            JR.call(JR.get(this, :list), :jm_add, [JR.aget(p_partInterfaceArray, l_index)])
            jloop_n66116.(jloop_n66116, JR.int32(l_index + 1))
          end
        end
        jloop_n66116.(jloop_n66116, 0))
        l_countedBasicArrayList = JR.call(CountedPickedUpLayerInterfaceFactoryPool.jm_getInstance(), :jm_getList, [])
        JR.lset(f, :layerInterfaceFactoryInterface, nil)
        l_size = JR.call(l_countedBasicArrayList, :jm_size, [])
        (jloop_n66368 = fn jloop_n66368, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :layerInterfaceFactoryInterface, JR.aget(JR.get(l_countedBasicArrayList, :objectArray), l_index))
            JR.call(JR.get(this, :list), :jm_add, [CountedLayerInterfaceFactoryPart.jnew(0, JR.lget(f, :layerInterfaceFactoryInterface))])
            jloop_n66368.(jloop_n66368, JR.int32(l_index + 1))
          end
        end
        jloop_n66368.(jloop_n66368, 0))
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["Total Parts: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(JR.get(this, :list), :jm_size, [])])
        JR.call(l_stringBuffer, :jm_append, [" Counted: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(l_countedBasicArrayList, :jm_size, [])])
        l_commonStrings = CommonStrings.jm_getInstance()
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, JR.get(l_commonStrings, :GET_INSTANCE)])
        l_newPartInterfaceArray = JR.anew(JR.call(JR.get(this, :list), :jm_size, []), nil)
        l_newSize = JR.alength(l_newPartInterfaceArray)
        (jloop_n66971 = fn jloop_n66971, l_index ->
          if (l_index < l_newSize) do
            JR.aset(l_newPartInterfaceArray, l_index, JR.call(JR.get(this, :list), :jm_get, [l_index]))
            jloop_n66971.(jloop_n66971, JR.int32(l_index + 1))
          end
        end
        jloop_n66971.(jloop_n66971, 0))
        throw({:jreturn, l_newPartInterfaceArray})
    end)
  end
end


