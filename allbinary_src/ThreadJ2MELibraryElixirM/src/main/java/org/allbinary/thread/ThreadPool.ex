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

def jstatic_ROOT_NAME(), do: "-PooledThread-"
  def jstatic_set_ROOT_NAME(value), do: JR.static_put(__MODULE__, :ROOT_NAME, value)
def jstatic_NORMAL_PRIORITY(), do: JR.static_get(__MODULE__, :NORMAL_PRIORITY, fn -> 0 end)
  def jstatic_set_NORMAL_PRIORITY(value), do: JR.static_put(__MODULE__, :NORMAL_PRIORITY, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NORMAL_PRIORITY, fn -> jstatic_set_NORMAL_PRIORITY(J.Thread.jstatic_NORM_PRIORITY()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :lockObject, nil)
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :NULL_RUNNABLE, nil)
    JR.put(this, :threadPoolStrings, nil)
    JR.put(this, :threadObjectUtil, nil)
    JR.put(this, :poolName, nil)
    JR.put(this, :priority, 0)
    JR.put(this, :isAlive, false)
    JR.put(this, :taskQueue, nil)
    JR.put(this, :threadID, 0)
    JR.put(this, :numThreads, 0)
    JR.put(this, :runningTask, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :lockObject, JObject.jnew())
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :NULL_RUNNABLE, NullRunnable.jm_getInstance())
        JR.rput(this, :threadPoolStrings, ThreadPoolStrings.jm_getInstance())
        JR.rput(this, :threadObjectUtil, ThreadObjectUtil.jm_getInstance())
        
        
        JR.put(this, :isAlive, false)
        JR.rput(this, :taskQueue, JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getImmutableInstance, []))
        
        
        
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
        JR.rput(this, :poolName, p_poolName)
        JR.put(this, :priority, p_priority)
        JR.put(this, :numThreads, p_numThreads)
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if !JR.get(this, :isAlive) do
            JR.put(this, :isAlive, true)
            JR.rput(this, :taskQueue, BasicArrayListD.jnew())
            JR.lset(f, :pooledThread, nil)
            (jloop_n70963 = fn jloop_n70963, l_i ->
              if (l_i < JR.get(this, :numThreads)) do
                JR.lset(f, :pooledThread, PooledThread.jnew(this))
                JR.call(JR.lget(f, :pooledThread), :jm_setPriority, [JR.get(this, :priority)])
                JR.call(JR.lget(f, :pooledThread), :jm_start, [])
                jloop_n70963.(jloop_n70963, JR.int32(l_i + 1))
              end
            end
            jloop_n70963.(jloop_n70963, 0))
        end
    end)
  end


  def jm_runAPriorityTask(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_runTaskWithPriority(this, p_task) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.synchronized(JR.get(this, :lockObject), fn ->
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
                JR.call(JR.get(this, :lockObject), :jm_notify, [])
            end
        end)
    end)
  end


  def jm_runTask(this, p_task) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            if !JR.get(this, :isAlive) do
                JR.call(this, :jm_init, [])
            end
            if (p_task != nil) do
                JR.call(JR.get(this, :taskQueue), :jm_add, [p_task])
                JR.call(JR.get(this, :lockObject), :jm_notify, [])
            end
        end)
    end)
  end


  def jm_getTask(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            JR.jwhile(fn -> (JR.call(JR.get(this, :taskQueue), :jm_size, []) == 0) end, fn ->
                if !JR.get(this, :isAlive) do
                    throw({:jreturn, JR.get(this, :NULL_RUNNABLE)})
                end
                JR.call(JR.get(this, :lockObject), :jm_wait, [])
            end)
            l_runnable = JR.call(JR.get(this, :taskQueue), :jm_removeAt, [0])
            throw({:jreturn, l_runnable})
        end)
    end)
  end


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            if JR.get(this, :isAlive) do
                JR.call(JR.get(this, :taskQueue), :jm_clear, [])
            end
        end)
    end)
  end


  def jm_close(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            if JR.get(this, :isAlive) do
                JR.put(this, :isAlive, false)
                JR.call(JR.get(this, :taskQueue), :jm_clear, [])
                JR.call(JR.get(this, :lockObject), :jm_notifyAll, [])
            end
        end)
    end)
  end


  def jm_join(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            JR.put(this, :isAlive, false)
            JR.call(JR.get(this, :taskQueue), :jm_clear, [])
            JR.call(JR.get(this, :lockObject), :jm_notifyAll, [])
        end)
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


  def jm_createName(this) do
    _ = this
    JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :poolName)]), :jm_append, [ThreadPool.jstatic_ROOT_NAME()]), :jm_appendint, [JR.postinc(this, :threadID, 1, :int32)]), :jm_toString, [])
  end
end


