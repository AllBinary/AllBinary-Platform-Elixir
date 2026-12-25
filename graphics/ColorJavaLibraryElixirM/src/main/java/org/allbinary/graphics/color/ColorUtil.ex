# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.graphics.color

defmodule ColorUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isGreyishOrWhiteLike), do: J.Color
  def jparam_type(:jm_isDark), do: J.Color
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(ColorUtil.jnew()) end)
    end)
    nil
  end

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
    JR.class_init(__MODULE__)
    ColorUtil.jstatic_instance()
  end


  def jm_isGreyishOrWhiteLike(this, p_color) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (((JR.jabs(JR.int32(JR.call(p_color, :jm_getRed, []) - JR.call(p_color, :jm_getGreen, []))) > 20) || (JR.jabs(JR.int32(JR.call(p_color, :jm_getRed, []) - JR.call(p_color, :jm_getBlue, []))) > 20)) || (JR.jabs(JR.int32(JR.call(p_color, :jm_getGreen, []) - JR.call(p_color, :jm_getBlue, []))) > 20)) do
            throw({:jreturn, false})
        end
        throw({:jreturn, true})
    end)
  end


  def jm_isDark(this, p_color) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (((JR.call(p_color, :jm_getRed, []) < JR.int32(0x77)) && (JR.call(p_color, :jm_getRed, []) < JR.int32(0x77))) && (JR.call(p_color, :jm_getRed, []) < JR.int32(0x77))) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end


