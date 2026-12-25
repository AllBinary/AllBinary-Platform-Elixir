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

defmodule PasswordValidator do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: TextFieldItemValidator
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


  def jnew(p_textFieldItem, p_min, p_max, p_allowOnEmpty) when is_integer(p_min) and is_integer(p_max) and is_boolean(p_allowOnEmpty) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_textFieldItem, p_min, p_max, p_allowOnEmpty)
    this
  end

  def jinit(this, p_textFieldItem, p_min, p_max, p_allowOnEmpty) when is_integer(p_min) and is_integer(p_max) and is_boolean(p_allowOnEmpty) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        TextFieldItemValidator.jinit(this, p_textFieldItem, p_min, p_max, p_allowOnEmpty)
        PasswordValidator.jinitfields(this)
    end)
  end
end


