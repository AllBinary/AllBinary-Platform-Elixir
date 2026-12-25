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
# package org.allbinary.string

defmodule CommonSeps do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(CommonSeps.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :NEW_LINE, nil)
    JR.put(this, :SEMICOLON, nil)
    JR.put(this, :EQUALS, nil)
    JR.put(this, :SPACE, nil)
    JR.put(this, :COMMA, nil)
    JR.put(this, :COLON, nil)
    JR.put(this, :PERIOD, nil)
    JR.put(this, :UNDERSCORE, nil)
    JR.put(this, :COLON_SEP, nil)
    JR.put(this, :COMMA_SEP, nil)
    JR.put(this, :PARENTHESIS_OPEN, nil)
    JR.put(this, :PARENTHESIS_CLOSE, nil)
    JR.put(this, :BRACE_OPEN, nil)
    JR.put(this, :BRACE_CLOSE, nil)
    JR.put(this, :BRACKET_OPEN, nil)
    JR.put(this, :BRACKET_CLOSE, nil)
    JR.put(this, :DASH, nil)
    JR.put(this, :PERCENT, nil)
    JR.put(this, :AMPERSAND, nil)
    JR.put(this, :FORWARD_SLASH, nil)
    JR.put(this, :BACK_SLASH, nil)
    JR.put(this, :QUESTION, nil)
    JR.put(this, :QUOTE, nil)
    JR.put(this, :QUOTE_END, nil)
    JR.put(this, :COMMENT, nil)
    JR.put(this, :INDENT, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :NEW_LINE, "\n")
        JR.rput(this, :SEMICOLON, ";")
        JR.rput(this, :EQUALS, "=")
        JR.rput(this, :SPACE, " ")
        JR.rput(this, :COMMA, ",")
        JR.rput(this, :COLON, ":")
        JR.rput(this, :PERIOD, ".")
        JR.rput(this, :UNDERSCORE, "_")
        JR.rput(this, :COLON_SEP, JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :COLON)]), :jm_append, [JR.get(this, :SPACE)]), :jm_toString, []))
        JR.rput(this, :COMMA_SEP, JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :COMMA)]), :jm_append, [JR.get(this, :SPACE)]), :jm_toString, []))
        JR.rput(this, :PARENTHESIS_OPEN, "(")
        JR.rput(this, :PARENTHESIS_CLOSE, ")")
        JR.rput(this, :BRACE_OPEN, "{")
        JR.rput(this, :BRACE_CLOSE, "}")
        JR.rput(this, :BRACKET_OPEN, "[")
        JR.rput(this, :BRACKET_CLOSE, "]")
        JR.rput(this, :DASH, "-")
        JR.rput(this, :PERCENT, "%")
        JR.rput(this, :AMPERSAND, "&")
        JR.rput(this, :FORWARD_SLASH, "/")
        JR.rput(this, :BACK_SLASH, "\\")
        JR.rput(this, :QUESTION, "?")
        JR.rput(this, :QUOTE, "\"")
        JR.rput(this, :QUOTE_END, "\",")
        JR.rput(this, :COMMENT, "//")
        JR.rput(this, :INDENT, "    ")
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
    CommonSeps.jstatic_instance()
  end
end


