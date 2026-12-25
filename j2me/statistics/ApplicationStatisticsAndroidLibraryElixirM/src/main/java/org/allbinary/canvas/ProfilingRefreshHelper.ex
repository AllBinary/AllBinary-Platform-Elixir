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
# package org.allbinary.canvas

defmodule ProfilingRefreshHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AndroidGameStatistics
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_initView), do: View
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(ProfilingRefreshHelper.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :firstTime, false)
    JR.put(this, :bestFrameProcessingTime, 0)
    JR.put(this, :worstFrameProcessingTime, 0)
    JR.put(this, :frameProcessingTimeElapsed, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :firstTime, true)
        
        
        
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    ProfilingRefreshHelper.jstatic_instance()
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
      AndroidGameStatistics.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_initView(this, p_view) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(AndroidGameStatistics, :jm_initView, [this, p_view])
        JR.put(this, :frameProcessingTimeElapsed, JR.call(JR.call(this, :jm_getTimeDelayHelper, []), :jm_getStartTime, []))
        JR.put(this, :bestFrameProcessingTime, J.Integer.jstatic_MAX_VALUE())
        JR.put(this, :worstFrameProcessingTime, 0)
    end)
  end


  def jm_nextFrame(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :frameProcessingTimeElapsed, JR.int64(:os.system_time(:millisecond) - JR.get(this, :frameProcessingTimeElapsed)))
        if (JR.get(this, :firstTime) != true) do
            if (JR.get(this, :frameProcessingTimeElapsed) > JR.get(this, :worstFrameProcessingTime)) do
                JR.put(this, :worstFrameProcessingTime, JR.int32(JR.get(this, :frameProcessingTimeElapsed)))
            end
            if (JR.get(this, :frameProcessingTimeElapsed) < JR.get(this, :bestFrameProcessingTime)) do
                JR.put(this, :bestFrameProcessingTime, JR.int32(JR.get(this, :frameProcessingTimeElapsed)))
            end
        else
            JR.put(this, :firstTime, false)
        end
        JR.scall(AndroidGameStatistics, :jm_nextFrame, [this])
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.scall(AndroidGameStatistics, :jm_toString, [this])]), :jm_append, [" Worst: "]), :jm_appendint, [JR.get(this, :worstFrameProcessingTime)]), :jm_append, [" Best: "]), :jm_appendint, [JR.get(this, :bestFrameProcessingTime)]), :jm_toString, [])})
    end)
  end
end


