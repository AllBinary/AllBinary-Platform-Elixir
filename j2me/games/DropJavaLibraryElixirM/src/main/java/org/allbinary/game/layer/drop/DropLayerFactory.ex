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
# package org.allbinary.game.layer.drop

defmodule DropLayerFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_add), do: PickedUpLayerInterfaceFactoryInterface
  def jparam_type(_), do: nil

def jstatic_DROP_LAYER_FACTORY(), do: JR.static_get(__MODULE__, :DROP_LAYER_FACTORY, fn -> nil end)
  def jstatic_set_DROP_LAYER_FACTORY(value), do: JR.static_put(__MODULE__, :DROP_LAYER_FACTORY, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :DROP_LAYER_FACTORY, fn -> jstatic_set_DROP_LAYER_FACTORY(DropLayerFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :list, nil)
    JR.put(this, :basicArrayListUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :list, BasicArrayListD.jnew())
        JR.rput(this, :basicArrayListUtil, BasicArrayListUtil.jm_getInstance())
    nil
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :list), :jm_clear, [])
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    DropLayerFactory.jstatic_DROP_LAYER_FACTORY()
  end


  def jm_getSize(this) do
    _ = this
    JR.call(JR.get(this, :list), :jm_size, [])
  end


  def jm_getRandomInstance(this) do
    _ = this
    JR.call(JR.get(this, :basicArrayListUtil), :jm_getRandom, [JR.get(this, :list)])
  end


  def jm_add(this, p_layerInterfaceFactoryInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :list), :jm_add, [p_layerInterfaceFactoryInterface])
    end)
  end


  def jm_getList(this) do
    _ = this
    JR.get(this, :list)
  end
end


