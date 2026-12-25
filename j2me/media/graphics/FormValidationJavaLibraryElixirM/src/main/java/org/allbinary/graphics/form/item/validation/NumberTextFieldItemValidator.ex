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
# package org.allbinary.graphics.form.item.validation

defmodule NumberTextFieldItemValidator do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ValidatorBase
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isNumberValid), do: J.Integer
  def jparam_type(:jm_toNumberVector), do: J.Integer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :textFieldItem, nil)
    JR.put(this, :min, 0)
    JR.put(this, :max, 0)
    JR.put(this, :maxChars, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_textFieldItem, p_maxChars, p_min, p_max) when is_integer(p_maxChars) and is_integer(p_min) and is_integer(p_max) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_textFieldItem, p_maxChars, p_min, p_max)
    this
  end

  def jinit(this, p_textFieldItem, p_maxChars, p_min, p_max) when is_integer(p_maxChars) and is_integer(p_min) and is_integer(p_max) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      ValidatorBase.jinit(this)
      jinitfields(this)
        JR.rput(this, :textFieldItem, p_textFieldItem)
        JR.put(this, :min, p_min)
        JR.put(this, :max, p_max)
        JR.put(this, :maxChars, p_maxChars)
    end)
  end


  def jm_isNumberValid(this, p_value) do
    _ = this
    JR.get(BooleanFactory.jm_getInstance(), :TRUE)
  end


  def jm_toNumberVector(this, p_value) do
    _ = this
    BasicArrayListD.jnew()
  end


  def jm_isValid(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :result, JR.get(BooleanFactory.jm_getInstance(), :TRUE))
        l_string = JR.call(JR.get(this, :textFieldItem), :jm_getString, [])
        l_textLength = JR.string_length(l_string)
        if ((l_textLength > 0) && (l_textLength < JR.get(this, :maxChars))) do
            try do
                JR.parse_integer(JR.call(JR.get(this, :textFieldItem), :jm_getString, []), 10, 32)
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "NumberFormatException", J.NumberFormatException) ->
                            JR.lset(f, :e, jexception)
                JR.lset(f, :result, JR.get(BooleanFactory.jm_getInstance(), :FALSE))
                        true -> throw({:jexception, jexception})
                    end
            end
        else
            if (l_textLength < 1) do
                JR.lset(f, :result, JR.get(BooleanFactory.jm_getInstance(), :FALSE))
            else
                if (l_textLength > JR.get(this, :maxChars)) do
                JR.lset(f, :result, JR.get(BooleanFactory.jm_getInstance(), :FALSE))
            end
            end
        end
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end


  def jm_toList(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_list = BasicArrayListD.jnew()
        l_string = JR.call(JR.get(this, :textFieldItem), :jm_getString, [])
        l_textLength = JR.string_length(l_string)
        l_label = JR.call(JR.get(this, :textFieldItem), :jm_getLabel, [])
        l_name = JR.substring(l_label, 0, JR.int32(JR.string_length(l_label) - 2))
        l_smallIntegerSingletonFactory = SmallIntegerSingletonFactory.jm_getInstance()
        l_stringMaker = StringMaker.jnew()
        if ((l_textLength > 0) && (l_textLength < JR.get(this, :maxChars))) do
            try do
                l_number = JR.call(l_smallIntegerSingletonFactory, :jm_createInstance, [JR.parse_integer(JR.call(JR.get(this, :textFieldItem), :jm_getString, []), 10, 32)])
                if (JR.call(l_number, :jm_intValue, []) > JR.get(this, :min)) do
                    JR.call(l_stringMaker, :jm_delete, [0, JR.call(l_stringMaker, :jm_length, [])])
                    JR.call(l_list, :jm_add, [JR.call(JR.call(JR.call(l_stringMaker, :jm_append, [l_name]), :jm_append, [" is to small"]), :jm_toString, [])])
                else
                    if (JR.call(l_number, :jm_intValue, []) > JR.get(this, :max)) do
                    JR.call(l_stringMaker, :jm_delete, [0, JR.call(l_stringMaker, :jm_length, [])])
                    JR.call(l_list, :jm_add, [JR.call(JR.call(JR.call(l_stringMaker, :jm_append, [l_name]), :jm_append, [" is to large"]), :jm_toString, [])])
                end
                end
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "NumberFormatException", J.NumberFormatException) ->
                            JR.lset(f, :e, jexception)
                JR.call(l_stringMaker, :jm_delete, [0, JR.call(l_stringMaker, :jm_length, [])])
                JR.call(l_list, :jm_add, [JR.call(JR.call(JR.call(l_stringMaker, :jm_append, [l_name]), :jm_append, [" is not a number"]), :jm_toString, [])])
                        true -> throw({:jexception, jexception})
                    end
            end
        else
            if (l_textLength < 1) do
                JR.call(l_stringMaker, :jm_delete, [0, JR.call(l_stringMaker, :jm_length, [])])
                JR.call(l_list, :jm_add, [JR.call(JR.call(JR.call(l_stringMaker, :jm_append, [l_name]), :jm_append, [" is to short"]), :jm_toString, [])])
            else
                if (l_textLength > JR.get(this, :maxChars)) do
                JR.call(l_stringMaker, :jm_delete, [0, JR.call(l_stringMaker, :jm_length, [])])
                JR.call(l_list, :jm_add, [JR.call(JR.call(JR.call(l_stringMaker, :jm_append, [l_name]), :jm_append, [" is to long"]), :jm_toString, [])])
            end
            end
        end
        throw({:jreturn, l_list})
    end)
  end
end


