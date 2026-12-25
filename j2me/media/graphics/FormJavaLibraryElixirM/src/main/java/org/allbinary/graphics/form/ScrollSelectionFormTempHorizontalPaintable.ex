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

defmodule ScrollSelectionFormTempHorizontalPaintable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ItemIndexPaintable
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :scrollSelectionForm, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_scrollSelectionForm) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_scrollSelectionForm)
    this
  end

  def jinit(this, p_scrollSelectionForm) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      ItemIndexPaintable.jinit(this)
      jinitfields(this)
        JR.rput(this, :scrollSelectionForm, p_scrollSelectionForm)
    end)
  end


  def jm_paint(this, p_graphics, p_index, p_item, p_dx, p_dy) when is_integer(p_index) and is_integer(p_dx) and is_integer(p_dy) do
    _ = this
    JR.call(JR.get(this, :scrollSelectionForm), :jm_paintItemTempHorizontal, [p_graphics, p_index, p_item, p_dx, p_dy])
  end

  def jm_paint(this, a1, a2, a3, a4, a5), do: JR.scall(ItemIndexPaintable, :jm_paint, [this, a1, a2, a3, a4, a5])
end


