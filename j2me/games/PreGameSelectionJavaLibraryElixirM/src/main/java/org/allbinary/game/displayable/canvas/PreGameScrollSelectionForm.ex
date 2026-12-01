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
# package org.allbinary.game.displayable.canvas

defmodule PreGameScrollSelectionForm do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: ScrollCurrentSelectionForm
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_init), do: Rectangle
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


  def jnew(p_title, p_items, p_formPaintableFactory, p_backgroundBasicColor, p_foregroundBasicColor) when (is_binary(p_title) or is_nil(p_title)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_title, p_items, p_formPaintableFactory, p_backgroundBasicColor, p_foregroundBasicColor)
    this
  end

  def jinit(this, p_title, p_items, p_formPaintableFactory, p_backgroundBasicColor, p_foregroundBasicColor) when (is_binary(p_title) or is_nil(p_title)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :title, p_title)
      JR.lset(f, :items, p_items)
      JR.lset(f, :formPaintableFactory, p_formPaintableFactory)
      JR.lset(f, :backgroundBasicColor, p_backgroundBasicColor)
      JR.lset(f, :foregroundBasicColor, p_foregroundBasicColor)
        ScrollCurrentSelectionForm.jinit(this, JR.lget(f, :title), JR.lget(f, :items), JR.lget(f, :formPaintableFactory), 0, 3, false, JR.lget(f, :backgroundBasicColor), JR.lget(f, :foregroundBasicColor))
        PreGameScrollSelectionForm.jinitfields(this)
    end)
  end


  def jm_init(this, p_rectangle) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :rectangle, p_rectangle)
        JR.scall(ScrollCurrentSelectionForm, :jm_init, [this, JR.lget(f, :rectangle), JR.get(FormTypeFactory.jm_getInstance(), :TEMP_HORIZONTAL_FORM)])
    end)
  end
end


