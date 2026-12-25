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
# package org.allbinary.graphics.j2me.workarea.canvas.event

defmodule MyCanvasEventListener do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_delete), do: MyCanvasEvent
  def jparam_type(:jm_duplicate), do: MyCanvasEvent
  def jparam_type(:jm_select), do: MyCanvasEvent
  def jparam_type(:jm_rotate), do: MyCanvasEvent
  def jparam_type(:jm_explode), do: MyCanvasEvent
  def jparam_type(:jm_autoExplode), do: MyCanvasEvent
  def jparam_type(:jm_center), do: MyCanvasEvent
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


  def jm_select(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "select")})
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


  def jm_explode(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "explode")})
    end)
  end


  def jm_autoExplode(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "autoExplode")})
    end)
  end


  def jm_center(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "center")})
    end)
  end
end


