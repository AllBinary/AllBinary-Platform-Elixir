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
# package org.allbinary.game.health

defmodule HealthBarFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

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

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance(this, p_layerInterface, p_healthInterface, p_location, p_direction) when is_integer(p_location) and is_integer(p_direction) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(OpenGLFeatureUtil.jm_getInstance(), :jm_isAnyThreed, []) do
            l_featuredAnimationInterfaceFactoryInterfaceFactory = FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance()
            l_healthBarAnimationInterfaceFactory = JR.call(l_featuredAnimationInterfaceFactoryInterfaceFactory, :jm_get, [Health.jstatic_NAME()])
            throw({:jreturn, HealthBar.jnew(p_layerInterface, p_healthInterface, JR.call(l_healthBarAnimationInterfaceFactory, :jm_getInstanceByLocation, [p_layerInterface, p_location]), p_direction)})
        else
            throw({:jreturn, HealthBar.jnew(p_layerInterface, p_healthInterface, HealthBarTwodAnimation.jnew(p_layerInterface, p_location), p_direction)})
        end
    end)
  end
end


