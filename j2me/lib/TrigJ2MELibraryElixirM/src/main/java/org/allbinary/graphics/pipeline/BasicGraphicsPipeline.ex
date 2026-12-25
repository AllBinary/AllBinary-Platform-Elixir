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
# package org.allbinary.graphics.pipeline

defmodule BasicGraphicsPipeline do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setInitMatrix), do: BasicArrayList
  def jparam_type(:jm_rotateToAngle), do: Angle
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :pointBasicArrayList, nil)
    JR.put(this, :noDecimalTrigTable, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :noDecimalTrigTable, NoDecimalTrigTable.jm_getInstance())
    nil
  end


  def jnew(p_points) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_points)
    this
  end

  def jinit(this, p_points) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :pointBasicArrayList, p_points)
    end)
  end


  def jm_setInitMatrix(this, p_points) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :pointBasicArrayList, p_points)
    end)
  end


  def jm_createMatrix(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_translate(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_newBasicArrayList = BasicArrayListD.jnew()
        l_size = JR.call(JR.get(this, :pointBasicArrayList), :jm_size, [])
        l_pointFactory = PointFactory.jm_getInstance()
        JR.lset(f, :secondPoint, nil)
        (jloop_n67202 = fn jloop_n67202, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :secondPoint, JR.aget(JR.get(JR.get(this, :pointBasicArrayList), :objectArray), l_index))
            if (JR.call(JR.lget(f, :secondPoint), :jm_getX, []) != 1000) do
                JR.call(l_newBasicArrayList, :jm_add, [JR.call(l_pointFactory, :jm_createXY, [JR.int32(JR.call(JR.lget(f, :secondPoint), :jm_getX, []) + p_x), JR.int32(JR.call(JR.lget(f, :secondPoint), :jm_getY, []) + p_y)])])
            else
                JR.call(l_newBasicArrayList, :jm_add, [JR.lget(f, :secondPoint)])
            end
            jloop_n67202.(jloop_n67202, JR.int32(l_index + 1))
          end
        end
        jloop_n67202.(jloop_n67202, 0))
        JR.rput(this, :pointBasicArrayList, l_newBasicArrayList)
    end)
  end


  def jm_rotateToAngle(this, p_angle) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_rotate(this, JR.int32(JR.call(p_angle, :jm_getValue, [])))
    end)
  end


  def jm_rotate(this, p_angle) when is_integer(p_angle) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_newBasicArrayList = BasicArrayListD.jnew()
        JR.lset(f, :secondPoint, nil)
        JR.lset(f, :y, 0)
        JR.lset(f, :secondX, 0)
        JR.lset(f, :secondY, 0)
        JR.lset(f, :point, nil)
        l_pointFactory = PointFactory.jm_getInstance()
        l_size = JR.call(JR.get(this, :pointBasicArrayList), :jm_size, [])
        JR.lset(f, :sin, 0)
        JR.lset(f, :cos, 0)
        (jloop_n68048 = fn jloop_n68048, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :secondPoint, JR.aget(JR.get(JR.get(this, :pointBasicArrayList), :objectArray), l_index))
            if (JR.call(JR.lget(f, :secondPoint), :jm_getX, []) != 1000) do
                JR.lset(f, :sin, JR.call(JR.get(this, :noDecimalTrigTable), :jm_sin, [p_angle]))
                JR.lset(f, :cos, JR.call(JR.get(this, :noDecimalTrigTable), :jm_cos, [p_angle]))
                JR.lset(f, :y, JR.int64(JR.call(JR.lget(f, :secondPoint), :jm_getY, []) * JR.lget(f, :sin)))
                JR.lset(f, :secondX, JR.int64((JR.int64(JR.call(JR.lget(f, :secondPoint), :jm_getX, []) * JR.lget(f, :cos))) - JR.lget(f, :y)))
                JR.lset(f, :secondY, JR.int64((JR.int64(JR.call(JR.lget(f, :secondPoint), :jm_getX, []) * JR.lget(f, :sin))) + (JR.int64(JR.call(JR.lget(f, :secondPoint), :jm_getY, []) * JR.lget(f, :cos)))))
                JR.lset(f, :point, JR.call(l_pointFactory, :jm_createXY, [div(JR.int32(JR.lget(f, :secondX)), 10000), div(JR.int32(JR.lget(f, :secondY)), 10000)]))
                JR.call(l_newBasicArrayList, :jm_add, [JR.lget(f, :point)])
            else
                JR.call(l_newBasicArrayList, :jm_add, [JR.lget(f, :secondPoint)])
            end
            jloop_n68048.(jloop_n68048, JR.int32(l_index + 1))
          end
        end
        jloop_n68048.(jloop_n68048, 0))
        JR.rput(this, :pointBasicArrayList, l_newBasicArrayList)
    end)
  end


  def jm_mirror(this, p_width) when is_integer(p_width) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_pointFactory = PointFactory.jm_getInstance()
        l_halfWidth = (Bitwise.bsr(p_width, 1))
        l_newBasicArrayList = BasicArrayListD.jnew()
        JR.lset(f, :secondPoint, nil)
        JR.lset(f, :newX, 0)
        JR.lset(f, :point, nil)
        l_size = JR.call(JR.get(this, :pointBasicArrayList), :jm_size, [])
        (jloop_n69029 = fn jloop_n69029, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :secondPoint, JR.aget(JR.get(JR.get(this, :pointBasicArrayList), :objectArray), l_index))
            if (JR.call(JR.lget(f, :secondPoint), :jm_getX, []) != 1000) do
                JR.lset(f, :newX, 0)
                if (JR.call(JR.lget(f, :secondPoint), :jm_getX, []) > l_halfWidth) do
                    JR.lset(f, :newX, JR.int32(l_halfWidth - (JR.int32(JR.call(JR.lget(f, :secondPoint), :jm_getX, []) - l_halfWidth))))
                else
                    JR.lset(f, :newX, JR.int32(l_halfWidth + (JR.int32(l_halfWidth - JR.call(JR.lget(f, :secondPoint), :jm_getX, [])))))
                end
                JR.lset(f, :point, JR.call(l_pointFactory, :jm_createXY, [JR.lget(f, :newX), JR.call(JR.lget(f, :secondPoint), :jm_getY, [])]))
                JR.call(l_newBasicArrayList, :jm_add, [JR.lget(f, :point)])
            else
                JR.call(l_newBasicArrayList, :jm_add, [JR.lget(f, :secondPoint)])
            end
            jloop_n69029.(jloop_n69029, JR.int32(l_index + 1))
          end
        end
        jloop_n69029.(jloop_n69029, 0))
        JR.rput(this, :pointBasicArrayList, l_newBasicArrayList)
    end)
  end


  def jm_getMatrix(this) do
    _ = this
    JR.get(this, :pointBasicArrayList)
  end
end


