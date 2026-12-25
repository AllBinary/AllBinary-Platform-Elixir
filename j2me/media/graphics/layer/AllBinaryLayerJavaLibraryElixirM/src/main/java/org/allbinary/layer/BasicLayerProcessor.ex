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
# package org.allbinary.layer

defmodule BasicLayerProcessor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_add), do: AllBinaryLayer
  def jparam_type(:jm_process), do: AllBinaryLayerManager
  def jparam_type(_), do: nil

def jstatic_NULL_LAYER_PROCESSOR(), do: JR.static_get(__MODULE__, :NULL_LAYER_PROCESSOR, fn -> nil end)
  def jstatic_set_NULL_LAYER_PROCESSOR(value), do: JR.static_put(__MODULE__, :NULL_LAYER_PROCESSOR, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_LAYER_PROCESSOR, fn -> jstatic_set_NULL_LAYER_PROCESSOR(BasicLayerProcessor.jnew()) end)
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
        JR.rput(this, :list, BasicArrayListD.jnew())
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


  def jm_add(this, p_layerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :list), :jm_contains, [p_layerInterface]) do
            JR.call(JR.get(this, :list), :jm_add, [p_layerInterface])
        end
    end)
  end


  def jm_process(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", JR.get(CommonStrings.jm_getInstance(), :NOT_IMPLEMENTED))})
    end)
  end


  def jm_getList(this) do
    _ = this
    JR.get(this, :list)
  end
end


