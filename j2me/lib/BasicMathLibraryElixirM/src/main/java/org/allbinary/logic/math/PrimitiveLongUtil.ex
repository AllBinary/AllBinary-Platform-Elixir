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
# package org.allbinary.logic.math

defmodule PrimitiveLongUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_createPowerOfTen, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :powerOfTen, 0)
    JR.put(this, :maxValue, 0)
    JR.put(this, :maxDigits, 0)
    JR.put(this, :charArray, nil)
    JR.put(this, :currentTotalDigits, 0)
    JR.put(this, :primitiveLongSingleton, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
        
        
        JR.rput(this, :primitiveLongSingleton, PrimitiveLongSingleton.jm_getInstance())
    nil
  end


  def jm_createPowerOfTen(p_powerOfTen) when is_integer(p_powerOfTen) do
    JR.method(fn ->
      _ = nil
        l_primitiveLongUtil = PrimitiveLongUtil.jnew(p_powerOfTen, JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT))
        if (rem(p_powerOfTen, 10) != 0) do
            l_logUtil = LogUtil.jm_getInstance()
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(l_logUtil, :jm_put, [JR.get(l_commonStrings, :EXCEPTION), l_primitiveLongUtil, JR.get(l_commonStrings, :CONSTRUCTOR), JR.exception("Exception", "Max must be power of 10")])
        end
        throw({:jreturn, l_primitiveLongUtil})
    end)
  end


  def jnew(p_powerOfTen, p_unused) when is_integer(p_powerOfTen) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_powerOfTen, p_unused)
    this
  end

  def jinit(this, p_powerOfTen, p_unused) when is_integer(p_powerOfTen) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :maxDigits, JR.call(MathUtil.jm_getInstance(), :jm_getTotalDigits, [p_powerOfTen]))
        JR.put(this, :powerOfTen, p_powerOfTen)
        JR.put(this, :maxValue, JR.int32((JR.int32(p_powerOfTen * 10)) - 1))
        JR.rput(this, :charArray, JR.anew(JR.get(this, :maxDigits), 0, "C"))
    end)
  end


  def jm_getCharArray(this, p_value) when is_integer(p_value) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (p_value < 10) do
            __MODULE__.jm_setCurrentTotalDigits(this, 1)
            throw({:jreturn, JR.aget(JR.get(JR.get(this, :primitiveLongSingleton), :NUMBER_CHAR_ARRAYS), p_value)})
        end
        if (p_value > JR.get(this, :maxValue)) do
            __MODULE__.jm_setCurrentTotalDigits(this, 3)
            throw({:jreturn, JR.get(JR.get(this, :primitiveLongSingleton), :UNK)})
        end
        JR.lset(f, :index, 0)
        JR.lset(f, :div, JR.get(this, :powerOfTen))
        JR.lset(f, :lastValue, 0)
        JR.jwhile(fn -> (JR.lget(f, :div) >= 1) end, fn ->
            l_digit = JR.idiv((JR.int32(p_value - JR.lget(f, :lastValue))), JR.lget(f, :div))
            if ((l_digit >= 0) && (l_digit < 10)) do
                if ((l_digit == 0) && (JR.lget(f, :index) == 0)) do
                    nil
                else
                    JR.aset(JR.get(this, :charArray), JR.lpostinc(f, :index, 1, :int32), JR.aget(JR.get(JR.get(this, :primitiveLongSingleton), :NUMBER_CHAR_ARRAY), l_digit))
                end
                JR.lset(f, :lastValue, JR.int32(JR.lget(f, :lastValue) + JR.int32(l_digit * JR.lget(f, :div))))
            end
            JR.lset(f, :div, div(JR.lget(f, :div), 10))
        end)
        __MODULE__.jm_setCurrentTotalDigits(this, JR.lget(f, :index))
        throw({:jreturn, JR.get(this, :charArray)})
    end)
  end


  def jm_setCurrentTotalDigits(this, p_currentTotalDigits) when is_integer(p_currentTotalDigits) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :currentTotalDigits, p_currentTotalDigits)
    end)
  end


  def jm_getCurrentTotalDigits(this) do
    _ = this
    JR.get(this, :currentTotalDigits)
  end


  def jm_getMaxDigits(this) do
    _ = this
    JR.get(this, :maxDigits)
  end
end


