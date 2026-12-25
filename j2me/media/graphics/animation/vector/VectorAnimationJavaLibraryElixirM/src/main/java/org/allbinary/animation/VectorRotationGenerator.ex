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

defmodule VectorRotationGenerator do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getInstance), do: VectorInfo
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(VectorRotationGenerator.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :vectorAnimationUtil, nil)
    JR.put(this, :angleFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :vectorAnimationUtil, VectorAnimationUtil.jm_getInstance())
        JR.rput(this, :angleFactory, AngleFactory.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    VectorRotationGenerator.jstatic_instance()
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


  def jm_getInstance(this, p_vectorRotationInfo) do
    _ = this
    JR.call(this, :jm_getInstanceFrames, [JR.call(p_vectorRotationInfo, :jm_getWidth, []), JR.call(p_vectorRotationInfo, :jm_getHeight, []), JR.call(p_vectorRotationInfo, :jm_getPoints, []), JR.call(p_vectorRotationInfo, :jm_getTotalFrames, [])])
  end


  def jm_getInstanceFrames(this, p_width, p_height, p_points, p_frames) when is_integer(p_width) and is_integer(p_height) and is_integer(p_frames) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_totalAngle = JR.get(JR.get(this, :angleFactory), :TOTAL_ANGLE)
            l_angleIncrement = JR.idiv(JR.int32(l_totalAngle), p_frames)
            l_pointsBasicArrayList = BasicArrayListS.jnew(JR.idiv(JR.int32(l_totalAngle), l_angleIncrement))
            l_pointBasicArrayList = BasicArrayListS.jnew(JR.alength(p_points))
            l_pointFactory = PointFactory.jm_getInstance()
            l_size = JR.alength(p_points)
            (jloop_n69363 = fn jloop_n69363, l_index ->
              if (l_index < l_size) do
                JR.call(l_pointBasicArrayList, :jm_add, [JR.call(l_pointFactory, :jm_createXY, [JR.aget(JR.aget(p_points, l_index), 0), JR.aget(JR.aget(p_points, l_index), 1)])])
                jloop_n69363.(jloop_n69363, JR.int32(l_index + 1))
              end
            end
            jloop_n69363.(jloop_n69363, 0))
            JR.lset(f, :index, 0)
            JR.jwhile(fn -> (JR.lget(f, :index) < JR.int32(l_totalAngle)) end, fn ->
                JR.call(l_pointsBasicArrayList, :jm_add, [JR.call(this, :jm_getListAtAngle, [p_width, p_height, l_pointBasicArrayList, JR.call(JR.get(this, :angleFactory), :jm_getAt, [JR.lget(f, :index)])])])
                JR.lset(f, :index, JR.int32(JR.lget(f, :index) + l_angleIncrement))
            end)
            l_newPoints = JR.call(JR.get(this, :vectorAnimationUtil), :jm_toAnimationArrayFromListOfPointListWithPointsPerFrame, [l_pointsBasicArrayList, JR.call(l_pointBasicArrayList, :jm_size, [])])
            throw({:jreturn, l_newPoints})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :GET_INSTANCE), JR.lget(f, :e)])
            throw({:jreturn, JR.get(NullUtil.jm_getInstance(), :NULL_INT_ARRAY_ARRAY_ARRAY)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getListAtAngle(this, p_width, p_height, p_pointBasicArrayList, p_angle) when is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_graphicsPipe = BasicGraphicsPipeline.jnew(p_pointBasicArrayList)
        JR.call(l_graphicsPipe, :jm_createMatrix, [])
        JR.call(l_graphicsPipe, :jm_translate, [JR.int32(-(Bitwise.bsr(p_width, 1))), JR.int32(-(Bitwise.bsr(p_height, 1)))])
        JR.call(l_graphicsPipe, :jm_rotateToAngle, [p_angle])
        JR.call(l_graphicsPipe, :jm_translate, [(Bitwise.bsr(p_width, 1)), (Bitwise.bsr(p_height, 1))])
        throw({:jreturn, JR.call(l_graphicsPipe, :jm_getMatrix, [])})
    end)
  end
end


