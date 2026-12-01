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

defmodule NullAnimationFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jinterfaces(), do: [AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface]
  def jparam_type(:jm_getInstanceAnimation), do: Animation
  def jparam_type(:jm_setInitialScale), do: ScaleProperties
  def jparam_type(_), do: nil

def jstatic_NULL_NOT_FOR_USE_ANIMATION_FACTORY(), do: JR.static_get(__MODULE__, :NULL_NOT_FOR_USE_ANIMATION_FACTORY, fn -> NullAnimationFactory.jnew() end)
  def jstatic_set_NULL_NOT_FOR_USE_ANIMATION_FACTORY(value), do: JR.static_put(__MODULE__, :NULL_NOT_FOR_USE_ANIMATION_FACTORY, value)
def jstatic_NULL_ANIMATION_FACTORY(), do: JR.static_get(__MODULE__, :NULL_ANIMATION_FACTORY, fn -> NullAnimationFactory.jnew() end)
  def jstatic_set_NULL_ANIMATION_FACTORY(value), do: JR.static_put(__MODULE__, :NULL_ANIMATION_FACTORY, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :NULL_ANIMATION, nil)
    JR.put(this, :EMPTY_ARRAY, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :NULL_ANIMATION, NullAnimationFactory_Anon_NULL_ANIMATION_1.jnew())
        JR.put(this, :EMPTY_ARRAY, JR.anew(0, nil))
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


  def jm_getFactoryInstance() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, NullAnimationFactory.jstatic_NULL_ANIMATION_FACTORY()})
    end)
  end


  def jm_getInstance(this, p_instanceId) when is_integer(p_instanceId) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :instanceId, p_instanceId)
        throw({:jreturn, JR.get(this, :NULL_ANIMATION)})
    end)
  end


  def jm_getInstanceAnimation(this, p_animationInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :animationInterface, p_animationInterface)
        throw({:jreturn, JR.get(this, :NULL_ANIMATION)})
    end)
  end


  def jm_setInitialScale(this, p_scaleProperties) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :scaleProperties, p_scaleProperties)
        nil
    end)
  end
end


