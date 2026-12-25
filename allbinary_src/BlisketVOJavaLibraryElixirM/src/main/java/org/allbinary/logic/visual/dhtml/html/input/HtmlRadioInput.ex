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

defmodule HtmlRadioInput do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: HtmlValueInput
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :CHECKED, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :CHECKED, "checked")
    nil
  end


  def jnew(p_before, p_name, p_value, p_after) when (is_binary(p_before) or is_nil(p_before)) and (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_value) or is_nil(p_value)) and (is_binary(p_after) or is_nil(p_after)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_before, p_name, p_value, p_after)
    this
  end

  def jinit(this, p_before, p_name, p_value, p_after) when (is_binary(p_before) or is_nil(p_before)) and (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_value) or is_nil(p_value)) and (is_binary(p_after) or is_nil(p_after)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        HtmlValueInput.jinit(this, p_before, JR.get(HtmlInputData.jm_getInstance(), :RADIO), p_name, p_value, p_after)
        HtmlRadioInput.jinitfields(this)
    end)
  end


  def jm_setSelected(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(HtmlValueInput, :jm_addAttribute, [this, JR.get(this, :CHECKED), JR.get(BooleanFactory.jm_getInstance(), :TRUE_STRING)])
    end)
  end
end


