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

defmodule IndependentVectorExplosionRotationAnimationFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [ProceduralAnimationInterfaceFactoryInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getInstanceAnimation), do: Animation
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :framePoints, nil)
    JR.put(this, :vectorInfo, nil)
    JR.put(this, :basicColor, nil)
    JR.put(this, :vectorAnimationFactoryInterface, nil)
    JR.put(this, :vectorExplosionGenerator, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :framePoints, JR.get(NullUtil.jm_getInstance(), :NULL_INT_ARRAY_ARRAY_ARRAY))
        
        
        
        JR.rput(this, :vectorExplosionGenerator, VectorExplosionGenerator.jm_getInstance())
    nil
  end


  def jnew(p_vectorInfo, p_basicColor, p_vectorAnimationFactoryInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_vectorInfo, p_basicColor, p_vectorAnimationFactoryInterface)
    this
  end

  def jinit(this, p_vectorInfo, p_basicColor, p_vectorAnimationFactoryInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :vectorInfo, p_vectorInfo)
        JR.rput(this, :basicColor, p_basicColor)
        JR.rput(this, :vectorAnimationFactoryInterface, p_vectorAnimationFactoryInterface)
        JR.call(this, :jm_init, [])
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :framePoints, JR.call(VectorRotationGenerator.jm_getInstance(), :jm_getInstance, [JR.get(this, :vectorInfo)]))
    end)
  end


  def jm_getInstanceAnimation(this, p_animationInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :frame, 0)
        if (p_animationInterface != nil) do
            l_rotationAnimationInterface = p_animationInterface
            JR.lset(f, :frame, JR.call(l_rotationAnimationInterface, :jm_getFrame, []))
        end
        l_points = JR.call(JR.get(this, :vectorExplosionGenerator), :jm_getInstance, [JR.aget(JR.get(this, :framePoints), JR.lget(f, :frame)), 6, JR.get(JR.get(this, :vectorExplosionGenerator), :ROTATION)])
        throw({:jreturn, JR.call(JR.get(this, :vectorAnimationFactoryInterface), :jm_getInstance, [l_points, JR.get(this, :basicColor)])})
    end)
  end
end


