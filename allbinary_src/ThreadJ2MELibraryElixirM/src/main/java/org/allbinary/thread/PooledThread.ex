# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

defmodule PooledThread do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: J.Thread
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :threadObjectUtil, nil)
    JR.put(this, :threadPool, nil)
    JR.put(this, :INTERRUPT_EXCEPTION, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :threadObjectUtil, ThreadObjectUtil.jm_getInstance())
        
        JR.rput(this, :INTERRUPT_EXCEPTION, "Exit InterruptedException")
    nil
  end


  def jnew(p_threadPool) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_threadPool)
    this
  end

  def jinit(this, p_threadPool) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        J.Thread.jinit(this, JR.call(p_threadPool, :jm_createName, []))
        PooledThread.jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        JR.rput(this, :threadPool, p_threadPool)
    end)
  end


  def jm_run(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :threadPool), :jm_threadStarted, [])
        JR.jwhile(fn -> true end, fn ->
            JR.lset(f, :task2, JR.get(JR.get(this, :threadObjectUtil), :NULL_PRIORITY_RUNNABLE))
            try do
                JR.lset(f, :task2, JR.call(JR.get(this, :threadPool), :jm_getTask, []))
                if (JR.lget(f, :task2) == JR.get(JR.get(this, :threadPool), :NULL_RUNNABLE)) do
                    throw({:jreturn, nil})
                end
                JR.put(JR.get(this, :threadPool), :runningTask, true)
                JR.call(JR.get(this, :threadPool), :jm_startTask, [JR.lget(f, :task2)])
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "InterruptedException", J.InterruptedException) ->
                            JR.lset(f, :ex, jexception)
                JR.lset(f, :logUtil, LogUtil.jm_getInstance())
                JR.call(JR.lget(f, :logUtil), :jm_putF, [JR.get(this, :INTERRUPT_EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :RUN)])
                throw(:jbreak)
                        true -> throw({:jexception, jexception})
                    end
            end
            if (JR.lget(f, :task2) == JR.get(JR.get(this, :threadObjectUtil), :NULL_PRIORITY_RUNNABLE)) do
                throw(:jbreak)
            end
            try do
                JR.call(JR.lget(f, :task2), :jm_run, [])
                JR.call(JR.get(this, :threadPool), :jm_completedTask, [JR.lget(f, :task2)])
                JR.put(JR.get(this, :threadPool), :runningTask, false)
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "Exception", J.Exception) ->
                            JR.lset(f, :e, jexception)
                JR.lset(f, :logUtil, LogUtil.jm_getInstance())
                JR.call(JR.lget(f, :logUtil), :jm_put, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [JR.lget(f, :task2)])]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :RUN), JR.lget(f, :e)])
                        true -> throw({:jexception, jexception})
                    end
            end
        end)
        JR.call(JR.get(this, :threadPool), :jm_threadStopped, [])
    end)
  end
end


