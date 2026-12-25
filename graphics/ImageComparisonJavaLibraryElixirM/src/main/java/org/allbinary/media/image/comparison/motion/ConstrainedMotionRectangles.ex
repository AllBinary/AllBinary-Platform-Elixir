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

defmodule ConstrainedMotionRectangles do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: MotionRectangles
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_applyMotionRectangleConstraints), do: MotionRectangles
  def jparam_type(:jm_setMotionRectangleConstraintsInterface), do: MotionRectangleConstraintsInterface
  def jparam_type(_), do: nil

def jstatic_NAME(), do: "constrainedMotionRectangles_"
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :motionRectangleConstraintsInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
    nil
  end


  def jnew(p_motionRectangleConstraintsInterface, p_motionRectangles) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_motionRectangleConstraintsInterface, p_motionRectangles)
    this
  end

  def jinit(this, p_motionRectangleConstraintsInterface, p_motionRectangles) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        MotionRectangles.jinit(this, ConstrainedMotionRectangles.jstatic_NAME(), JR.call(p_motionRectangles, :jm_getImageComparisonResult, []))
        ConstrainedMotionRectangles.jinitfields(this)
        JR.call(this, :jm_setMotionRectangleConstraintsInterface, [p_motionRectangleConstraintsInterface])
    end)
  end


  def jm_applyMotionRectangleConstraints(this, p_motionRectangles) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Start - Size Before: " <> JR.str(JR.call(JR.call(p_motionRectangles, :jm_getVector, []), :jm_size, [])), this, "applyMotionRectangleConstraints"])
        l_bufferedImageArray = JR.call(JR.call(p_motionRectangles, :jm_getImageComparisonResult, []), :jm_getBufferedImages, [])
        l_bufferedImage = JR.aget(l_bufferedImageArray, 1)
        l_vector = BasicArrayListD.jnew()
        l_vector2 = JR.call(p_motionRectangles, :jm_getVector, [])
        l_size = JR.call(l_vector2, :jm_size, [])
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < l_size) end, fn -> JR.lpostinc(f, :index, 1, :int32) end, fn ->
            l_motionRectangle = JR.call(l_vector2, :jm_get, [JR.lget(f, :index)])
            l_rectangle = JR.call(l_motionRectangle, :jm_getRectangle, [])
            l_isTooSmall = JR.call(JR.call(this, :jm_getMotionRectangleConstraintsInterface, []), :jm_isTooSmall, [l_rectangle])
            if l_isTooSmall do
                throw(:jcontinue)
            end
            l_isAreaTooSmall = JR.call(JR.call(this, :jm_getMotionRectangleConstraintsInterface, []), :jm_isAreaTooSmall, [l_rectangle])
            if l_isAreaTooSmall do
                throw(:jcontinue)
            end
            l_isTooBig = JR.call(JR.call(this, :jm_getMotionRectangleConstraintsInterface, []), :jm_isTooBig, [l_rectangle])
            if l_isTooBig do
                throw(:jcontinue)
            end
            l_isValid = JR.call(JR.call(this, :jm_getMotionRectangleConstraintsInterface, []), :jm_isValid, [JR.call(JR.call(this, :jm_getImageComparisonResult, []), :jm_getFrameTwo, []), l_bufferedImage, JR.call(l_motionRectangle, :jm_getRectangle, [])])
            if !l_isValid do
                throw(:jcontinue)
            end
            if (((!l_isTooSmall && !l_isAreaTooSmall) && !l_isTooBig) && l_isValid) do
                JR.call(l_vector, :jm_add, [l_motionRectangle])
            end
        end)
        JR.call(this, :jm_setVector, [l_vector])
    end)
  end


  def jm_getMotionRectangleConstraintsInterface(this) do
    _ = this
    JR.get(this, :motionRectangleConstraintsInterface)
  end


  def jm_setMotionRectangleConstraintsInterface(this, p_motionRectangleConstraintsInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :motionRectangleConstraintsInterface, p_motionRectangleConstraintsInterface)
    end)
  end
end


