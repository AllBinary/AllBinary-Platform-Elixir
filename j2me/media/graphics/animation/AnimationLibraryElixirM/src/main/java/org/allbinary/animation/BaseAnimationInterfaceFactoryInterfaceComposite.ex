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
# package org.allbinary.animation

defmodule BaseAnimationInterfaceFactoryInterfaceComposite do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [AnimationInterfaceFactoryInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setInitialScale), do: ScaleProperties
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :basicAnimationInterfaceFactoryInterfaceArray, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_basicAnimationInterfaceFactoryInterfaceArray) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_basicAnimationInterfaceFactoryInterfaceArray)
    this
  end

  def jinit(this, p_basicAnimationInterfaceFactoryInterfaceArray) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :basicAnimationInterfaceFactoryInterfaceArray, p_basicAnimationInterfaceFactoryInterfaceArray)
    end)
  end


  def jm_getInstance(this, p_instanceId) when is_integer(p_instanceId) do
    _ = this
    JR.call(NullAnimationFactory.jm_getFactoryInstance(), :jm_getInstance, [0])
  end


  def jm_getBasicAnimationInterfaceFactoryInterfaceArray(this) do
    _ = this
    JR.get(this, :basicAnimationInterfaceFactoryInterfaceArray)
  end


  def jm_setBasicAnimationInterfaceFactoryInterfaceArray(this, p_basicAnimationInterfaceFactoryInterfaceArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :basicAnimationInterfaceFactoryInterfaceArray, p_basicAnimationInterfaceFactoryInterfaceArray)
    end)
  end


  def jm_setInitialScale(this, p_scaleProperties) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


