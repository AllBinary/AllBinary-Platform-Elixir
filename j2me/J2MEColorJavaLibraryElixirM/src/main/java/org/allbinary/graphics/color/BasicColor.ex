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

defmodule BasicColor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :name, nil)
    JR.put(this, :value, 0)
    JR.put(this, :redComponent, 0.0)
    JR.put(this, :greenComponent, 0.0)
    JR.put(this, :blueComponent, 0.0)
    JR.put(this, :alphaComponent, 0.0)
    JR.put(this, :red, 0)
    JR.put(this, :green, 0)
    JR.put(this, :blue, 0)
    JR.put(this, :alpha, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_alphaValue, p_value, p_name) when is_integer(p_alphaValue) and is_integer(p_value) and (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_alphaValue, p_value, p_name)
    this
  end

  def jinit(this, p_alphaValue, p_value, p_name) when is_integer(p_alphaValue) and is_integer(p_value) and (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :name, p_name)
        JR.lset(f, :tempValue, 0)
        l_basicColorUtil = BasicColorUtil.jm_getInstance()
        if JR.get(l_basicColorUtil, :isAlpha) do
            if JR.get(l_basicColorUtil, :ffOpaque) do
                JR.lset(f, :tempValue, Bitwise.bor(p_alphaValue, p_value))
            else
                JR.lset(f, :tempValue, Bitwise.bor(JR.int32(0x00000000), p_value))
            end
        else
            JR.lset(f, :tempValue, p_value)
        end
        l_alphaInt = (Bitwise.band((Bitwise.bsr(JR.lget(f, :tempValue), 24)), 255))
        JR.put(this, :alpha, JR.int16(l_alphaInt))
        JR.put(this, :alphaComponent, JR.f32(((JR.i2f(l_alphaInt)) / 255.0)))
        l_redInt = (Bitwise.band((Bitwise.bsr(JR.lget(f, :tempValue), 16)), 255))
        JR.put(this, :red, JR.int16(l_redInt))
        JR.put(this, :redComponent, JR.f32(((JR.i2f(l_redInt)) / 255.0)))
        l_greenInt = (Bitwise.band((Bitwise.bsr(JR.lget(f, :tempValue), 8)), 255))
        JR.put(this, :green, JR.int16(l_greenInt))
        JR.put(this, :greenComponent, JR.f32(((JR.i2f(l_greenInt)) / 255.0)))
        l_blueInt = (Bitwise.band((JR.lget(f, :tempValue)), 255))
        JR.put(this, :blue, JR.int16(l_blueInt))
        JR.put(this, :blueComponent, JR.f32(((JR.i2f(l_blueInt)) / 255.0)))
        JR.put(this, :value, JR.lget(f, :tempValue))
    end)
  end


  def jm_intValue(this) do
    _ = this
    JR.get(this, :value)
  end


  def jm_toInt(this) do
    _ = this
    JR.get(this, :value)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["BasicColor: "])
        JR.call(l_stringBuffer, :jm_append, ["Alpha: "])
        JR.call(l_stringBuffer, :jm_appendshort, [JR.get(this, :alpha)])
        JR.call(l_stringBuffer, :jm_append, [" Red: "])
        JR.call(l_stringBuffer, :jm_appendshort, [JR.get(this, :red)])
        JR.call(l_stringBuffer, :jm_append, [" Green: "])
        JR.call(l_stringBuffer, :jm_appendshort, [JR.get(this, :green)])
        JR.call(l_stringBuffer, :jm_append, [" Blue: "])
        JR.call(l_stringBuffer, :jm_appendshort, [JR.get(this, :blue)])
        JR.call(l_stringBuffer, :jm_append, [" Value: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.get(this, :value)])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end


  def jm_getRedComponent(this) do
    _ = this
    JR.get(this, :redComponent)
  end


  def jm_getGreenComponent(this) do
    _ = this
    JR.get(this, :greenComponent)
  end


  def jm_getBlueComponent(this) do
    _ = this
    JR.get(this, :blueComponent)
  end


  def jm_getAlphaComponent(this) do
    _ = this
    JR.get(this, :alphaComponent)
  end
end


