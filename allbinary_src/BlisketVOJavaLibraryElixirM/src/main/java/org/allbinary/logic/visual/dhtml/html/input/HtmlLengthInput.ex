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
# package org.allbinary.logic.visual.dhtml.html.input

defmodule HtmlLengthInput do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: HtmlValueInput
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setMaxLength), do: J.Integer
  def jparam_type(:jm_setSize), do: J.Integer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :MAXLENGTH, nil)
    JR.put(this, :SIZE, nil)
    JR.put(this, :length, nil)
    JR.put(this, :size, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :MAXLENGTH, "MAXLENGTH")
        JR.rput(this, :SIZE, "SIZE")
        
        
    nil
  end


  def jnew(p_before, p_type, p_name, p_value, p_after) when (is_binary(p_before) or is_nil(p_before)) and (is_binary(p_type) or is_nil(p_type)) and (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_value) or is_nil(p_value)) and (is_binary(p_after) or is_nil(p_after)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_before, p_type, p_name, p_value, p_after)
    this
  end

  def jinit(this, p_before, p_type, p_name, p_value, p_after) when (is_binary(p_before) or is_nil(p_before)) and (is_binary(p_type) or is_nil(p_type)) and (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_value) or is_nil(p_value)) and (is_binary(p_after) or is_nil(p_after)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        HtmlValueInput.jinit(this, p_before, p_type, p_name, p_value, p_after)
        HtmlLengthInput.jinitfields(this)
    end)
  end


  def jm_setMaxLength(this, p_length) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :length, JR.new_string(JR.call(p_length, :jm_toString, [])))
        JR.implicit(this, __MODULE__, :jm_addAttribute, [JR.get(this, :MAXLENGTH), JR.get(this, :length)])
    end)
  end


  def jm_setSize(this, p_size) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :size, JR.new_string(JR.call(p_size, :jm_toString, [])))
        JR.implicit(this, __MODULE__, :jm_addAttribute, [JR.get(this, :MAXLENGTH), JR.get(this, :size)])
    end)
  end
end


