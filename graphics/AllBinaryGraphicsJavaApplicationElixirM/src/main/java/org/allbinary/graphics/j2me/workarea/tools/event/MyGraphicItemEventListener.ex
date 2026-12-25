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
# package org.allbinary.graphics.j2me.workarea.tools.event

defmodule MyGraphicItemEventListener do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_delete), do: MyGraphicItemEvent
  def jparam_type(:jm_duplicate), do: MyGraphicItemEvent
  def jparam_type(:jm_rotate), do: MyGraphicItemEvent
  def jparam_type(:jm_highlight), do: MyGraphicItemEvent
  def jparam_type(:jm_deselect), do: MyGraphicItemEvent
  def jparam_type(_), do: nil



  def jm_delete(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "delete")})
    end)
  end


  def jm_duplicate(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "duplicate")})
    end)
  end


  def jm_rotate(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "rotate")})
    end)
  end


  def jm_highlight(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "highlight")})
    end)
  end


  def jm_deselect(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "deselect")})
    end)
  end
end


