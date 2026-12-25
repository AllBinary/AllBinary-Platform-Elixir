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
# package org.allbinary.game.layer.pickup

defmodule IconLayer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AllBinaryLayer
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_paintThreed), do: Graphics
  def jparam_type(_), do: nil

def jstatic_NULL_ICON_LAYER(), do: JR.static_get(__MODULE__, :NULL_ICON_LAYER, fn -> nil end)
  def jstatic_set_NULL_ICON_LAYER(value), do: JR.static_put(__MODULE__, :NULL_ICON_LAYER, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_ICON_LAYER, fn -> jstatic_set_NULL_ICON_LAYER(IconLayer.jnew(JR.call(NullAnimationFactory.jm_getFactoryInstance(), :jm_getInstance, [0]), 0, 0)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :animationInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_animationInterface, p_width, p_height) when is_integer(p_width) and is_integer(p_height) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_animationInterface, p_width, p_height)
    this
  end

  def jinit(this, p_animationInterface, p_width, p_height) when is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AllBinaryLayer.jinit(this, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), GameRectangle.jnew(JR.get(PointFactory.jm_getInstance(), :ZERO_ZERO), p_width, p_height), ViewPosition.jm_getInstanceD())
        IconLayer.jinitfields(this)
        JR.rput(this, :animationInterface, p_animationInterface)
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :animationInterface), :jm_paintXY, [p_graphics, JR.get(this, :x), JR.get(this, :y)])
    end)
  end


  def jm_paintThreed(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :animationInterface), :jm_paintThreedXYZ, [p_graphics, JR.get(this, :x), JR.get(this, :y), JR.get(this, :z)])
    end)
  end


  def jm_getAnimationInterface(this) do
    _ = this
    JR.get(this, :animationInterface)
  end
end


