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
# package org.allbinary.animation

defmodule VectorAnimationUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toAnimationArrayFromListOfPointList), do: BasicArrayList
  def jparam_type(:jm_toFrameArrayFromPointBasicArrayList), do: BasicArrayList
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> VectorAnimationUtil.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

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


  def jm_getInstance() do
    VectorAnimationUtil.jstatic_instance()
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


  def jm_toAnimationArrayFromListOfPointListWithPointsPerFrame(this, p_vector, p_pointsPerFrame) when is_integer(p_pointsPerFrame) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_size = JR.call(p_vector, :jm_size, [])
        l_points = JR.anew_of(l_size, fn -> JR.anew_of(p_pointsPerFrame, fn -> JR.anew(2, 0) end) end)
        JR.lset(f, :nextBasicArrayList, nil)
        JR.lset(f, :framePoints, nil)
        (jloop_n65952 = fn jloop_n65952, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :nextBasicArrayList, JR.aget(JR.get(p_vector, :objectArray), l_index))
            JR.lset(f, :framePoints, JR.call(this, :jm_toFrameArrayFromPointBasicArrayList, [JR.lget(f, :nextBasicArrayList)]))
            (jloop_n66056 = fn jloop_n66056, l_pointIndex ->
              if (l_pointIndex < JR.alength(JR.lget(f, :framePoints))) do
                JR.aset(JR.aget(JR.aget(l_points, l_index), l_pointIndex), 0, JR.aget(JR.aget(JR.lget(f, :framePoints), l_pointIndex), 0))
                JR.aset(JR.aget(JR.aget(l_points, l_index), l_pointIndex), 1, JR.aget(JR.aget(JR.lget(f, :framePoints), l_pointIndex), 1))
                jloop_n66056.(jloop_n66056, JR.int32(l_pointIndex + 1))
              end
            end
            jloop_n66056.(jloop_n66056, 0))
            jloop_n65952.(jloop_n65952, JR.int32(l_index + 1))
          end
        end
        jloop_n65952.(jloop_n65952, 0))
        throw({:jreturn, l_points})
    end)
  end


  def jm_toAnimationArrayFromListOfPointList(this, p_vector) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_size = JR.call(p_vector, :jm_size, [])
        l_points = JR.anew_of(l_size, fn -> JR.anew_of(0, fn -> JR.anew(0, 0) end) end)
        JR.lset(f, :nextBasicArrayList, nil)
        JR.lset(f, :framePoints, nil)
        (jloop_n66648 = fn jloop_n66648, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :nextBasicArrayList, JR.aget(JR.get(p_vector, :objectArray), l_index))
            JR.lset(f, :framePoints, JR.call(this, :jm_toFrameArrayFromPointBasicArrayList, [JR.lget(f, :nextBasicArrayList)]))
            JR.aset(l_points, l_index, JR.anew_of(JR.alength(JR.lget(f, :framePoints)), fn -> JR.anew(2, 0) end))
            (jloop_n66820 = fn jloop_n66820, l_pointIndex ->
              if (l_pointIndex < JR.alength(JR.lget(f, :framePoints))) do
                JR.aset(JR.aget(JR.aget(l_points, l_index), l_pointIndex), 0, JR.aget(JR.aget(JR.lget(f, :framePoints), l_pointIndex), 0))
                JR.aset(JR.aget(JR.aget(l_points, l_index), l_pointIndex), 1, JR.aget(JR.aget(JR.lget(f, :framePoints), l_pointIndex), 1))
                jloop_n66820.(jloop_n66820, JR.int32(l_pointIndex + 1))
              end
            end
            jloop_n66820.(jloop_n66820, 0))
            jloop_n66648.(jloop_n66648, JR.int32(l_index + 1))
          end
        end
        jloop_n66648.(jloop_n66648, 0))
        throw({:jreturn, l_points})
    end)
  end


  def jm_toFrameArrayFromPointBasicArrayList(this, p_list) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_points = JR.anew_of(JR.call(p_list, :jm_size, []), fn -> JR.anew(2, 0) end)
        l_size = JR.call(p_list, :jm_size, [])
        (jloop_n67317 = fn jloop_n67317, l_index ->
          if (l_index < l_size) do
            l_nextPoint = JR.aget(JR.get(p_list, :objectArray), l_index)
            JR.aset(JR.aget(l_points, l_index), 0, JR.call(l_nextPoint, :jm_getX, []))
            JR.aset(JR.aget(l_points, l_index), 1, JR.call(l_nextPoint, :jm_getY, []))
            jloop_n67317.(jloop_n67317, JR.int32(l_index + 1))
          end
        end
        jloop_n67317.(jloop_n67317, 0))
        throw({:jreturn, l_points})
    end)
  end
end


