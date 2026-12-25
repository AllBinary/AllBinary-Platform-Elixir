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
# package org.allbinary.input.automation.module

defmodule MotionRectangleConstraints do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [MotionRectangleConstraintsInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isTooSmall), do: J.Rectangle
  def jparam_type(:jm_isAreaTooSmall), do: J.Rectangle
  def jparam_type(:jm_isTooBig), do: J.Rectangle
  def jparam_type(:jm_setMinDimension), do: Dimension
  def jparam_type(:jm_setMaxDimension), do: Dimension
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :minDimension, nil)
    JR.put(this, :maxDimension, nil)
    JR.put(this, :maxMotionRectangles, 0)
    JR.put(this, :minArea, 0)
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
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_getMinDimension(this) do
    _ = this
    JR.get(this, :minDimension)
  end


  def jm_getMaxDimension(this) do
    _ = this
    JR.get(this, :maxDimension)
  end


  def jm_isTooSmall(this, p_rectangle) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((JR.get(p_rectangle, :width) < JR.get(JR.call(this, :jm_getMinDimension, []), :width)) || (JR.get(p_rectangle, :height) < JR.get(JR.call(this, :jm_getMinDimension, []), :height))) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_isAreaTooSmall(this, p_rectangle) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.int32(JR.get(p_rectangle, :width) * JR.get(p_rectangle, :height)) < JR.call(this, :jm_getMinArea, [])) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_isTooBig(this, p_rectangle) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((JR.get(p_rectangle, :width) > JR.get(JR.call(this, :jm_getMaxDimension, []), :width)) || (JR.get(p_rectangle, :height) > JR.get(JR.call(this, :jm_getMaxDimension, []), :height))) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_isValid(this, p_frame, p_bufferedImage, p_rectangle) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_setMinDimension(this, p_minDimension) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :minDimension, p_minDimension)
    end)
  end


  def jm_setMaxDimension(this, p_maxDimension) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :maxDimension, p_maxDimension)
    end)
  end


  def jm_getMaxMotionRectangles(this) do
    _ = this
    JR.get(this, :maxMotionRectangles)
  end


  def jm_setMaxMotionRectangles(this, p_maxMotionRectangles) when is_integer(p_maxMotionRectangles) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :maxMotionRectangles, p_maxMotionRectangles)
    end)
  end


  def jm_getMinArea(this) do
    _ = this
    JR.get(this, :minArea)
  end


  def jm_setMinArea(this, p_minArea) when is_integer(p_minArea) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :minArea, p_minArea)
    end)
  end
end


