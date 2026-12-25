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
# package org.allbinary.vector

defmodule PointsUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(PointsUtil.jnew()) end)
    end)
    nil
  end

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

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    PointsUtil.jstatic_instance()
  end


  def jm_adjustXY(this, p_points, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_size = JR.alength(p_points)
        l_newPoints = JR.anew_of(l_size, fn -> JR.anew_of(0, fn -> JR.anew(0, 0) end) end)
        (jloop_n66028 = fn jloop_n66028, l_index ->
          if (l_index < l_size) do
            l_size2 = JR.alength(JR.aget(p_points, l_index))
            JR.aset(l_newPoints, l_index, JR.anew_of(l_size2, fn -> JR.anew(2, 0) end))
            (jloop_n66154 = fn jloop_n66154, l_index2 ->
              if (l_index2 < l_size2) do
                if (JR.aget(JR.aget(JR.aget(p_points, l_index), l_index2), 0) != 1000) do
                    JR.aset(JR.aget(JR.aget(l_newPoints, l_index), l_index2), 0, JR.add(JR.aget(JR.aget(JR.aget(p_points, l_index), l_index2), 0), p_x))
                    JR.aset(JR.aget(JR.aget(l_newPoints, l_index), l_index2), 1, JR.add(JR.aget(JR.aget(JR.aget(p_points, l_index), l_index2), 1), p_y))
                else
                    JR.aset(JR.aget(JR.aget(l_newPoints, l_index), l_index2), 0, 1000)
                    JR.aset(JR.aget(JR.aget(l_newPoints, l_index), l_index2), 1, 1000)
                end
                jloop_n66154.(jloop_n66154, JR.int32(l_index2 + 1))
              end
            end
            jloop_n66154.(jloop_n66154, 0))
            jloop_n66028.(jloop_n66028, JR.int32(l_index + 1))
          end
        end
        jloop_n66028.(jloop_n66028, 0))
        throw({:jreturn, l_newPoints})
    end)
  end


  def jm_adjust(this, p_points, p_both) when is_integer(p_both) do
    _ = this
    JR.call(this, :jm_adjust, [p_points, p_both, p_both])
  end


  def jm_adjust(this, p_points, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_newPoints = JR.anew_of(JR.alength(p_points), fn -> JR.anew(2, 0) end)
        (jloop_n67003 = fn jloop_n67003, l_index2 ->
          if (l_index2 < JR.alength(p_points)) do
            if (JR.aget(JR.aget(p_points, l_index2), 0) != 1000) do
                JR.aset(JR.aget(l_newPoints, l_index2), 0, JR.add(JR.aget(JR.aget(p_points, l_index2), 0), p_x))
                JR.aset(JR.aget(l_newPoints, l_index2), 1, JR.add(JR.aget(JR.aget(p_points, l_index2), 1), p_y))
            else
                JR.aset(JR.aget(l_newPoints, l_index2), 0, 1000)
                JR.aset(JR.aget(l_newPoints, l_index2), 1, 1000)
            end
            jloop_n67003.(jloop_n67003, JR.int32(l_index2 + 1))
          end
        end
        jloop_n67003.(jloop_n67003, 0))
        throw({:jreturn, l_newPoints})
    end)
  end
end


