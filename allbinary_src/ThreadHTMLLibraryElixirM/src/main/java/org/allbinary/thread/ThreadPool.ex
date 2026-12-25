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
# package org.allbinary.thread

defmodule ThreadPool do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_runTaskWithPriority), do: PriorityRunnable
  def jparam_type(:jm_runTask), do: J.Runnable
  def jparam_type(:jm_startTask), do: J.Runnable
  def jparam_type(:jm_completedTask), do: J.Runnable
  def jparam_type(_), do: nil

def jstatic_NORMAL_PRIORITY(), do: 5
  def jstatic_set_NORMAL_PRIORITY(value), do: JR.static_put(__MODULE__, :NORMAL_PRIORITY, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :NULL_RUNNABLE, nil)
    JR.put(this, :threadPoolStrings, nil)
    JR.put(this, :threadObjectUtil, nil)
    JR.put(this, :isAlive, false)
    JR.put(this, :taskQueue, nil)
    JR.put(this, :numThreads, 0)
    JR.put(this, :runningTask, false)
    JR.put(this, :currentPriorityRunnable, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :NULL_RUNNABLE, NullRunnable.jm_getInstance())
        JR.rput(this, :threadPoolStrings, ThreadPoolStrings.jm_getInstance())
        JR.rput(this, :threadObjectUtil, ThreadObjectUtil.jm_getInstance())
        
        JR.rput(this, :taskQueue, BasicArrayListD.jnew())
        
        
        JR.rput(this, :currentPriorityRunnable, JR.get(JR.get(this, :threadObjectUtil), :NULL_PRIORITY_RUNNABLE))
    nil
  end


  def jnew(p_poolName, p_numThreads, p_priority) when (is_binary(p_poolName) or is_nil(p_poolName)) and is_integer(p_numThreads) and is_integer(p_priority) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_poolName, p_numThreads, p_priority)
    this
  end

  def jinit(this, p_poolName, p_numThreads, p_priority) when (is_binary(p_poolName) or is_nil(p_poolName)) and is_integer(p_numThreads) and is_integer(p_priority) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_runAPriorityTask(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :currentPriorityRunnable), :jm_isDone, []) do
            JR.call(JR.get(this, :currentPriorityRunnable), :jm_run, [])
        else
            l_runnable = JR.call(this, :jm_getTask, [])
            if (l_runnable == JR.get(this, :NULL_RUNNABLE)) do
                throw({:jreturn, nil})
            end
            JR.rput(this, :currentPriorityRunnable, l_runnable)
            if !((JR.get(this, :currentPriorityRunnable) == JR.get(JR.get(this, :threadObjectUtil), :NULL_PRIORITY_RUNNABLE))) do
                JR.call(JR.get(this, :currentPriorityRunnable), :jm_reset, [])
                JR.call(JR.get(this, :currentPriorityRunnable), :jm_run, [])
            end
        end
    end)
  end


  def jm_runATask(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_runnable = JR.call(this, :jm_getTask, [])
        if (l_runnable != nil) do
            JR.call(l_runnable, :jm_run, [])
        end
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.get(this, :isAlive) do
            JR.put(this, :isAlive, true)
            JR.rput(this, :taskQueue, BasicArrayListD.jnew())
        end
    end)
  end


  def jm_runTaskWithPriority(this, p_task) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if !JR.get(this, :isAlive) do
            JR.call(this, :jm_init, [])
        end
        if (p_task != nil) do
            l_size = JR.call(JR.get(this, :taskQueue), :jm_size, [])
            JR.lset(f, :runnable, nil)
            JR.lset(f, :lowerPriorityRunnable, JR.get(JR.get(this, :threadObjectUtil), :NULL_PRIORITY_RUNNABLE))
            JR.lset(f, :index, 0)
            JR.jfor(fn -> (JR.lget(f, :index) < l_size) end, fn -> JR.lpostinc(f, :index, 1, :int32) end, fn ->
                JR.lset(f, :runnable, JR.call(JR.get(this, :taskQueue), :jm_get, [JR.lget(f, :index)]))
                if (JR.call(JR.lget(f, :runnable), :jm_getPriority, []) > JR.call(p_task, :jm_getPriority, [])) do
                    JR.lset(f, :lowerPriorityRunnable, JR.lget(f, :runnable))
                    throw(:jbreak)
                end
            end)
            if (JR.lget(f, :lowerPriorityRunnable) == JR.get(JR.get(this, :threadObjectUtil), :NULL_PRIORITY_RUNNABLE)) do
                JR.call(JR.get(this, :taskQueue), :jm_add, [p_task])
            else
                JR.lset(f, :index, JR.call(JR.get(this, :taskQueue), :jm_indexOf, [JR.lget(f, :lowerPriorityRunnable)]))
                JR.call(JR.get(this, :taskQueue), :jm_addAt, [JR.lget(f, :index), p_task])
            end
        end
    end)
  end


  def jm_runTask(this, p_task) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.get(this, :isAlive) do
            JR.call(this, :jm_init, [])
        end
        if (p_task != nil) do
            JR.call(JR.get(this, :taskQueue), :jm_add, [p_task])
        end
    end)
  end


  def jm_getTask(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :taskQueue), :jm_isEmpty, []) do
            throw({:jreturn, JR.get(this, :NULL_RUNNABLE)})
        end
        throw({:jreturn, JR.call(JR.get(this, :taskQueue), :jm_removeAt, [0])})
    end)
  end


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :taskQueue), :jm_clear, [])
    end)
  end


  def jm_close(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.get(this, :isAlive) do
            JR.put(this, :isAlive, false)
            JR.call(JR.get(this, :taskQueue), :jm_clear, [])
            JR.rput(this, :currentPriorityRunnable, JR.get(JR.get(this, :threadObjectUtil), :NULL_PRIORITY_RUNNABLE))
        end
    end)
  end


  def jm_join(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :isAlive, false)
        JR.call(JR.get(this, :taskQueue), :jm_clear, [])
        JR.rput(this, :currentPriorityRunnable, JR.get(JR.get(this, :threadObjectUtil), :NULL_PRIORITY_RUNNABLE))
    end)
  end


  def jm_isBusy(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.get(this, :isAlive) do
            throw({:jreturn, false})
        end
        if (JR.call(JR.get(this, :taskQueue), :jm_size, []) > 0) do
            throw({:jreturn, true})
        end
        if JR.get(this, :runningTask) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_threadStarted(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_threadStopped(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :numThreads) == 1) do
            JR.put(this, :isAlive, false)
            JR.call(JR.get(this, :taskQueue), :jm_clear, [])
            JR.rput(this, :currentPriorityRunnable, JR.get(JR.get(this, :threadObjectUtil), :NULL_PRIORITY_RUNNABLE))
        end
    end)
  end


  def jm_startTask(this, p_task) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_completedTask(this, p_task) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


