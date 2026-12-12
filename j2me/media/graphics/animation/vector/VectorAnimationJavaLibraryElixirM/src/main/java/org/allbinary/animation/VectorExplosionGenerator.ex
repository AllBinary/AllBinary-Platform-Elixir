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

defmodule VectorExplosionGenerator do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> VectorExplosionGenerator.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :RANDOM, nil)
    JR.put(this, :ROTATION, nil)
    JR.put(this, :vectorAnimationUtil, nil)
    JR.put(this, :randomRotationFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :RANDOM, VectorExplosionType.jnew())
        JR.put(this, :ROTATION, VectorExplosionType.jnew())
        JR.put(this, :vectorAnimationUtil, VectorAnimationUtil.jm_getInstance())
        JR.put(this, :randomRotationFactory, RandomRotationFactory.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    VectorExplosionGenerator.jstatic_instance()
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


  def jm_createList(this, p_list, p_howMuch, p_type) when is_integer(p_howMuch) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :point, nil)
        l_size = JR.call(p_list, :jm_size, [])
        l_points = JR.anew_of(l_size, fn -> JR.anew(2, 0) end)
        (jloop_n66223 = fn jloop_n66223, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :point, JR.aget(JR.get(p_list, :objectArray), l_index))
            JR.aset(JR.aget(l_points, l_index), 0, JR.call(JR.lget(f, :point), :jm_getX, []))
            JR.aset(JR.aget(l_points, l_index), 1, JR.call(JR.lget(f, :point), :jm_getY, []))
            jloop_n66223.(jloop_n66223, JR.int32(l_index + 1))
          end
        end
        jloop_n66223.(jloop_n66223, 0))
        throw({:jreturn, JR.call(this, :jm_createListFromPoints, [p_list, l_points, p_howMuch, p_type])})
    end)
  end


  def jm_getInstance(this, p_points, p_howMuch, p_type) when is_integer(p_howMuch) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_pointsBasicArrayList = JR.call(this, :jm_getInstanceStartFrame, [p_points, p_howMuch, p_type, true])
        l_tempBasicArrayList = JR.aget(JR.get(l_pointsBasicArrayList, :objectArray), 0)
        l_newPoints = JR.call(JR.get(this, :vectorAnimationUtil), :jm_toAnimationArrayFromListOfPointListWithPointsPerFrame, [l_pointsBasicArrayList, JR.call(l_tempBasicArrayList, :jm_size, [])])
        throw({:jreturn, l_newPoints})
    end)
  end


  def jm_getInstanceStartFrame(this, p_points, p_howMuch, p_type, p_startFrame) when is_integer(p_howMuch) and is_boolean(p_startFrame) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_pointsBasicArrayList = BasicArrayListS.jnew(p_howMuch)
            JR.call(l_pointsBasicArrayList, :jm_add, [JR.call(this, :jm_createPointsBasicArrayList, [p_points])])
            JR.lset(f, :frameIndex, 0)
            JR.lset(f, :tempBasicArrayList, nil)
            JR.lset(f, :pointBasicArrayList, nil)
            JR.jwhile(fn -> (JR.lget(f, :frameIndex) < p_howMuch) end, fn ->
                JR.lset(f, :tempBasicArrayList, JR.aget(JR.get(l_pointsBasicArrayList, :objectArray), JR.lget(f, :frameIndex)))
                JR.lset(f, :pointBasicArrayList, JR.call(this, :jm_createListFromPoints, [JR.lget(f, :tempBasicArrayList), p_points, p_howMuch, p_type]))
                JR.call(l_pointsBasicArrayList, :jm_add, [JR.lget(f, :pointBasicArrayList)])
                JR.lpostinc(f, :frameIndex, 1)
            end)
            if !p_startFrame do
                JR.call(l_pointsBasicArrayList, :jm_removeAt, [0])
            end
            throw({:jreturn, l_pointsBasicArrayList})
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
        end
    end)
  end


  def jm_createListFromPoints(this, p_tempBasicArrayList, p_points, p_howMuch, p_type) when is_integer(p_howMuch) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :index, 0)
        l_pointBasicArrayList = BasicArrayListD.jnew()
        JR.lset(f, :sectionBasicArrayList, nil)
        JR.jwhile(fn -> (JR.lget(f, :index) < JR.alength(p_points)) end, fn ->
            JR.lset(f, :sectionBasicArrayList, BasicArrayListD.jnew())
            JR.jwhile(fn -> (JR.aget(JR.aget(p_points, JR.lget(f, :index)), 0) != 1000) end, fn ->
                JR.call(JR.lget(f, :sectionBasicArrayList), :jm_add, [JR.aget(JR.get(p_tempBasicArrayList, :objectArray), JR.lget(f, :index))])
                JR.lpostinc(f, :index, 1)
                if (JR.lget(f, :index) >= JR.alength(p_points)) do
                    throw(:jbreak)
                end
            end)
            JR.lset(f, :sectionBasicArrayList, RandomTranslation.jm_getInstance(JR.lget(f, :sectionBasicArrayList), p_howMuch))
            if (p_type == JR.get(this, :ROTATION)) do
                JR.lset(f, :sectionBasicArrayList, JR.call(JR.get(this, :randomRotationFactory), :jm_getInstanceList, [JR.lget(f, :sectionBasicArrayList), p_howMuch]))
            end
            l_size = JR.call(JR.lget(f, :sectionBasicArrayList), :jm_size, [])
            (jloop_n68185 = fn jloop_n68185, l_index2 ->
              if (l_index2 < l_size) do
                JR.call(l_pointBasicArrayList, :jm_add, [JR.aget(JR.get(JR.lget(f, :sectionBasicArrayList), :objectArray), l_index2)])
                jloop_n68185.(jloop_n68185, JR.int32(l_index2 + 1))
              end
            end
            jloop_n68185.(jloop_n68185, 0))
            if (JR.lget(f, :index) >= JR.alength(p_points)) do
                throw(:jbreak)
            else
                if (JR.aget(JR.aget(p_points, JR.lget(f, :index)), 0) == 1000) do
                JR.call(l_pointBasicArrayList, :jm_add, [JR.aget(JR.get(p_tempBasicArrayList, :objectArray), JR.lget(f, :index))])
                JR.lpostinc(f, :index, 1)
            end
            end
        end)
        throw({:jreturn, l_pointBasicArrayList})
    end)
  end


  def jm_createPointsBasicArrayList(this, p_points) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.alength(p_points) == 0) do
            throw({:jexception, JR.exception("Exception", "Not Points Provided")})
        end
        l_firstPointBasicArrayList = BasicArrayListS.jnew(JR.alength(p_points))
        l_pointFactory = PointFactory.jm_getInstance()
        (jloop_n68833 = fn jloop_n68833, l_index ->
          if (l_index < JR.alength(p_points)) do
            JR.call(l_firstPointBasicArrayList, :jm_add, [JR.call(l_pointFactory, :jm_createXY, [JR.aget(JR.aget(p_points, l_index), 0), JR.aget(JR.aget(p_points, l_index), 1)])])
            jloop_n68833.(jloop_n68833, JR.int32(l_index + 1))
          end
        end
        jloop_n68833.(jloop_n68833, 0))
        throw({:jreturn, l_firstPointBasicArrayList})
    end)
  end
end


