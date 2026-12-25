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

defmodule NoMotionRectangleConstraints do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: MotionRectangleConstraints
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


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      MotionRectangleConstraints.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setMinDimension, [Dimension.jnew(0, 0)])
        JR.call(this, :jm_setMinArea, [0])
        JR.call(this, :jm_setMaxDimension, [Dimension.jnew(J.Integer.jstatic_MAX_VALUE(), J.Integer.jstatic_MAX_VALUE())])
        JR.call(this, :jm_setMaxMotionRectangles, [J.Integer.jstatic_MAX_VALUE()])
    end)
  end


  def jm_isValid(this, p_frame, p_bufferedImage, p_rectangle) do
    _ = this
    true
  end
end


