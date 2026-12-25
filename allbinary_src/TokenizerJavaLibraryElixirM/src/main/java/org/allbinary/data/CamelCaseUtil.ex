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
# package org.allbinary.data

defmodule CamelCaseUtil do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(CamelCaseUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :commonSeps, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :commonSeps, CommonSeps.jm_getInstance())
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
    CamelCaseUtil.jstatic_instance()
  end


  def jm_getAsCamelCase(this, p_string, p_stringBuilder) when (is_binary(p_string) or is_nil(p_string)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_stringValidationUtil = StringValidationUtil.jm_getInstance()
        JR.call(p_stringBuilder, :jm_delete, [0, JR.call(p_stringBuilder, :jm_length, [])])
        l_list = BasicArrayListD.jnew()
        l_tokenizer = Tokenizer.jnew(JR.get(JR.get(this, :commonSeps), :UNDERSCORE))
        JR.call(l_tokenizer, :jm_getTokensFromString, [p_string, l_list])
        l_size = JR.call(l_list, :jm_size, [])
        JR.lset(f, :word, nil)
        (jloop_n69295 = fn jloop_n69295, l_i ->
          if (l_i < l_size) do
            JR.lset(f, :word, JR.call(l_list, :jm_get, [l_i]))
            JR.lset(f, :word, (if JR.call(l_stringValidationUtil, :jm_isEmpty, [JR.lget(f, :word)]), do: JR.lget(f, :word), else: JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_appendchar, [J.Character.jm_toUpperCase(JR.char_at(JR.lget(f, :word), 0))]), :jm_append, [String.downcase(JR.substring(JR.lget(f, :word), 1))]), :jm_toString, [])))
            JR.call(p_stringBuilder, :jm_append, [JR.lget(f, :word)])
            jloop_n69295.(jloop_n69295, JR.int32(l_i + 1))
          end
        end
        jloop_n69295.(jloop_n69295, 0))
        throw({:jreturn, JR.call(p_stringBuilder, :jm_toString, [])})
    end)
  end
end


