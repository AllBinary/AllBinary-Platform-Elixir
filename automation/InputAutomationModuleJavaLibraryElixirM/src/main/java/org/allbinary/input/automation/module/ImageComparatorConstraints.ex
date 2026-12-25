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

defmodule ImageComparatorConstraints do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [ImageComparatorConstraintsInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setAvoidVector), do: BasicArrayList
  def jparam_type(:jm_isImageValid), do: BufferedImage
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :avoidVector, nil)
    JR.put(this, :maxNonMatchingPixelDeltas, 0)
    JR.put(this, :doImageComparisonEveryNthFrame, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
    nil
  end


  def jnew(p_doImageComparisonEveryNthFrame) when is_integer(p_doImageComparisonEveryNthFrame) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_doImageComparisonEveryNthFrame)
    this
  end

  def jinit(this, p_doImageComparisonEveryNthFrame) when is_integer(p_doImageComparisonEveryNthFrame) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :doImageComparisonEveryNthFrame, p_doImageComparisonEveryNthFrame)
        JR.call(this, :jm_setAvoidVector, [BasicArrayListD.jnew()])
    end)
  end


  def jm_getAvoidVector(this) do
    _ = this
    JR.get(this, :avoidVector)
  end


  def jm_isColorAllowed(this, p_frame, p_point, p_color) when is_integer(p_frame) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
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
        JR.lset(f, :isCollsionWithAvoidRectangles, false)
        l_avoidVector = JR.call(this, :jm_getAvoidVector, [])
        l_size = JR.call(l_avoidVector, :jm_size, [])
        (jloop_n69235 = fn jloop_n69235, l_index ->
          if (l_index < l_size) do
            l_avoidRectangle = JR.call(l_avoidVector, :jm_get, [l_index])
            if RectangleCollisionUtil.jm_isCollision(l_avoidRectangle, p_rectangle) do
                JR.lset(f, :isCollsionWithAvoidRectangles, true)
            end
            jloop_n69235.(jloop_n69235, JR.int32(l_index + 1))
          end
        end
        jloop_n69235.(jloop_n69235, 0))
        throw({:jreturn, JR.lget(f, :isCollsionWithAvoidRectangles)})
    end)
  end

  def jm_isCollisionWithAvoidRectangles__LGPoint_2(this, p_point) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :isCollsionWithAvoidRectangles, false)
        l_avoidVector = JR.call(this, :jm_getAvoidVector, [])
        l_size = JR.call(l_avoidVector, :jm_size, [])
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < l_size) end, fn -> JR.lpostinc(f, :index, 1, :int32) end, fn ->
            l_avoidRectangle = JR.call(l_avoidVector, :jm_get, [JR.lget(f, :index)])
            if RectangleCollisionUtil.jm_isCollision(l_avoidRectangle, p_point) do
                JR.lset(f, :isCollsionWithAvoidRectangles, true)
                throw(:jbreak)
            end
        end)
        throw({:jreturn, JR.lget(f, :isCollsionWithAvoidRectangles)})
    end)
  end



  def jm_setAvoidVector(this, p_avoidVector) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :avoidVector, p_avoidVector)
    end)
  end


  def jm_getMaxNonMatchingPixelDeltas(this) do
    _ = this
    JR.get(this, :maxNonMatchingPixelDeltas)
  end


  def jm_setMaxNonMatchingPixelDeltas(this, p_maxNonMatchingPixelDeltas) when is_integer(p_maxNonMatchingPixelDeltas) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :maxNonMatchingPixelDeltas, p_maxNonMatchingPixelDeltas)
    end)
  end


  def jm_isFrameAllowed(this, p_frame) when is_integer(p_frame) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_remainder = (rem((JR.int32(p_frame + 1)), JR.get(this, :doImageComparisonEveryNthFrame)))
        JR.call(JR.get(this, :logUtil), :jm_putF, [" Frame: " <> JR.str(p_frame) <> " remainder: " <> JR.str(l_remainder) <> " this.doImageComparisonEveryNthFrame: " <> JR.str(JR.get(this, :doImageComparisonEveryNthFrame)), this, "isCollisionWithAvoidRectangles"])
        if (l_remainder == 0) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_isImageValid(this, p_bufferedImage) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_log(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_avoidVector = JR.call(this, :jm_getAvoidVector, [])
        l_size = JR.call(l_avoidVector, :jm_size, [])
        (jloop_n70495 = fn jloop_n70495, l_index ->
          if (l_index < l_size) do
            l_avoidRectangle = JR.call(l_avoidVector, :jm_get, [l_index])
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Avoid Rectangle: " <> JR.str(l_avoidRectangle), this, "log"])
            jloop_n70495.(jloop_n70495, JR.int32(l_index + 1))
          end
        end
        jloop_n70495.(jloop_n70495, 0))
    end)
  end
end


