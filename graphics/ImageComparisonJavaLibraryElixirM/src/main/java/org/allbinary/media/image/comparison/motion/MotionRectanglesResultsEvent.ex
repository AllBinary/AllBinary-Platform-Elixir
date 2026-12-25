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

defmodule MotionRectanglesResultsEvent do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AllBinaryEventObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setMotionRectangles), do: MotionRectangles
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :frame, nil)
    JR.put(this, :motionRectangles, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_anyType, p_frame, p_motionRectangles) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_anyType, p_frame, p_motionRectangles)
    this
  end

  def jinit(this, p_anyType, p_frame, p_motionRectangles) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AllBinaryEventObject.jinit(this, p_anyType)
        MotionRectanglesResultsEvent.jinitfields(this)
        JR.rput(this, :frame, p_frame)
        JR.call(this, :jm_setMotionRectangles, [p_motionRectangles])
    end)
  end


  def jm_getMotionRectangles(this) do
    _ = this
    JR.get(this, :motionRectangles)
  end


  def jm_setMotionRectangles(this, p_motionRectangles) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :motionRectangles, p_motionRectangles)
    end)
  end


  def jm_getFrame(this) do
    _ = this
    JR.get(this, :frame)
  end
end


