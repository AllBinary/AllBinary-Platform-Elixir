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
# package org.allbinary.game.graphics.hud

defmodule HudGraphicsPosition do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setPoint), do: GPoint
  def jparam_type(_), do: nil

def jstatic_NULL_HUD_GRAPHICS_POSITION(), do: JR.static_get(__MODULE__, :NULL_HUD_GRAPHICS_POSITION, fn -> nil end)
  def jstatic_set_NULL_HUD_GRAPHICS_POSITION(value), do: JR.static_put(__MODULE__, :NULL_HUD_GRAPHICS_POSITION, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_HUD_GRAPHICS_POSITION, fn -> jstatic_set_NULL_HUD_GRAPHICS_POSITION(HudGraphicsPosition.jnew(JR.get(PointFactory.jm_getInstance(), :ZERO_ZERO), 9)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :anchor, 0)
    JR.put(this, :point, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :point, JR.get(PointFactory.jm_getInstance(), :ZERO_ZERO))
    nil
  end


  def jnew(p_point, p_anchor) when is_integer(p_anchor) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_point, p_anchor)
    this
  end

  def jinit(this, p_point, p_anchor) when is_integer(p_anchor) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        __MODULE__.jm_setAnchor(this, p_anchor)
        JR.call(this, :jm_setPoint, [p_point])
    end)
  end


  def jm_getAnchor(this) do
    _ = this
    JR.get(this, :anchor)
  end


  def jm_setAnchor(this, p_anchor) when is_integer(p_anchor) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :anchor, p_anchor)
    end)
  end


  def jm_getPoint(this) do
    _ = this
    JR.get(this, :point)
  end


  def jm_setPoint(this, p_point) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :point, p_point)
    end)
  end
end


