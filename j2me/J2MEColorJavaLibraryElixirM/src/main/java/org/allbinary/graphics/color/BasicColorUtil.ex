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
# package org.allbinary.graphics.color

defmodule BasicColorUtil do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(BasicColorUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :ZERO_ARRAY, nil)
    JR.put(this, :ALPHA, 0)
    JR.put(this, :isAlpha, false)
    JR.put(this, :ffOpaque, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :ZERO_ARRAY, JR.anew(0, nil))
        JR.put(this, :ALPHA, JR.int32(0xFF000000))
        JR.put(this, :isAlpha, true)
        JR.put(this, :ffOpaque, true)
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
    BasicColorUtil.jstatic_instance()
  end


  def jm_getRGB(this, p_red, p_green, p_blue) when is_integer(p_red) and is_integer(p_green) and is_integer(p_blue) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :value, 0)
        if JR.get(this, :isAlpha) do
            if JR.get(this, :ffOpaque) do
                JR.lset(f, :value, JR.get(this, :ALPHA))
            end
        end
        JR.lset(f, :value, Bitwise.bor((JR.int32(Bitwise.bsl(p_red, 16))), JR.lget(f, :value)))
        JR.lset(f, :value, Bitwise.bor((JR.int32(Bitwise.bsl(p_green, 8))), JR.lget(f, :value)))
        JR.lset(f, :value, Bitwise.bor(p_blue, JR.lget(f, :value)))
        throw({:jreturn, JR.lget(f, :value)})
    end)
  end


  def jm_getARGB(this, p_alphaValue, p_r, p_g, p_b) when is_integer(p_alphaValue) and is_integer(p_r) and is_integer(p_g) and is_integer(p_b) do
    _ = this
    JR.int32(JR.int32(JR.int32((Bitwise.band((JR.int32(Bitwise.bsl(p_alphaValue, 24))), JR.get(this, :ALPHA))) + (Bitwise.band((JR.int32(Bitwise.bsl(p_r, 16))), JR.int32(0x00FF0000)))) + (Bitwise.band((JR.int32(Bitwise.bsl(p_g, 8))), JR.int32(0x0000FF00)))) + (Bitwise.band(p_b, JR.int32(0x000000FF))))
  end


  def jm_get(this, p_alphaValue, p_color) when is_integer(p_alphaValue) and is_integer(p_color) do
    _ = this
    JR.int32((Bitwise.band((JR.int32(Bitwise.bsl(p_alphaValue, 24))), JR.get(this, :ALPHA))) + p_color)
  end


  def jm_invert(this, p_color) when is_integer(p_color) do
    _ = this
    Bitwise.bor((JR.int32(JR.int32(0xFFFFFF) - p_color)), JR.get(this, :ALPHA))
  end
end


