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
# package org.allbinary.business.user.commerce.money

defmodule Money do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_subtract), do: String
  def jparam_type(:jm_convertUnitsTo), do: String
  def jparam_type(:jm_convertUsdToUnits), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :units, nil)
    JR.put(this, :DEFAULT_CURRENCY, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :DEFAULT_CURRENCY, "USD")
    nil
  end


  def jnew(p_units) when is_integer(p_units) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_units)
    this
  end

  def jnew(p_usDollarStr) when (is_binary(p_usDollarStr) or is_nil(p_usDollarStr)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_usDollarStr)
    this
  end

  def jnew(p_money) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_money)
    this
  end

  def jinit(this, p_units) when is_integer(p_units) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :units, p_units)
    end)
  end

  def jinit(this, p_usDollarStr) when (is_binary(p_usDollarStr) or is_nil(p_usDollarStr)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        if ((p_usDollarStr != nil) && JR.call(StringValidationUtil.jm_getInstance(), :jm_isNumber, [p_usDollarStr])) do
            JR.rput(this, :units, __MODULE__.jm_convertUsdToUnits(this, p_usDollarStr))
        end
    end)
  end

  def jinit(this, p_money) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :units, JR.call(p_money, :jm_getUnits, []))
    end)
  end
  def jctors_1(), do: [{:jctor_N66975, [Money]}, {:jctor_N67133, [String]}, {:jctor_N67305, [nil]}]


  def jctor_N66975(this, p_money) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :units, JR.call(p_money, :jm_getUnits, []))
    end)
  end

  def jctor_N67133(this, p_usDollarStr) when (is_binary(p_usDollarStr) or is_nil(p_usDollarStr)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        if ((p_usDollarStr != nil) && JR.call(StringValidationUtil.jm_getInstance(), :jm_isNumber, [p_usDollarStr])) do
            JR.rput(this, :units, __MODULE__.jm_convertUsdToUnits(this, p_usDollarStr))
        end
    end)
  end

  def jctor_N67305(this, p_units) when is_integer(p_units) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :units, p_units)
    end)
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
        JR.rput(this, :units, 0)
    end)
  end




  def jm_isValid(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (((JR.get(this, :units) != nil) && (JR.call(JR.get(this, :units), :jm_longValue, []) > 0)) && (JR.call(JR.get(this, :units), :jm_longValue, []) < J.Long.jstatic_MAX_VALUE())) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_add(this, p_usDollarStr) when (is_binary(p_usDollarStr) or is_nil(p_usDollarStr)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :units, JR.int64(JR.call(JR.get(this, :units), :jm_longValue, []) + __MODULE__.jm_convertUsdToUnits(this, p_usDollarStr)))
    end)
  end

  def jm_add(this, p_moreMoney) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_add, [JR.call(p_moreMoney, :jm_toString, [])])
    end)
  end



  def jm_subtract(this, p_usDollarStr) when (is_binary(p_usDollarStr) or is_nil(p_usDollarStr)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :units, JR.int64(JR.call(JR.get(this, :units), :jm_longValue, []) - __MODULE__.jm_convertUsdToUnits(this, p_usDollarStr)))
    end)
  end


  def jm_multiply(this, p_multiplier) when is_integer(p_multiplier) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :units, JR.int64(JR.call(JR.get(this, :units), :jm_longValue, []) * p_multiplier))
    end)
  end

  def jm_multiply(this, p_multiplier) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :units, JR.call((JR.f32(JR.call(JR.get(this, :units), :jm_longValue, [])) * JR.call(p_multiplier, :jm_floatValue, [])), :jm_longValue, []))
    end)
  end



  def jm_convertUnitsTo(this, p_currency) when (is_binary(p_currency) or is_nil(p_currency)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        if (JR.call(p_currency, :jm_compareTo, [JR.get(this, :DEFAULT_CURRENCY)]) == 0) do
            l_dollar = div(JR.call(JR.get(this, :units), :jm_longValue, []), 100)
            l_cents = JR.int64(JR.call(JR.get(this, :units), :jm_longValue, []) - (JR.int64(l_dollar * 100)))
            JR.call(l_stringBuffer, :jm_append, [JR.call(l_dollar, :jm_toString, [])])
            JR.call(l_stringBuffer, :jm_append, [JR.get(AbPathData.jm_getInstance(), :EXTENSION_SEP)])
            if (l_cents < 10) do
                JR.call(l_stringBuffer, :jm_append, [JR.get(CommonPhoneStrings.jm_getInstance(), :ZERO)])
            end
            JR.call(l_stringBuffer, :jm_append, [JR.call(l_cents, :jm_toString, [])])
        end
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_convertUsdToUnits(this, p_usDollarStr) when (is_binary(p_usDollarStr) or is_nil(p_usDollarStr)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :localUnit, 0)
        l_index = JR.index_of(p_usDollarStr, JR.get(AbPathData.jm_getInstance(), :EXTENSION_SEP))
        l_stringUtil = StringUtil.jm_getInstance()
        JR.lset(f, :dollarStr, JR.get(l_stringUtil, :EMPTY_STRING))
        JR.lset(f, :centsStr, JR.get(l_stringUtil, :EMPTY_STRING))
        if (l_index < 1) do
            JR.lset(f, :dollarStr, JR.new_string(p_usDollarStr))
            JR.lset(f, :centsStr, "00")
        else
            JR.lset(f, :dollarStr, JR.new_string(JR.substring(p_usDollarStr, 0, l_index)))
            JR.lset(f, :centsStr, JR.new_string(JR.substring(p_usDollarStr, JR.int32(l_index + 1))))
        end
        JR.lset(f, :localUnit, JR.call(JR.int64(JR.call(JR.lget(f, :dollarStr), :jm_longValue, []) * 100), :jm_longValue, []))
        JR.lset(f, :localUnit, JR.int64(JR.lget(f, :localUnit) + JR.call(JR.lget(f, :centsStr), :jm_longValue, [])))
        throw({:jreturn, JR.lget(f, :localUnit)})
    end)
  end


  def jm_getUnits(this) do
    _ = this
    JR.call(JR.get(this, :units), :jm_longValue, [])
  end


  def jm_getUnitsLong(this) do
    _ = this
    JR.get(this, :units)
  end


  def jm_toString(this) do
    _ = this
    JR.new_string(__MODULE__.jm_convertUnitsTo(this, JR.get(this, :DEFAULT_CURRENCY)))
  end
end


