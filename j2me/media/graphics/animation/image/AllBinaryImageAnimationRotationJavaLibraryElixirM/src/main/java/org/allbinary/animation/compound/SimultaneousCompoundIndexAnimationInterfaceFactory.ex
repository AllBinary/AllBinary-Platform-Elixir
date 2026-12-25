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
# package org.allbinary.animation.compound

defmodule SimultaneousCompoundIndexAnimationInterfaceFactory do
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
    JR.put(this, :animationBehaviorFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_basicAnimationInterfaceFactoryInterfaceArray, p_animationBehaviorFactory) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_basicAnimationInterfaceFactoryInterfaceArray, p_animationBehaviorFactory)
    this
  end

  def jinit(this, p_basicAnimationInterfaceFactoryInterfaceArray, p_animationBehaviorFactory) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :basicAnimationInterfaceFactoryInterfaceArray, p_basicAnimationInterfaceFactoryInterfaceArray)
        JR.rput(this, :animationBehaviorFactory, p_animationBehaviorFactory)
    end)
  end


  def jm_getInstance(this, p_instanceId) when is_integer(p_instanceId) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_size = JR.alength(JR.get(this, :basicAnimationInterfaceFactoryInterfaceArray))
        l_animationInterfaceArray = JR.anew(l_size, nil)
        (jloop_n67796 = fn jloop_n67796, l_index ->
          if (l_index < l_size) do
            JR.aset(l_animationInterfaceArray, l_index, JR.call(JR.aget(JR.get(this, :basicAnimationInterfaceFactoryInterfaceArray), l_index), :jm_getInstance, [p_instanceId]))
            jloop_n67796.(jloop_n67796, JR.int32(l_index + 1))
          end
        end
        jloop_n67796.(jloop_n67796, 0))
        throw({:jreturn, JR.call(this, :jm_getOrCreate, [l_animationInterfaceArray])})
    end)
  end


  def jm_getOrCreate(this, p_animationInterfaceArray) do
    _ = this
    SimultaneousCompoundIndexAnimation.jnew(p_animationInterfaceArray, JR.call(JR.get(this, :animationBehaviorFactory), :jm_getOrCreateInstance, []))
  end


  def jm_getBasicAnimationInterfaceFactoryInterfaceArray(this) do
    _ = this
    JR.get(this, :basicAnimationInterfaceFactoryInterfaceArray)
  end


  def jm_setInitialScale(this, p_scaleProperties) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


