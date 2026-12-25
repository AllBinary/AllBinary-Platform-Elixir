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
# package org.allbinary.game.input.motion.action

defmodule GameKeyCompleteMotionGestureInputEventFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_add), do: GameKeyCompleteMotionGestureInputEvent
  def jparam_type(_), do: nil

def jstatic_SINGLETON(), do: JR.static_get(__MODULE__, :SINGLETON, fn -> nil end)
  def jstatic_set_SINGLETON(value), do: JR.static_put(__MODULE__, :SINGLETON, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SINGLETON, fn -> jstatic_set_SINGLETON(GameKeyCompleteMotionGestureInputEventFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :eventList, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :eventList, BasicArrayListD.jnew())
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
    GameKeyCompleteMotionGestureInputEventFactory.jstatic_SINGLETON()
  end


  def jm_add(this, p_gameKeyCompleteMotionGestureInputEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :eventList), :jm_add, [p_gameKeyCompleteMotionGestureInputEvent])
    end)
  end


  def jm_updateAll(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(CommonLabels.jm_getInstance(), :START_LABEL)]), :jm_appendint, [JR.call(JR.get(this, :eventList), :jm_size, [])]), :jm_toString, []), this, "updateAll"])
        (jloop_n68596 = fn jloop_n68596, l_index ->
          if (l_index >= 0) do
            l_gameKeyCompleteMotionGestureInputEvent = JR.aget(JR.get(JR.get(this, :eventList), :objectArray), l_index)
            JR.call(l_gameKeyCompleteMotionGestureInputEvent, :jm_update, [])
            jloop_n68596.(jloop_n68596, JR.int32(l_index - 1))
          end
        end
        jloop_n68596.(jloop_n68596, JR.int32(JR.call(JR.get(this, :eventList), :jm_size, []) - 1)))
    end)
  end
end


