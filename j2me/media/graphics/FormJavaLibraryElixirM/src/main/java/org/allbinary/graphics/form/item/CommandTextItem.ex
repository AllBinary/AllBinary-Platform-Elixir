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
# package org.allbinary.graphics.form.item

defmodule CommandTextItem do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ABTextItem
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :command, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_command, p_layout, p_altText, p_backgroundBasicColor, p_foregroundBasicColor) when is_integer(p_layout) and (is_binary(p_altText) or is_nil(p_altText)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_command, p_layout, p_altText, p_backgroundBasicColor, p_foregroundBasicColor)
    this
  end

  def jinit(this, p_command, p_layout, p_altText, p_backgroundBasicColor, p_foregroundBasicColor) when is_integer(p_layout) and (is_binary(p_altText) or is_nil(p_altText)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        ABTextItem.jinit(this, JR.call(p_command, :jm_getLabel, []), p_layout, p_altText, p_backgroundBasicColor, p_foregroundBasicColor)
        CommandTextItem.jinitfields(this)
        JR.rput(this, :command, p_command)
    end)
  end


  def jm_isFocusable(this) do
    _ = this
    true
  end


  def jm_getCommand(this) do
    _ = this
    JR.get(this, :command)
  end
end


