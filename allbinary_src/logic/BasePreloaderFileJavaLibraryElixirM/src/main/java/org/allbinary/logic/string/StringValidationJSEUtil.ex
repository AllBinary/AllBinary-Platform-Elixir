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

defmodule StringValidationJSEUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_isBlank, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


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


  def jm_isBlank(p_string) when (is_binary(p_string) or is_nil(p_string)) do
    JR.method(fn ->
      _ = nil
        l_len = JR.string_length(p_string)
        (jloop_n66174 = fn jloop_n66174, l_i ->
          if (l_i < l_len) do
            l_c = JR.char_at(p_string, l_i)
            if (J.Character.jm_isWhitespace(l_c) == false) do
                throw({:jreturn, false})
            end
            jloop_n66174.(jloop_n66174, JR.int32(l_i + 1))
          end
        end
        jloop_n66174.(jloop_n66174, 0))
        throw({:jreturn, true})
    end)
  end
end


