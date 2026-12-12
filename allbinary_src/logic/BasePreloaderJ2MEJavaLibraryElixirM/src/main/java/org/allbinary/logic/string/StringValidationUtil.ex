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
# package org.allbinary.logic.string

defmodule StringValidationUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_containsSpaces), do: String
  def jparam_type(:jm_isNumber), do: String
  def jparam_type(:jm_isEmpty), do: String
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> StringValidationUtil.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :stringUtil, nil)
    JR.put(this, :tsUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :stringUtil, StringUtil.jm_getInstance())
        JR.put(this, :tsUtil, TsUtil.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    StringValidationUtil.jstatic_instance()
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


  def jm_containsSpaces(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.index_of(p_value, ?\s) >= 0) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_isNumber(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :numberOfDecimalPoints, 0)
        (jloop_n65965 = fn jloop_n65965, l_index ->
          if (l_index < JR.string_length(p_value)) do
            l_digit = JR.char_at(p_value, l_index)
            if (!JR.call(this, :jm_isNumberFromChar, [l_digit]) && (l_digit != ?.)) do
                throw({:jreturn, false})
            end
            if (l_digit == ?.) do
                JR.lpostinc(f, :numberOfDecimalPoints, 1)
                if (JR.lget(f, :numberOfDecimalPoints) > 1) do
                    throw({:jreturn, false})
                end
            end
            jloop_n65965.(jloop_n65965, JR.int32(l_index + 1))
          end
        end
        jloop_n65965.(jloop_n65965, 0))
        throw({:jreturn, true})
    end)
  end


  def jm_isNumberFromChar(this, p_digit) when is_integer(p_digit) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((((((((((p_digit != ?0) && (p_digit != ?1)) && (p_digit != ?2)) && (p_digit != ?3)) && (p_digit != ?4)) && (p_digit != ?5)) && (p_digit != ?6)) && (p_digit != ?7)) && (p_digit != ?8)) && (p_digit != ?9)) do
            throw({:jreturn, false})
        end
        throw({:jreturn, true})
    end)
  end


  def jm_isValidRequired(this, p_value, p_min, p_max) when (is_binary(p_value) or is_nil(p_value)) and is_integer(p_min) and is_integer(p_max) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((JR.string_length(p_value) < p_min) || (JR.string_length(p_value) > p_max)) do
            throw({:jreturn, false})
        end
        throw({:jreturn, true})
    end)
  end


  def jm_isValidRequiredNumber(this, p_value, p_min, p_max) when (is_binary(p_value) or is_nil(p_value)) and is_integer(p_min) and is_integer(p_max) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((JR.call(this, :jm_isEmpty, [p_value]) || (JR.string_length(p_value) < p_min)) || (JR.string_length(p_value) > p_max)) do
            throw({:jreturn, false})
        end
        if !JR.call(this, :jm_isNumber, [p_value]) do
            throw({:jreturn, false})
        end
        throw({:jreturn, true})
    end)
  end


  def jm_isValidNotRequired(this, p_value, p_min, p_max) when (is_binary(p_value) or is_nil(p_value)) and is_integer(p_min) and is_integer(p_max) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.string_length(p_value) > 0) do
            if ((JR.string_length(p_value) < p_min) || (JR.string_length(p_value) > p_max)) do
                throw({:jreturn, false})
            end
        end
        throw({:jreturn, true})
    end)
  end


  def jm_isValidNotRequiredNumber(this, p_value, p_min, p_max) when (is_binary(p_value) or is_nil(p_value)) and is_integer(p_min) and is_integer(p_max) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.string_length(p_value) > 0) do
            if (((JR.call(JR.get(this, :tsUtil), :jm_compareTo, [p_value, JR.get(JR.get(this, :stringUtil), :NULL_STRING)]) == 0) || (JR.string_length(p_value) < p_min)) || (JR.string_length(p_value) > p_max)) do
                throw({:jreturn, false})
            end
            if !JR.call(this, :jm_isNumber, [p_value]) do
                throw({:jreturn, false})
            end
        end
        throw({:jreturn, true})
    end)
  end


  def jm_isEmpty(this, p_string) when (is_binary(p_string) or is_nil(p_string)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((JR.call(JR.get(this, :tsUtil), :jm_compareTo, [p_string, JR.get(JR.get(this, :stringUtil), :NULL_STRING)]) != 0) && (JR.call(JR.get(this, :tsUtil), :jm_compareTo, [p_string, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING)]) != 0)) do
            throw({:jreturn, false})
        else
            throw({:jreturn, true})
        end
    end)
  end
end


