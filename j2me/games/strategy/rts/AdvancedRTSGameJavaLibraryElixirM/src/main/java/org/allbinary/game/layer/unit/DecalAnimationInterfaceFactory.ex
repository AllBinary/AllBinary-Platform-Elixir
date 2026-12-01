# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer.unit

defmodule DecalAnimationInterfaceFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> DecalAnimationInterfaceFactory.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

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
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, DecalAnimationInterfaceFactory.jstatic_instance()})
    end)
  end


  def jm_getAnimationFactory(this, p_basicGameResources, p_basicColor) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :basicGameResources, p_basicGameResources)
      JR.lset(f, :basicColor, p_basicColor)
        JR.lset(f, :animationInterfaceFactoryInterface, nil)
        if (JR.lget(f, :basicColor) == JR.get(BasicColorFactory.jm_getInstance(), :RED)) do
            JR.lset(f, :animationInterfaceFactoryInterface, JR.call(FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance(), :jm_get, [JR.get(JR.lget(f, :basicGameResources), :RESOURCE)]))
        else
            JR.lset(f, :animationInterfaceFactoryInterface, NullRotationAnimationFactory.jm_getFactoryInstance())
        end
        throw({:jreturn, JR.lget(f, :animationInterfaceFactoryInterface)})
    end)
  end
end


