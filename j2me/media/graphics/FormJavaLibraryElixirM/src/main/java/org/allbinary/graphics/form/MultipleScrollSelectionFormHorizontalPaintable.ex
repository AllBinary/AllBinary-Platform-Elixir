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
# package org.allbinary.graphics.form

defmodule MultipleScrollSelectionFormHorizontalPaintable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: ItemIndexPaintable
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :multipleScrollSelectionForm, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_multipleScrollSelectionForm) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_multipleScrollSelectionForm)
    this
  end

  def jinit(this, p_multipleScrollSelectionForm) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :multipleScrollSelectionForm, p_multipleScrollSelectionForm)
      ItemIndexPaintable.jinit(this)
      jinitfields(this)
        JR.put(this, :multipleScrollSelectionForm, JR.lget(f, :multipleScrollSelectionForm))
    end)
  end


  def jm_paint(this, p_graphics, p_index, p_item, p_dx, p_dy) when is_integer(p_index) and is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
      JR.lset(f, :index, p_index)
      JR.lset(f, :item, p_item)
      JR.lset(f, :dx, p_dx)
      JR.lset(f, :dy, p_dy)
        throw({:jreturn, JR.call(JR.get(this, :multipleScrollSelectionForm), :jm_paintHorizontal, [JR.lget(f, :graphics), JR.lget(f, :index), JR.lget(f, :item), JR.lget(f, :dx), JR.lget(f, :dy)])})
    end)
  end

  def jm_paint(this, a1, a2, a3, a4, a5), do: JR.scall(ItemIndexPaintable, :jm_paint, [this, a1, a2, a3, a4, a5])
end


