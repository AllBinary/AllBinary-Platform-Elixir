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
# package org.allbinary.logic.visual.dhtml.html

defmodule HtmlPostForm do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: HtmlForm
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


  def jnew(p_action) when (is_binary(p_action) or is_nil(p_action)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_action)
    this
  end

  def jinit(this, p_action) when (is_binary(p_action) or is_nil(p_action)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        HtmlForm.jinit(this, p_action)
        HtmlPostForm.jinitfields(this)
        JR.implicit(this, __MODULE__, :jm_setPost, [])
    end)
  end
end


