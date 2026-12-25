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

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(MakeCountedPartsSingletonArrayFactory.jnew()) end)
    end)
    nil
  end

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
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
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


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    MakeCountedPartsSingletonArrayFactory.jstatic_instance()
  end


  def jm_getUpdated(this, p_partInterfaceArray) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.rput(this, :list, BasicArrayListD.jnew())
        (jloop_n69696 = fn jloop_n69696, l_index ->
          if (l_index < JR.alength(p_partInterfaceArray)) do
            JR.call(JR.get(this, :list), :jm_add, [JR.aget(p_partInterfaceArray, l_index)])
            jloop_n69696.(jloop_n69696, JR.int32(l_index + 1))
          end
        end
        jloop_n69696.(jloop_n69696, 0))
        l_countedBasicArrayList = JR.call(CountedPickedUpLayerInterfaceFactoryPool.jm_getInstance(), :jm_getList, [])
        JR.lset(f, :layerInterfaceFactoryInterface, nil)
        l_size = JR.call(l_countedBasicArrayList, :jm_size, [])
        (jloop_n69948 = fn jloop_n69948, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :layerInterfaceFactoryInterface, JR.aget(JR.get(l_countedBasicArrayList, :objectArray), l_index))
            JR.call(JR.get(this, :list), :jm_add, [CountedLayerInterfaceFactoryPart.jnew(0, JR.lget(f, :layerInterfaceFactoryInterface))])
            jloop_n69948.(jloop_n69948, JR.int32(l_index + 1))
          end
        end
        jloop_n69948.(jloop_n69948, 0))
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["Total Parts: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(JR.get(this, :list), :jm_size, [])])
        JR.call(l_stringBuffer, :jm_append, [" Counted: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(l_countedBasicArrayList, :jm_size, [])])
        l_commonStrings = CommonStrings.jm_getInstance()
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, JR.get(l_commonStrings, :GET_INSTANCE)])
        l_newPartInterfaceArray = JR.anew(JR.call(JR.get(this, :list), :jm_size, []), nil)
        l_newSize = JR.alength(l_newPartInterfaceArray)
        (jloop_n70551 = fn jloop_n70551, l_index ->
          if (l_index < l_newSize) do
            JR.aset(l_newPartInterfaceArray, l_index, JR.call(JR.get(this, :list), :jm_get, [l_index]))
            jloop_n70551.(jloop_n70551, JR.int32(l_index + 1))
          end
        end
        jloop_n70551.(jloop_n70551, 0))
        throw({:jreturn, l_newPartInterfaceArray})
    end)
  end
end


