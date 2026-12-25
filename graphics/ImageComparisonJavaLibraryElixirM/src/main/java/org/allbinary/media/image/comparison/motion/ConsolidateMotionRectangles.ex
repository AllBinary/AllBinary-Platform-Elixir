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

defmodule ConsolidateMotionRectangles do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: MotionRectangles
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_remove), do: BasicArrayList
  def jparam_type(_), do: nil

def jstatic_NAME(), do: "consolidatedMotionRectangles_"
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
    nil
  end


  def jnew(p_motionRectangles) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_motionRectangles)
    this
  end

  def jinit(this, p_motionRectangles) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        MotionRectangles.jinit(this, ConsolidateMotionRectangles.jstatic_NAME(), JR.call(p_motionRectangles, :jm_getImageComparisonResult, []))
        ConsolidateMotionRectangles.jinitfields(this)
        l_vector = JR.call(p_motionRectangles, :jm_getVector, [])
        l_size = JR.call(l_vector, :jm_size, [])
        (jloop_n69272 = fn jloop_n69272, l_index ->
          if (l_index < l_size) do
            l_motionRectangle = JR.call(l_vector, :jm_get, [l_index])
            JR.call(l_vector, :jm_add, [JR.call(l_motionRectangle, :jm_clone, [])])
            jloop_n69272.(jloop_n69272, JR.int32(l_index + 1))
          end
        end
        jloop_n69272.(jloop_n69272, 0))
        __MODULE__.jm_consolidateMotionRectangles(this)
    end)
  end


  def jm_consolidateMotionRectangles(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_vector = JR.call(this, :jm_getVector, [])
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Start - Size Before: " <> JR.str(JR.call(l_vector, :jm_size, [])), this, "consolidateMotionRectangleConstraints"])
        l_removeVector = BasicArrayListD.jnew()
        l_size = JR.call(l_vector, :jm_size, [])
        (jloop_n69714 = fn jloop_n69714, l_index ->
          if (l_index < l_size) do
            l_motionRectangle = JR.call(l_vector, :jm_get, [l_index])
            (jloop_n69788 = fn jloop_n69788, l_i ->
              if (l_i < JR.call(l_vector, :jm_size, [])) do
                l_motionRectangle2 = JR.call(l_vector, :jm_get, [l_i])
                l_rectangle = JR.call(l_motionRectangle, :jm_getRectangle, [])
                l_rectangle2 = JR.call(l_motionRectangle2, :jm_getRectangle, [])
                l_x2 = JR.int32(JR.get(l_rectangle, :x) + JR.get(l_rectangle, :width))
                l_y2 = JR.int32(JR.get(l_rectangle, :y) + JR.get(l_rectangle, :height))
                l_rightX = JR.int32(JR.get(l_rectangle2, :x) + JR.get(l_rectangle2, :width))
                l_bottomY = JR.int32(JR.get(l_rectangle2, :y) + JR.get(l_rectangle2, :height))
                if ((((JR.get(l_rectangle, :x) <= JR.get(l_rectangle2, :x)) && (JR.get(l_rectangle, :y) <= JR.get(l_rectangle2, :y))) && (l_x2 >= l_rightX)) && (l_y2 >= l_bottomY)) do
                    JR.call(l_removeVector, :jm_add, [l_motionRectangle2])
                end
                jloop_n69788.(jloop_n69788, JR.int32(l_i + 1))
              end
            end
            jloop_n69788.(jloop_n69788, JR.int32(l_index + 1)))
            jloop_n69714.(jloop_n69714, JR.int32(l_index + 1))
          end
        end
        jloop_n69714.(jloop_n69714, 0))
        __MODULE__.jm_remove(this, l_removeVector)
    end)
  end


  def jm_remove(this, p_removeVector) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_vector = JR.call(this, :jm_getVector, [])
        l_size = JR.call(p_removeVector, :jm_size, [])
        (jloop_n70668 = fn jloop_n70668, l_index ->
          if (l_index < l_size) do
            JR.call(l_vector, :jm_remove, [JR.call(p_removeVector, :jm_get, [l_index])])
            jloop_n70668.(jloop_n70668, JR.int32(l_index + 1))
          end
        end
        jloop_n70668.(jloop_n70668, 0))
    end)
  end
end


