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
# package org.allbinary.math

defmodule LayerDistanceUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(LayerDistanceUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :mathUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :mathUtil, MathUtil.jm_getInstance())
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
    JR.class_init(__MODULE__)
    LayerDistanceUtil.jstatic_instance()
  end


  def jm_getDistance(this, p_layerInterface, p_layerInterface2) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_dx = JR.int32((JR.int32(JR.call(p_layerInterface, :jm_getXP, []) + JR.call(p_layerInterface, :jm_getHalfWidth, []))) - (JR.int32(JR.call(p_layerInterface2, :jm_getXP, []) + JR.call(p_layerInterface2, :jm_getHalfWidth, []))))
        l_dy = JR.int32((JR.int32(JR.call(p_layerInterface, :jm_getYP, []) + JR.call(p_layerInterface, :jm_getHalfHeight, []))) - (JR.int32(JR.call(p_layerInterface2, :jm_getYP, []) + JR.call(p_layerInterface2, :jm_getHalfHeight, []))))
        throw({:jreturn, JR.call(JR.get(this, :mathUtil), :jm_sqrt, [JR.int32((JR.int32(l_dx * l_dx)) + (JR.int32(l_dy * l_dy)))])})
    end)
  end


  def jm_getDistance3D(this, p_layerInterface, p_layerInterface2) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_dx = JR.int32((JR.int32(JR.call(p_layerInterface, :jm_getXP, []) + JR.call(p_layerInterface, :jm_getHalfWidth, []))) - (JR.int32(JR.call(p_layerInterface2, :jm_getXP, []) + JR.call(p_layerInterface2, :jm_getHalfWidth, []))))
        l_dy = JR.int32((JR.int32(JR.call(p_layerInterface, :jm_getYP, []) + JR.call(p_layerInterface, :jm_getHalfHeight, []))) - (JR.int32(JR.call(p_layerInterface2, :jm_getYP, []) + JR.call(p_layerInterface2, :jm_getHalfHeight, []))))
        l_dz = JR.int32((JR.int32(JR.call(p_layerInterface, :jm_getZP, []) + JR.call(p_layerInterface, :jm_getHalfDepth, []))) - (JR.int32(JR.call(p_layerInterface2, :jm_getZP, []) + JR.call(p_layerInterface2, :jm_getHalfDepth, []))))
        throw({:jreturn, JR.call(JR.get(this, :mathUtil), :jm_sqrt, [JR.int32(JR.int32((JR.int32(l_dx * l_dx)) + (JR.int32(l_dy * l_dy))) + (JR.int32(l_dz * l_dz)))])})
    end)
  end


  def jm_getDistanceAt(this, p_layerInterface, p_point) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_dx = JR.int32(JR.call(p_layerInterface, :jm_getXP, []) - JR.call(p_point, :jm_getX, []))
        l_dy = JR.int32(JR.call(p_layerInterface, :jm_getYP, []) - JR.call(p_point, :jm_getY, []))
        throw({:jreturn, JR.call(JR.get(this, :mathUtil), :jm_sqrt, [JR.int32((JR.int32(l_dx * l_dx)) + (JR.int32(l_dy * l_dy)))])})
    end)
  end
end


