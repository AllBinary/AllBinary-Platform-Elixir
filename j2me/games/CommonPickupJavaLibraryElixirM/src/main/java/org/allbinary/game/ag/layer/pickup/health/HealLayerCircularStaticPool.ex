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
# package org.allbinary.game.ag.layer.pickup.health

defmodule HealLayerCircularStaticPool do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AllBinaryLayerCircularPool
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_visit), do: AllBinaryLayer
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


  def jnew(p_allbinaryLayerFactoryInterface, p_total) when is_integer(p_total) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_allbinaryLayerFactoryInterface, p_total)
    this
  end

  def jinit(this, p_allbinaryLayerFactoryInterface, p_total) when is_integer(p_total) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      AllBinaryLayerCircularPool.jinit(this)
      jinitfields(this)
        JR.scall(AllBinaryLayerCircularPool, :jm_initAllBinaryLayerCircularPool, [this, p_allbinaryLayerFactoryInterface, p_total])
    end)
  end


  def jm_visit(this, p_sourceLayerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_healLayer = JR.call(this, :jm_getNextInstance, [])
        l_healthInterfaceCompositeInterface = p_sourceLayerInterface
        l_healthInterface = JR.call(l_healthInterfaceCompositeInterface, :jm_getHealthInterface, [])
        JR.call(l_healLayer, :jm_visit, [l_healthInterface])
    end)
  end
end


