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

defmodule TextFieldItemValidator do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ValidatorBase
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :textFieldItem, nil)
    JR.put(this, :min, 0)
    JR.put(this, :max, 0)
    JR.put(this, :allowOnEmpty, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_textFieldItem, p_min, p_max, p_allowOnEmpty) when is_integer(p_min) and is_integer(p_max) and is_boolean(p_allowOnEmpty) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_textFieldItem, p_min, p_max, p_allowOnEmpty)
    this
  end

  def jinit(this, p_textFieldItem, p_min, p_max, p_allowOnEmpty) when is_integer(p_min) and is_integer(p_max) and is_boolean(p_allowOnEmpty) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      ValidatorBase.jinit(this)
      jinitfields(this)
        JR.rput(this, :textFieldItem, p_textFieldItem)
        JR.put(this, :min, p_min)
        JR.put(this, :max, p_max)
        JR.put(this, :allowOnEmpty, p_allowOnEmpty)
    end)
  end


  def jm_isValid(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_booleanFactory = BooleanFactory.jm_getInstance()
        JR.lset(f, :result, JR.get(l_booleanFactory, :TRUE))
        l_string = JR.call(JR.get(this, :textFieldItem), :jm_getString, [])
        l_textLength = JR.string_length(l_string)
        if ((((l_textLength == 0) && JR.get(this, :allowOnEmpty))) || ((l_textLength > JR.get(this, :min)) && (l_textLength < JR.get(this, :max)))) do
            nil
        else
            if (l_textLength < JR.get(this, :min)) do
                JR.lset(f, :result, JR.get(l_booleanFactory, :FALSE))
            else
                if (l_textLength > JR.get(this, :max)) do
                JR.lset(f, :result, JR.get(l_booleanFactory, :FALSE))
            end
            end
        end
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end


  def jm_toList(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_list = BasicArrayListD.jnew()
        l_string = JR.call(JR.get(this, :textFieldItem), :jm_getString, [])
        l_textLength = JR.string_length(l_string)
        if ((l_textLength > JR.get(this, :min)) && (l_textLength < JR.get(this, :max))) do
            nil
        else
            l_label = JR.call(JR.get(this, :textFieldItem), :jm_getLabel, [])
            l_name = JR.substring(l_label, 0, JR.int32(JR.string_length(l_label) - 2))
            if (l_textLength < JR.get(this, :min)) do
                JR.call(l_list, :jm_add, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [l_name]), :jm_append, [" is to short"]), :jm_toString, [])])
            else
                if (l_textLength > JR.get(this, :max)) do
                JR.call(l_list, :jm_add, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [l_name]), :jm_append, [" is to long"]), :jm_toString, [])])
            end
            end
        end
        throw({:jreturn, l_list})
    end)
  end
end


