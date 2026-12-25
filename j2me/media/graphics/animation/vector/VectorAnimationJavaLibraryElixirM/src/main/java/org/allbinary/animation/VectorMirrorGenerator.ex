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

defmodule VectorMirrorGenerator do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(VectorMirrorGenerator.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :vectorAnimationUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :vectorAnimationUtil, VectorAnimationUtil.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    VectorMirrorGenerator.jstatic_instance()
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


  def jm_getInstance(this, p_points, p_width) when is_integer(p_width) do
    cond do
      JR.is_array(p_points) -> jm_getInstance___3_3_3II(this, p_points, p_width)
      true -> jm_getInstance__LBasicArrayList_2I(this, p_points, p_width)
    end
  end

  # Java overload getInstance(BasicArrayList pointBasicArrayList, INT width) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_getInstance___3_3_3II(this, p_points, p_width) when is_integer(p_width) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_pointFactory = PointFactory.jm_getInstance()
            JR.lset(f, :pointBasicArrayList, nil)
            JR.lset(f, :nextPoints, nil)
            JR.lset(f, :size2, 0)
            l_size = JR.alength(p_points)
            l_pointsBasicArrayList = BasicArrayListS.jnew(l_size)
            (jloop_n68757 = fn jloop_n68757, l_frame ->
              if (l_frame < l_size) do
                JR.lset(f, :nextPoints, JR.aget(p_points, l_frame))
                JR.lset(f, :size2, JR.alength(JR.lget(f, :nextPoints)))
                JR.lset(f, :pointBasicArrayList, BasicArrayListS.jnew(JR.lget(f, :size2)))
                (jloop_n68875 = fn jloop_n68875, l_index ->
                  if (l_index < JR.lget(f, :size2)) do
                    JR.call(JR.lget(f, :pointBasicArrayList), :jm_add, [JR.call(l_pointFactory, :jm_createXY, [JR.aget(JR.aget(JR.lget(f, :nextPoints), l_index), 0), JR.aget(JR.aget(JR.lget(f, :nextPoints), l_index), 1)])])
                    jloop_n68875.(jloop_n68875, JR.int32(l_index + 1))
                  end
                end
                jloop_n68875.(jloop_n68875, 0))
                JR.call(l_pointsBasicArrayList, :jm_add, [JR.lget(f, :pointBasicArrayList)])
                jloop_n68757.(jloop_n68757, JR.int32(l_frame + 1))
              end
            end
            jloop_n68757.(jloop_n68757, 0))
            (jloop_n69144 = fn jloop_n69144, l_index ->
              if (l_index < JR.alength(p_points)) do
                JR.call(l_pointsBasicArrayList, :jm_add, [JR.call(this, :jm_getInstance, [JR.aget(JR.get(l_pointsBasicArrayList, :objectArray), l_index), p_width])])
                jloop_n69144.(jloop_n69144, JR.int32(l_index + 1))
              end
            end
            jloop_n69144.(jloop_n69144, 0))
            l_newPoints = JR.call(JR.get(this, :vectorAnimationUtil), :jm_toAnimationArrayFromListOfPointList, [l_pointsBasicArrayList])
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

  def jm_getInstance__LBasicArrayList_2I(this, p_pointBasicArrayList, p_width) when is_integer(p_width) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_graphicsPipe = BasicGraphicsPipeline.jnew(p_pointBasicArrayList)
        JR.call(l_graphicsPipe, :jm_createMatrix, [])
        JR.call(l_graphicsPipe, :jm_mirror, [p_width])
        throw({:jreturn, JR.call(l_graphicsPipe, :jm_getMatrix, [])})
    end)
  end

end


