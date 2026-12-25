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
# package org.allbinary.media.image.comparison

defmodule ImageComparatorConstraintsInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isImageValid), do: BufferedImage
  def jparam_type(_), do: nil



  def jm_getMaxNonMatchingPixelDeltas(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getMaxNonMatchingPixelDeltas")})
    end)
  end


  def jm_isCollisionWithAvoidRectangles(this, p_rectangle) do
    cond do
      JR.instance_of(p_rectangle, J.Rectangle) -> jm_isCollisionWithAvoidRectangles__LRectangle_2(this, p_rectangle)
      true -> jm_isCollisionWithAvoidRectangles__LGPoint_2(this, p_rectangle)
    end
  end

  # Java overload isCollisionWithAvoidRectangles(GPoint point) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_isCollisionWithAvoidRectangles__LRectangle_2(this, p_rectangle) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "isCollisionWithAvoidRectangles")})
    end)
  end

  def jm_isCollisionWithAvoidRectangles__LGPoint_2(this, p_point) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "isCollisionWithAvoidRectangles")})
    end)
  end



  def jm_isColorAllowed(this, p_frame, p_point, p_color) when is_integer(p_frame) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "isColorAllowed")})
    end)
  end


  def jm_isImageValid(this, p_bufferedImage) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "isImageValid")})
    end)
  end


  def jm_isFrameAllowed(this, p_frame) when is_integer(p_frame) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "isFrameAllowed")})
    end)
  end
end


