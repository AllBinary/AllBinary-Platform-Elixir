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
# package org.allbinary.animation.vector

defmodule VectorCenterGenerator do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_translate, 3), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_calculate), do: J.HashMap
  def jparam_type(:jm_transform), do: J.HashMap
  def jparam_type(:jm_getInstance), do: BasicArrayList
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :minX, 0)
    JR.put(this, :minY, 0)
    JR.put(this, :maxX, 0)
    JR.put(this, :maxY, 0)
    JR.put(this, :dx, 0)
    JR.put(this, :dy, 0)
    JR.put(this, :width, 0)
    JR.put(this, :height, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.put(this, :minX, J.Integer.jstatic_MAX_VALUE())
        JR.put(this, :minY, J.Integer.jstatic_MAX_VALUE())
        JR.put(this, :maxX, J.Integer.jstatic_MIN_VALUE())
        JR.put(this, :maxY, J.Integer.jstatic_MIN_VALUE())
        JR.put(this, :dx, 0)
        JR.put(this, :dy, 0)
        
        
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


  def jm_calculate(this, p_hashMap) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_graphicItemArray = JR.call(JR.call(p_hashMap, :jm_keySet, []), :jm_toArray, [])
        l_size = JR.alength(l_graphicItemArray)
        (jloop_n70079 = fn jloop_n70079, l_index ->
          if (l_index < l_size) do
            l_item = JR.call(p_hashMap, :jm_get, [JR.aget(l_graphicItemArray, l_index)])
            if (JR.call(l_item, :jm_getName, []) == LinesGraphicItem.jm_getStaticName()) do
                __MODULE__.jm_getInstance(this, JR.call(JR.call(l_item, :jm_getPointsInterface, []), :jm_getPoints, []))
            end
            jloop_n70079.(jloop_n70079, JR.int32(l_index + 1))
          end
        end
        jloop_n70079.(jloop_n70079, 0))
        JR.call(JR.get(this, :logUtil), :jm_putF, ["minX: " <> JR.str(JR.get(this, :minX)) <> " minY: " <> JR.str(JR.get(this, :minY)) <> " maxX: " <> JR.str(JR.get(this, :maxX)) <> " maxY: " <> JR.str(JR.get(this, :maxY)), this, JR.get(JR.get(this, :commonStrings), :GET_INSTANCE)])
        JR.call(this, :jm_setWidth, [JR.int32(JR.get(this, :maxX) - JR.get(this, :minX))])
        JR.call(this, :jm_setHeight, [JR.int32(JR.get(this, :maxY) - JR.get(this, :minY))])
        JR.lset(f, :max, JR.call(this, :jm_getWidth, []))
        if (JR.implicit(this, __MODULE__, :jm_getHeight, []) > JR.lget(f, :max)) do
            JR.lset(f, :max, JR.call(this, :jm_getHeight, []))
        end
        l_middle = div(JR.lget(f, :max), 2)
        l_commonLabels = CommonLabels.jm_getInstance()
        l_s = JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(l_commonLabels, :WIDTH_LABEL)]), :jm_appendint, [JR.implicit(this, __MODULE__, :jm_getWidth, [])]), :jm_append, [JR.get(l_commonLabels, :HEIGHT_LABEL)]), :jm_appendint, [JR.implicit(this, __MODULE__, :jm_getHeight, [])]), :jm_append, [" max: "]), :jm_appendint, [JR.lget(f, :max)]), :jm_append, [" middle: "]), :jm_appendint, [l_middle]), :jm_toString, [])
        JR.call(JR.get(this, :logUtil), :jm_putF, [l_s, this, JR.get(JR.get(this, :commonStrings), :GET_INSTANCE)])
        l_currentMiddleX = JR.int32(JR.get(this, :minX) + div(JR.call(this, :jm_getWidth, []), 2))
        l_currentMiddleY = JR.int32(JR.get(this, :minY) + div(JR.call(this, :jm_getHeight, []), 2))
        JR.put(this, :dx, JR.int32(l_middle - l_currentMiddleX))
        JR.put(this, :dy, JR.int32(l_middle - l_currentMiddleY))
    end)
  end


  def jm_transform(this, p_hashMap) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_calculate, [p_hashMap])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [" dx: "]), :jm_appendint, [JR.get(this, :dx)]), :jm_append, [" dy: "]), :jm_appendint, [JR.get(this, :dy)]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :GET_INSTANCE)])
        l_graphicItemArray = JR.call(JR.call(p_hashMap, :jm_keySet, []), :jm_toArray, [])
        l_size = JR.alength(l_graphicItemArray)
        (jloop_n71545 = fn jloop_n71545, l_index ->
          if (l_index < l_size) do
            l_item = JR.call(p_hashMap, :jm_get, [JR.aget(l_graphicItemArray, l_index)])
            l_list = VectorCenterGenerator.jm_translate(JR.call(JR.call(l_item, :jm_getPointsInterface, []), :jm_getPoints, []), JR.get(this, :dx), JR.get(this, :dy))
            l_newPoints = Points.jnew()
            JR.call(l_newPoints, :jm_addPoints, [l_list])
            JR.call(l_item, :jm_setPointsInterface, [l_newPoints])
            jloop_n71545.(jloop_n71545, JR.int32(l_index + 1))
          end
        end
        jloop_n71545.(jloop_n71545, 0))
    end)
  end


  def jm_getInstance(this, p_pointVector) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_size = JR.call(p_pointVector, :jm_size, [])
            (jloop_n71994 = fn jloop_n71994, l_index ->
              if (l_index < l_size) do
                l_point = JR.call(p_pointVector, :jm_get, [l_index])
                if (JR.call(l_point, :jm_getX, []) < JR.get(this, :minX)) do
                    JR.put(this, :minX, JR.call(l_point, :jm_getX, []))
                end
                if (JR.call(l_point, :jm_getX, []) > JR.get(this, :maxX)) do
                    JR.put(this, :maxX, JR.call(l_point, :jm_getX, []))
                end
                if (JR.call(l_point, :jm_getY, []) < JR.get(this, :minY)) do
                    JR.put(this, :minY, JR.call(l_point, :jm_getY, []))
                end
                if (JR.call(l_point, :jm_getY, []) > JR.get(this, :maxY)) do
                    JR.put(this, :maxY, JR.call(l_point, :jm_getY, []))
                end
                jloop_n71994.(jloop_n71994, JR.int32(l_index + 1))
              end
            end
            jloop_n71994.(jloop_n71994, 0))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :GET_INSTANCE), JR.lget(f, :e)])
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_translate(p_list, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = nil
        l_graphicsPipe = BasicGraphicsPipeline.jnew(p_list)
        JR.call(l_graphicsPipe, :jm_createMatrix, [])
        JR.call(l_graphicsPipe, :jm_translate, [p_x, p_y])
        throw({:jreturn, JR.call(l_graphicsPipe, :jm_getMatrix, [])})
    end)
  end


  def jm_getWidth(this) do
    _ = this
    JR.get(this, :width)
  end


  def jm_setWidth(this, p_width) when is_integer(p_width) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :width, p_width)
    end)
  end


  def jm_getHeight(this) do
    _ = this
    JR.get(this, :height)
  end


  def jm_setHeight(this, p_height) when is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :height, p_height)
    end)
  end
end


