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
# package org.allbinary.input.motion.gesture.observer

defmodule MotionEventFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [AllBinaryEventObjectFactoryInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_index(), do: JR.static_get(__MODULE__, :index, fn -> 0 end)
  def jstatic_set_index(value), do: JR.static_put(__MODULE__, :index, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :source, nil)
    JR.put(this, :id, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_source, p_id) when is_integer(p_id) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_source, p_id)
    this
  end

  def jinit(this, p_source, p_id) when is_integer(p_id) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :source, p_source)
        JR.put(this, :id, p_id)
        MotionEventFactory.jstatic_set_index(JR.call(JR.get(TouchMotionGestureFactory.jm_getInstance(), :LAST_MOTION), :jm_getId, []))
    end)
  end


  def jm_getInstance(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_inputFactory = InputFactory.jm_getInstance()
        l_input = JR.call(l_inputFactory, :jm_getInstanceById, [JR.postinc(MotionEventFactory, :index, 1, :int32)])
        if (l_input == JR.get(l_inputFactory, :NO_INPUT)) do
            throw({:jreturn, MotionGestureEvent.jnew(JR.get(this, :source), JR.get(this, :id), JR.get(TouchMotionGestureFactory.jm_getInstance(), :NO_MOTION))})
        else
            throw({:jreturn, MotionGestureEvent.jnew(JR.get(this, :source), JR.get(this, :id), l_input)})
        end
    end)
  end
end


