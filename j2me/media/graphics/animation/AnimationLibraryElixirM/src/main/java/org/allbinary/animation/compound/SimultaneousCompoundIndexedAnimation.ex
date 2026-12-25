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
# package org.allbinary.animation.compound

defmodule SimultaneousCompoundIndexedAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: IndexedAnimation
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :animationInterfaceArray, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_animationInterfaceArray, p_animationBehavior) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_animationInterfaceArray, p_animationBehavior)
    this
  end

  def jinit(this, p_animationInterfaceArray, p_animationBehavior) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        IndexedAnimation.jinit(this, p_animationBehavior)
        SimultaneousCompoundIndexedAnimation.jinitfields(this)
        JR.rput(this, :animationInterfaceArray, p_animationInterfaceArray)
    end)
  end


  def jm_setFrame(this, p_frameIndex) when is_integer(p_frameIndex) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :indexedAnimation, nil)
        JR.lset(f, :index, JR.alength(JR.get(this, :animationInterfaceArray)))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            JR.lset(f, :indexedAnimation, JR.aget(JR.get(this, :animationInterfaceArray), JR.lget(f, :index)))
            JR.call(JR.lget(f, :indexedAnimation), :jm_setFrame, [p_frameIndex])
        end)
    end)
  end

  def jm_setFrame(this, a1), do: JR.scall(IndexedAnimation, :jm_setFrame, [this, a1])


  def jm_getFrame(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_indexedAnimation = JR.aget(JR.get(this, :animationInterfaceArray), 0)
        throw({:jreturn, JR.call(l_indexedAnimation, :jm_getFrame, [])})
    end)
  end


  def jm_getSize(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_indexedAnimation = JR.aget(JR.get(this, :animationInterfaceArray), 0)
        throw({:jreturn, JR.call(l_indexedAnimation, :jm_getSize, [])})
    end)
  end


  def jm_previousFrame(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :indexedAnimation, nil)
        JR.lset(f, :index, JR.alength(JR.get(this, :animationInterfaceArray)))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            JR.lset(f, :indexedAnimation, JR.aget(JR.get(this, :animationInterfaceArray), JR.lget(f, :index)))
            JR.call(JR.lget(f, :indexedAnimation), :jm_previousFrame, [])
        end)
    end)
  end


  def jm_setSequence(this, p_sequence) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getSequence(this) do
    _ = this
    PrimitiveIntUtil.jm_getArrayInstance()
  end


  def jm_nextFrame(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :index, JR.alength(JR.get(this, :animationInterfaceArray)))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            JR.call(JR.aget(JR.get(this, :animationInterfaceArray), JR.lget(f, :index)), :jm_nextFrame, [])
        end)
    end)
  end


  def jm_paintXY(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_size = JR.alength(JR.get(this, :animationInterfaceArray))
        (jloop_n69149 = fn jloop_n69149, l_index ->
          if (l_index < l_size) do
            JR.call(JR.aget(JR.get(this, :animationInterfaceArray), l_index), :jm_paintXY, [p_graphics, p_x, p_y])
            jloop_n69149.(jloop_n69149, JR.int32(l_index + 1))
          end
        end
        jloop_n69149.(jloop_n69149, 0))
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(IndexedAnimation, :jm_paintXY, [this, a1, a2, a3])


  def jm_paintThreedXYZ(this, p_graphics, p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_size = JR.alength(JR.get(this, :animationInterfaceArray))
        (jloop_n69430 = fn jloop_n69430, l_index ->
          if (l_index < l_size) do
            JR.call(JR.aget(JR.get(this, :animationInterfaceArray), l_index), :jm_paintThreedXYZ, [p_graphics, p_x, p_y, p_z])
            jloop_n69430.(jloop_n69430, JR.int32(l_index + 1))
          end
        end
        jloop_n69430.(jloop_n69430, 0))
    end)
  end

  def jm_paintThreedXYZ(this, a1, a2, a3, a4), do: JR.scall(IndexedAnimation, :jm_paintThreedXYZ, [this, a1, a2, a3, a4])


  def jm_getAnimationInterfaceArray(this) do
    _ = this
    JR.get(this, :animationInterfaceArray)
  end


  def jm_setAnimationInterfaceArray(this, p_animationInterfaceArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :animationInterfaceArray, p_animationInterfaceArray)
    end)
  end
end


