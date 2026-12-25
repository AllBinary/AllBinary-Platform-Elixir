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
# package org.allbinary.game.terrain

defmodule BasicTerrainInfo do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setAngle), do: Angle
  def jparam_type(_), do: nil

def jstatic_NULL_BASIC_TERRAIN_INFO(), do: JR.static_get(__MODULE__, :NULL_BASIC_TERRAIN_INFO, fn -> nil end)
  def jstatic_set_NULL_BASIC_TERRAIN_INFO(value), do: JR.static_put(__MODULE__, :NULL_BASIC_TERRAIN_INFO, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_BASIC_TERRAIN_INFO, fn -> jstatic_set_NULL_BASIC_TERRAIN_INFO(BasicTerrainInfo.jnew(JR.get(AngleFactory.jm_getInstance(), :NOT_ANGLE))) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :angle, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_angle) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_angle)
    this
  end

  def jinit(this, p_angle) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :angle, p_angle)
    end)
  end


  def jm_getAngle(this) do
    _ = this
    JR.get(this, :angle)
  end


  def jm_setAngle(this, p_angle) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :angle, p_angle)
    end)
  end
end


