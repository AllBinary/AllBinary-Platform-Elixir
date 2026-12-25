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
# package org.allbinary.input.motion.gesture

defmodule MotionGestureToMotionGestureActionAssociation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setMotionGestures), do: BasicArrayList
  def jparam_type(:jm_setMotionGestureAction), do: CompleteMotionGestureInputEvent
  def jparam_type(:jm_isMotionGestureArrayEquals), do: BasicArrayList
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :list, nil)
    JR.put(this, :motionGestureAction, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_list, p_commandAction) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_list, p_commandAction)
    this
  end

  def jinit(this, p_list, p_commandAction) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :list, p_list)
        JR.rput(this, :motionGestureAction, p_commandAction)
    end)
  end


  def jm_getMotionGesture(this) do
    _ = this
    JR.get(this, :list)
  end


  def jm_setMotionGestures(this, p_list) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :list, p_list)
    end)
  end


  def jm_getCommandAction(this) do
    _ = this
    JR.get(this, :motionGestureAction)
  end


  def jm_setMotionGestureAction(this, p_commandAction) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :motionGestureAction, p_commandAction)
    end)
  end


  def jm_isMotionGestureArrayEquals(this, p_aList) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_size = JR.call(p_aList, :jm_size, [])
        if (JR.call(JR.get(this, :list), :jm_size, []) != l_size) do
            throw({:jreturn, false})
        end
        (jloop_n67112 = fn jloop_n67112, l_i ->
          if (l_i >= 0) do
            if (JR.aget(JR.get(p_aList, :objectArray), l_i) != JR.aget(JR.get(JR.get(this, :list), :objectArray), l_i)) do
                throw({:jreturn, false})
            end
            jloop_n67112.(jloop_n67112, JR.int32(l_i - 1))
          end
        end
        jloop_n67112.(jloop_n67112, JR.int32(l_size - 1)))
        throw({:jreturn, true})
    end)
  end
end


