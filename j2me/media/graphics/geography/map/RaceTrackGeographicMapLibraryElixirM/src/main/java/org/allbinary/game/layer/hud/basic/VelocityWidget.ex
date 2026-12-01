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
# package org.allbinary.game.layer.hud.basic

defmodule VelocityWidget do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: BasicHud
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :KILOMETERS_PER_HOUR_STR, nil)
    JR.put(this, :totalChars, 0)
    JR.put(this, :velocity, 0)
    JR.put(this, :maxVelocity, 0)
    JR.put(this, :string, nil)
    JR.put(this, :totalDigits, 0)
    JR.put(this, :powerOfTenVelocity, 0)
    JR.put(this, :primitiveLongUtil, nil)
    JR.put(this, :offset, 0)
    JR.put(this, :offset2, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :KILOMETERS_PER_HOUR_STR, JR.afrom([?\s, ?k, ?m, ?/, ?h]))
        JR.put(this, :totalChars, JR.alength(JR.get(this, :KILOMETERS_PER_HOUR_STR)))
        
        
        JR.put(this, :string, JR.get(PrimitiveLongSingleton.jm_getInstance(), :ZERO))
        JR.put(this, :totalDigits, 1)
        
        
        JR.put(this, :offset, 0)
        JR.put(this, :offset2, 0)
    nil
  end


  def jnew(p_powerOfTenVelocity, p_location, p_direction, p_basicColor) when is_integer(p_powerOfTenVelocity) and is_integer(p_location) and is_integer(p_direction) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_powerOfTenVelocity, p_location, p_direction, p_basicColor)
    this
  end

  def jinit(this, p_powerOfTenVelocity, p_location, p_direction, p_basicColor) when is_integer(p_powerOfTenVelocity) and is_integer(p_location) and is_integer(p_direction) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :powerOfTenVelocity, p_powerOfTenVelocity)
      JR.lset(f, :location, p_location)
      JR.lset(f, :direction, p_direction)
      JR.lset(f, :basicColor, p_basicColor)
        BasicHud.jinit(this, JR.lget(f, :location), JR.lget(f, :direction), 2, JR.lget(f, :basicColor))
        VelocityWidget.jinitfields(this)
        JR.put(this, :powerOfTenVelocity, JR.lget(f, :powerOfTenVelocity))
        JR.put(this, :maxVelocity, JR.lget(f, :powerOfTenVelocity))
        JR.put(this, :velocity, 0)
        JR.put(this, :primitiveLongUtil, PrimitiveLongUtil.jm_createPowerOfTen(JR.lget(f, :powerOfTenVelocity)))
        JR.put(this, :updateMaxHeight, 14)
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
        JR.lset(f, :font, JR.call(JR.lget(f, :graphics), :jm_getFont, []))
        JR.put(this, :updateMaxWidth, (JR.call(JR.lget(f, :font), :jm_getSize, []) * (JR.add(JR.add(5, JR.call(MathUtil.jm_getInstance(), :jm_getTotalDigits, [JR.get(this, :powerOfTenVelocity)])), 1))))
        JR.scall(BasicHud, :jm_updateMeasurement, [this, JR.lget(f, :graphics)])
        JR.put(this, :offset, JR.add(MyFontProcessor.jm_defaultStringWidth(JR.lget(f, :font), JR.call(JR.get(this, :primitiveLongUtil), :jm_getMaxDigits, [])), MyFontProcessor.jm_defaultStringWidth(JR.lget(f, :font), 2)))
        JR.put(this, :offset2, ((JR.get(this, :offset) - MyFontProcessor.jm_defaultStringWidth(JR.lget(f, :font), JR.get(this, :totalDigits))) - MyFontProcessor.jm_defaultStringWidth(JR.lget(f, :font), 2)))
    end)
  end


  def jm_get(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :velocity)})
    end)
  end


  def jm_add(this, p_value) when is_integer(p_value) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :value, p_value)
        JR.call(this, :jm_set, [JR.int32(JR.get(this, :velocity) + JR.lget(f, :value))])
    end)
  end

  def jm_add(this, a1), do: JR.scall(BasicHud, :jm_add, [this, a1])


  def jm_set(this, p_value) when is_integer(p_value) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :value, p_value)
        JR.lset(f, :lastVelocity, JR.get(this, :velocity))
        JR.put(this, :velocity, JR.lget(f, :value))
        if (JR.get(this, :velocity) > JR.get(this, :maxVelocity)) do
            JR.put(this, :velocity, 0)
        end
        if (JR.lget(f, :lastVelocity) != JR.get(this, :velocity)) do
            JR.put(this, :string, JR.call(JR.get(this, :primitiveLongUtil), :jm_getCharArray, [JR.int32(JR.get(this, :velocity) * 18)]))
            if JR.call(OpenGLFeatureUtil.jm_getInstance(), :jm_isAnyThreed, []) do
                JR.put(this, :totalDigits, JR.add(JR.call(JR.get(this, :primitiveLongUtil), :jm_getCurrentTotalDigits, []), 1))
            else
                JR.put(this, :totalDigits, JR.call(JR.get(this, :primitiveLongUtil), :jm_getCurrentTotalDigits, []))
            end
            JR.put(this, :myFontProcessor, JR.get(this, :updateMyFontProcessor))
        end
    end)
  end

  def jm_set(this, a1), do: JR.scall(BasicHud, :jm_set, [this, a1])


  def jm_reduce(this, p_value) when is_integer(p_value) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :value, p_value)
        JR.call(this, :jm_set, [JR.int32(JR.get(this, :velocity) - JR.lget(f, :value))])
    end)
  end

  def jm_reduce(this, a1), do: JR.scall(BasicHud, :jm_reduce, [this, a1])


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
        JR.scall(BasicHud, :jm_paintDXY, [this, JR.lget(f, :graphics), JR.get(this, :string), 0, JR.get(this, :totalDigits), JR.get(this, :KILOMETERS_PER_HOUR_STR), 0, JR.get(this, :totalChars), JR.get(this, :offset2), JR.get(this, :offset)])
    end)
  end
end


