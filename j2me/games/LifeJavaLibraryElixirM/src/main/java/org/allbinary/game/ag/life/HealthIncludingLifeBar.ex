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
# package org.allbinary.game.ag.life

defmodule HealthIncludingLifeBar do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Paintable
  def jinterfaces(), do: [HealthListenerInterface]
  def jstatic_method?(:jm_createHealthIncludingLifeBar, 5), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_paintThreed), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :animationInterface, nil)
    JR.put(this, :life, nil)
    JR.put(this, :healthInterface, nil)
    JR.put(this, :allbinaryLayer, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jm_createHealthIncludingLifeBar(p_layerInterface, p_life, p_healthInterface, p_location, p_direction) when is_integer(p_location) and is_integer(p_direction) do
    HealthIncludingLifeBar.jnew(p_layerInterface, p_life, p_healthInterface, HealthBarTwodAnimation.jnew(p_layerInterface, p_location), p_direction)
  end

  def jm_createHealthIncludingLifeBar(a1, a2, a3, a4, a5), do: JR.scall(Paintable, :jm_createHealthIncludingLifeBar, [a1, a2, a3, a4, a5])


  def jnew(p_layerInterface, p_life, p_healthInterface, p_animationInterface, p_direction) when is_integer(p_direction) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_layerInterface, p_life, p_healthInterface, p_animationInterface, p_direction)
    this
  end

  def jinit(this, p_layerInterface, p_life, p_healthInterface, p_animationInterface, p_direction) when is_integer(p_direction) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      Paintable.jinit(this)
      jinitfields(this)
        JR.rput(this, :allbinaryLayer, p_layerInterface)
        JR.rput(this, :animationInterface, p_animationInterface)
        JR.rput(this, :life, p_life)
        JR.rput(this, :healthInterface, p_healthInterface)
        JR.call(JR.get(this, :healthInterface), :jm_addListener, [this])
        JR.call(this, :jm_onHealthChange, [])
    end)
  end


  def jm_onHealthChange(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :animationInterface), :jm_onHealthChange, [JR.idiv((JR.int32((JR.int32(JR.call(JR.get(this, :healthInterface), :jm_getHealth, []) + (JR.int32(JR.call(JR.get(this, :healthInterface), :jm_getMaxHealth, []) * JR.int32(JR.call(JR.get(this, :life), :jm_get, [])))))) * JR.call(JR.get(this, :allbinaryLayer), :jm_getWidth, []))), (JR.int32(JR.call(JR.get(this, :healthInterface), :jm_getMaxHealth, []) + (JR.int32(JR.call(JR.get(this, :healthInterface), :jm_getMaxHealth, []) * JR.int32(JR.call(JR.get(this, :life), :jm_getStartLives, [])))))))])
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :animationInterface), :jm_paintXY, [p_graphics, 0, 0])
    end)
  end


  def jm_paintThreed(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :animationInterface), :jm_paintThreedXYZ, [p_graphics, 0, 0, 0])
    end)
  end
end


