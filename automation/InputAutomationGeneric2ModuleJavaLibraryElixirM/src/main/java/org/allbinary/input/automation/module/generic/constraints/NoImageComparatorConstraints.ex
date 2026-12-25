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
# package org.allbinary.input.automation.module.generic.constraints

defmodule NoImageComparatorConstraints do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ImageComparatorConstraints
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isImageValid), do: BufferedImage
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


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        ImageComparatorConstraints.jinit(this, 1)
        NoImageComparatorConstraints.jinitfields(this)
        JR.call(this, :jm_setMaxNonMatchingPixelDeltas, [J.Integer.jstatic_MAX_VALUE()])
    end)
  end


  def jm_isColorAllowed(this, p_frame, p_point, p_color) when is_integer(p_frame) do
    _ = this
    true
  end

  def jm_isColorAllowed(this, a1, a2, a3), do: JR.scall(ImageComparatorConstraints, :jm_isColorAllowed, [this, a1, a2, a3])


  def jm_isImageValid(this, p_bufferedImage) do
    _ = this
    true
  end
end


