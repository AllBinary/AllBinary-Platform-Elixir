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
# package org.allbinary.input.automation.module.game

defmodule GraphicsAnalysisUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getNominator, 4), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_MAX(), do: 122
  def jstatic_set_MAX(value), do: JR.static_put(__MODULE__, :MAX, value)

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


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_getNominator(p_bufferedImage, p_min_x, p_max_x, p_y) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        JR.lset(f, :index, JR.call(p_max_x, :jm_intValue, []))
        JR.jfor(fn -> (JR.lget(f, :index) > JR.call(p_min_x, :jm_intValue, [])) end, fn -> JR.lset(f, :index, JR.int32(JR.lget(f, :index) - 1)) end, fn ->
            l_colorInteger = JR.box_integer(JR.call(p_bufferedImage, :jm_getRGB, [JR.lget(f, :index), JR.call(p_y, :jm_intValue, [])]), 32)
            l_automaticCacheInterface = ColorCacheFactory.jm_getInstance()
            l_colorCacheable = JR.call(l_automaticCacheInterface, :jm_get, [l_colorInteger])
            l_color = JR.call(l_colorCacheable, :jm_getColor, [])
            if (((JR.call(l_color, :jm_getRed, []) < GraphicsAnalysisUtil.jstatic_MAX()) && (JR.call(l_color, :jm_getGreen, []) < GraphicsAnalysisUtil.jstatic_MAX())) && (JR.call(l_color, :jm_getBlue, []) < GraphicsAnalysisUtil.jstatic_MAX())) do
                nil
            else
                throw({:jreturn, (JR.int32(JR.lget(f, :index) - JR.call(p_min_x, :jm_intValue, [])) * 1.0)})
            end
        end)
        throw({:jreturn, 0.0})
    end)
  end
end


