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

defmodule HealthBar do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: Paintable
  def jinterfaces(), do: [HealthListenerInterface]
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_paintThreed), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :animationInterface, nil)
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


  def jnew(p_layerInterface, p_healthInterface, p_animationInterface, p_direction) when is_integer(p_direction) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_layerInterface, p_healthInterface, p_animationInterface, p_direction)
    this
  end

  def jinit(this, p_layerInterface, p_healthInterface, p_animationInterface, p_direction) when is_integer(p_direction) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :layerInterface, p_layerInterface)
      JR.lset(f, :healthInterface, p_healthInterface)
      JR.lset(f, :animationInterface, p_animationInterface)
      JR.lset(f, :direction, p_direction)
      Paintable.jinit(this)
      jinitfields(this)
        JR.put(this, :allbinaryLayer, JR.lget(f, :layerInterface))
        JR.put(this, :animationInterface, JR.lget(f, :animationInterface))
        JR.put(this, :healthInterface, JR.lget(f, :healthInterface))
        JR.call(JR.get(this, :healthInterface), :jm_addListener, [this])
        JR.call(this, :jm_onHealthChange, [])
    end)
  end


  def jm_onHealthChange(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :animationInterface), :jm_onHealthChange, [JR.divide((JR.call(JR.get(this, :healthInterface), :jm_getHealth, []) * JR.call(JR.get(this, :allbinaryLayer), :jm_getWidth, [])), JR.call(JR.get(this, :healthInterface), :jm_getMaxHealth, []))])
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
        JR.call(JR.get(this, :animationInterface), :jm_paintXY, [JR.lget(f, :graphics), 0, 0])
    end)
  end


  def jm_paintThreed(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
        JR.call(JR.get(this, :animationInterface), :jm_paintThreedXYZ, [JR.lget(f, :graphics), 0, 0, 0])
    end)
  end
end


