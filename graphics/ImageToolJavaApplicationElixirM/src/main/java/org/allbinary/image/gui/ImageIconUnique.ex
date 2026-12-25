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
# package org.allbinary.image.gui

defmodule ImageIconUnique do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ImageIcon
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :id, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_bufferedImage, p_index) when is_integer(p_index) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_bufferedImage, p_index)
    this
  end

  def jinit(this, p_bufferedImage, p_index) when is_integer(p_index) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        ImageIcon.jinit(this, p_bufferedImage)
        ImageIconUnique.jinitfields(this)
        JR.call(this, :jm_setId, [p_index])
    end)
  end


  def jm_getId(this) do
    _ = this
    JR.get(this, :id)
  end


  def jm_setId(this, p_id) when is_integer(p_id) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :id, p_id)
    end)
  end

  def jm_setId(this, a1), do: JR.scall(ImageIcon, :jm_setId, [this, a1])
end


