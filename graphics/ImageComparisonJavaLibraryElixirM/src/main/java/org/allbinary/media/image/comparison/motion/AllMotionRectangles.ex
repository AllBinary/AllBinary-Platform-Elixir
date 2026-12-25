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

defmodule AllMotionRectangles do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: MotionRectangles
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_createMotionRectangles), do: ImageComparisonResult
  def jparam_type(:jm_addPixelDeltaToExistingMotionRectangle), do: PixelDelta
  def jparam_type(:jm_addPixelDeltaToAMotionRectangle), do: PixelDelta
  def jparam_type(_), do: nil

def jstatic_NAME(), do: "allMotionRectangles_"
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)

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


  def jnew(p_imageComparisonResult) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_imageComparisonResult)
    this
  end

  def jinit(this, p_imageComparisonResult) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        MotionRectangles.jinit(this, AllMotionRectangles.jstatic_NAME(), p_imageComparisonResult)
        AllMotionRectangles.jinitfields(this)
        __MODULE__.jm_createMotionRectangles(this, p_imageComparisonResult)
    end)
  end


  def jm_createMotionRectangles(this, p_imageComparisonInfo) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_vector = JR.call(p_imageComparisonInfo, :jm_getNonMatchingPixelVector, [])
        l_size = JR.call(l_vector, :jm_size, [])
        (jloop_n68049 = fn jloop_n68049, l_index ->
          if (l_index < l_size) do
            l_pixelDelta = JR.call(l_vector, :jm_get, [l_index])
            __MODULE__.jm_addPixelDeltaToAMotionRectangle(this, l_pixelDelta)
            jloop_n68049.(jloop_n68049, JR.int32(l_index + 1))
          end
        end
        jloop_n68049.(jloop_n68049, 0))
    end)
  end


  def jm_addPixelDeltaToExistingMotionRectangle(this, p_pixelDelta) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_vector = JR.call(this, :jm_getVector, [])
        l_size = JR.call(l_vector, :jm_size, [])
        (jloop_n68366 = fn jloop_n68366, l_index ->
          if (l_index < l_size) do
            l_motionRectangle = JR.call(l_vector, :jm_get, [l_index])
            if __MODULE__.jm_shouldPixelDeltaPartOfMotionRectangle(this, l_motionRectangle, p_pixelDelta) do
                JR.lset(f, :newWidth, JR.int32(JR.call(JR.call(p_pixelDelta, :jm_getPoint, []), :jm_getX, []) - JR.get(JR.call(l_motionRectangle, :jm_getRectangle, []), :x)))
                JR.lset(f, :newHeight, JR.int32(JR.call(JR.call(p_pixelDelta, :jm_getPoint, []), :jm_getY, []) - JR.get(JR.call(l_motionRectangle, :jm_getRectangle, []), :y)))
                if (JR.lget(f, :newWidth) < JR.get(JR.call(l_motionRectangle, :jm_getRectangle, []), :width)) do
                    JR.lset(f, :newWidth, JR.get(JR.call(l_motionRectangle, :jm_getRectangle, []), :width))
                end
                if (JR.lget(f, :newHeight) < JR.get(JR.call(l_motionRectangle, :jm_getRectangle, []), :height)) do
                    JR.lset(f, :newHeight, JR.get(JR.call(l_motionRectangle, :jm_getRectangle, []), :height))
                end
                JR.call(JR.call(l_motionRectangle, :jm_getRectangle, []), :jm_setSize, [JR.lget(f, :newWidth), JR.lget(f, :newHeight)])
                throw({:jreturn, true})
            end
            jloop_n68366.(jloop_n68366, JR.int32(l_index + 1))
          end
        end
        jloop_n68366.(jloop_n68366, 0))
        throw({:jreturn, false})
    end)
  end


  def jm_addPixelDeltaToAMotionRectangle(this, p_pixelDelta) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !__MODULE__.jm_addPixelDeltaToExistingMotionRectangle(this, p_pixelDelta) do
            l_newRectangle = J.Rectangle.jnew(JR.call(JR.call(p_pixelDelta, :jm_getPoint, []), :jm_getX, []), JR.call(JR.call(p_pixelDelta, :jm_getPoint, []), :jm_getY, []), 1, 1)
            l_motionRectangle = MotionRectangle.jnew(l_newRectangle)
            JR.call(JR.call(l_motionRectangle, :jm_getPixelDeltaVector, []), :jm_add, [p_pixelDelta])
            JR.call(JR.call(this, :jm_getVector, []), :jm_add, [l_motionRectangle])
        end
    end)
  end


  def jm_shouldPixelDeltaPartOfMotionRectangle(this, p_motionRectangle, p_pixelDelta) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :isPixelLeftOfTheRectangle, false)
        if (JR.get(JR.call(p_motionRectangle, :jm_getRectangle, []), :y) > JR.call(JR.call(p_pixelDelta, :jm_getPoint, []), :jm_getY, [])) do
            throw({:jexception, JR.exception("Exception", "PixelAboveTheRectangle")})
        end
        if (JR.get(JR.call(p_motionRectangle, :jm_getRectangle, []), :x) > JR.call(JR.call(p_pixelDelta, :jm_getPoint, []), :jm_getX, [])) do
            JR.lset(f, :isPixelLeftOfTheRectangle, true)
        end
        if !JR.lget(f, :isPixelLeftOfTheRectangle) do
            throw({:jreturn, __MODULE__.jm_isPixelDeltaLikelyPartOfMotionRectangle(this, p_motionRectangle, p_pixelDelta)})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_isPixelDeltaLikelyPartOfMotionRectangle(this, p_motionRectangle, p_pixelDelta) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_maxX = JR.int32(JR.get(JR.call(p_motionRectangle, :jm_getRectangle, []), :x) + JR.get(JR.call(p_motionRectangle, :jm_getRectangle, []), :width))
        l_maxY = JR.int32(JR.get(JR.call(p_motionRectangle, :jm_getRectangle, []), :y) + JR.get(JR.call(p_motionRectangle, :jm_getRectangle, []), :height))
        l_horizontalDistance = JR.int32(JR.call(JR.call(p_pixelDelta, :jm_getPoint, []), :jm_getX, []) - l_maxX)
        l_verticalDistance = JR.int32(JR.call(JR.call(p_pixelDelta, :jm_getPoint, []), :jm_getY, []) - l_maxY)
        if ((l_horizontalDistance < JR.get(this, :MAX_PIXEL_DISTANCE_THRESHOLD)) && (l_verticalDistance < JR.get(this, :MAX_PIXEL_DISTANCE_THRESHOLD))) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end


