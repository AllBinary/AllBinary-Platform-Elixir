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
# package org.allbinary.media.image.comparison.motion

defmodule MotionRectangle do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [Cloneable]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setRectangle), do: J.Rectangle
  def jparam_type(:jm_setPixelDeltaVector), do: BasicArrayList
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :rectangle, nil)
    JR.put(this, :pixelDeltaVector, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_rectangle) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_rectangle)
    this
  end

  def jinit(this, p_rectangle) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setRectangle, [p_rectangle])
        JR.call(this, :jm_setPixelDeltaVector, [BasicArrayListD.jnew()])
    end)
  end


  def jm_getRectangle(this) do
    _ = this
    JR.get(this, :rectangle)
  end


  def jm_setRectangle(this, p_rectangle) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :rectangle, p_rectangle)
    end)
  end


  def jm_getPixelDeltaVector(this) do
    _ = this
    JR.get(this, :pixelDeltaVector)
  end


  def jm_setPixelDeltaVector(this, p_pixelDeltaVector) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :pixelDeltaVector, p_pixelDeltaVector)
    end)
  end


  def jm_clone(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_motionRectangle = MotionRectangle.jnew(JR.call(JR.call(this, :jm_getRectangle, []), :jm_clone, []))
        JR.call(l_motionRectangle, :jm_setPixelDeltaVector, [JR.call(JR.call(this, :jm_getPixelDeltaVector, []), :jm_clone, [])])
        throw({:jreturn, l_motionRectangle})
    end)
  end
end


