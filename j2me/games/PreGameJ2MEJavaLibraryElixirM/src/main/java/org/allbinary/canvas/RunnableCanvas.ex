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

defmodule RunnableCanvas do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: MyCanvas
  def jinterfaces(), do: [RunnableInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_initCommands), do: CommandListener
  def jparam_type(:jm_setThread), do: J.Thread
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :nullUtil, nil)
    JR.put(this, :stdUtil, nil)
    JR.put(this, :systemWrapper, nil)
    JR.put(this, :tsUtil, nil)
    JR.put(this, :thread, nil)
    JR.put(this, :currentThread, nil)
    JR.put(this, :running, false)
    JR.put(this, :loopTimeHelper, nil)
    JR.put(this, :runnableCanvasRefreshHelper, nil)
    JR.put(this, :commonLabels, nil)
    JR.put(this, :threadObjectUtil, nil)
    JR.put(this, :SET_RUNNING, nil)
    JR.put(this, :IS_RUNNING, nil)
    JR.put(this, :THREAD, nil)
    JR.put(this, :NOT_EQUAL, nil)
    JR.put(this, :PAUSE_SLEEP, nil)
    JR.put(this, :START_PAUSE, nil)
    JR.put(this, :END_PAUSE, nil)
    JR.put(this, :PROCESS_LOOP_SLEEP, nil)
    JR.put(this, :pauseWait, 0)
    JR.put(this, :notified, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :stdUtil, StdUtil.jm_getInstance())
        JR.rput(this, :systemWrapper, ABSystemWrapper.jm_getInstance())
        JR.rput(this, :tsUtil, TsUtil.jm_getInstance())
        JR.rput(this, :thread, NullThread.jstatic_NULL_THREAD())
        JR.rput(this, :currentThread, NullThread.jstatic_NULL_THREAD())
        
        JR.rput(this, :loopTimeHelper, TimeDelayHelper.jnew(JR.get(NullWaitGameRunnable.jm_getInstance(), :WAIT)))
        JR.rput(this, :runnableCanvasRefreshHelper, Processor.jm_getInstance())
        JR.rput(this, :commonLabels, CommonLabels.jm_getInstance())
        JR.rput(this, :threadObjectUtil, ThreadObjectUtil.jm_getInstance())
        JR.rput(this, :SET_RUNNING, "setRunning")
        JR.rput(this, :IS_RUNNING, "isRunning")
        JR.rput(this, :THREAD, "Thread: ")
        JR.rput(this, :NOT_EQUAL, " != ")
        JR.rput(this, :PAUSE_SLEEP, "pause sleep")
        JR.rput(this, :START_PAUSE, "start pause - game thread sleep at: ")
        JR.rput(this, :END_PAUSE, "end pause - game thread sleep at: ")
        JR.rput(this, :PROCESS_LOOP_SLEEP, "processLoopSleep")
        JR.put(this, :pauseWait, 0)
        JR.put(this, :notified, false)
    nil
  end


  def jnew(p_commandListener, p_childNameList, p_hasParam) when is_boolean(p_hasParam) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_commandListener, p_childNameList, p_hasParam)
    this
  end

  def jinit(this, p_commandListener, p_childNameList, p_hasParam) when is_boolean(p_hasParam) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        MyCanvas.jinit(this, JR.get(CommonStrings.jm_getInstance(), :UNKNOWN), p_childNameList)
        RunnableCanvas.jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["RunnableCanvas delay: "]), :jm_appendint, [JR.get(JR.get(this, :loopTimeHelper), :delay)]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        JR.rput(this, :runnableCanvasRefreshHelper, RunnableCanvasRefreshHelper.jnew(this))
        if (p_commandListener != nil) do
            JR.call(this, :jm_initCommands, [p_commandListener])
        else
            if p_hasParam do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["commandListener was null", this, "initCommands"])
        end
        end
    end)
  end


  def jm_initCommands(this, p_cmdListener) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED), this, "initCommands"])
    end)
  end


  def jm_isMainCanvas(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(this, :jm_getCustomCommandListener, []) != nil) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_setThread(this, p_thread) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :thread, p_thread)
    end)
  end


  def jm_setRunning(this, p_running) when is_boolean(p_running) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :running, p_running)
        if !JR.get(this, :running) do
            JR.rput(this, :thread, NullThread.jstatic_NULL_THREAD())
            JR.synchronized(JR.get(this, :lockObject), fn ->
                JR.call(JR.get(this, :threadObjectUtil), :jm_notifyObject, [JR.get(this, :lockObject)])
            end)
        end
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :IS_RUNNING)]), :jm_appendboolean, [JR.get(this, :running)]), :jm_toString, []), this, JR.get(this, :SET_RUNNING)])
    end)
  end

  def jm_setRunning(this, a1), do: JR.scall(MyCanvas, :jm_setRunning, [this, a1])


  def jm_isRunning(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            if (JR.get(this, :thread) == JR.get(this, :currentThread)) do
                throw({:jreturn, JR.get(this, :running)})
            else
                l_stringBuffer = StringMaker.jnew()
                JR.call(l_stringBuffer, :jm_append, [JR.get(this, :THREAD)])
                if (JR.get(this, :thread) != nil) do
                    JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :thread), :jm_toString, [])])
                end
                JR.call(l_stringBuffer, :jm_append, [JR.get(this, :NOT_EQUAL)])
                if (JR.get(this, :currentThread) != nil) do
                    JR.call(l_stringBuffer, :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [JR.get(this, :currentThread)])])
                end
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, JR.get(this, :IS_RUNNING)])
                throw({:jreturn, false})
            end
        end)
    end)
  end


  def jm_getLoopTimeHelperP(this) do
    _ = this
    JR.get(this, :loopTimeHelper)
  end


  def jm_setWait(this, p_wait) when is_integer(p_wait) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(JR.get(this, :loopTimeHelper), :delay, p_wait)
        JR.put(this, :pauseWait, JR.int64(p_wait * 3))
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["setWait - delay: "]), :jm_appendint, [JR.get(JR.get(this, :loopTimeHelper), :delay)]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
    end)
  end

  def jm_setWait(this, a1), do: JR.scall(MyCanvas, :jm_setWait, [this, a1])


  def jm_getWait(this) do
    _ = this
    JR.get(JR.get(this, :loopTimeHelper), :delay)
  end


  def jm_setCurrentThread(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :currentThread, J.Thread.jm_currentThread())
    end)
  end


  def jm_setCurrentThreadFake(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :currentThread, JR.get(this, :thread))
    end)
  end


  def jm_showNotify(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            __MODULE__.jm_stopWaiting(this)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "showNotify", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_stopWaiting(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :notified, true)
        JR.synchronized(JR.get(this, :lockObject), fn ->
            JR.call(JR.get(this, :threadObjectUtil), :jm_notifyObject, [JR.get(this, :lockObject)])
        end)
        JR.call(this, :jm_repaint, [])
    end)
  end


  def jm_waitOnNotify(this, p_wait) when is_integer(p_wait) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            if !JR.get(this, :notified) do
                if (p_wait > 0) do
                    JR.call(JR.get(this, :threadObjectUtil), :jm_waitObjectFor, [JR.get(this, :lockObject), p_wait])
                else
                    JR.call(JR.get(this, :threadObjectUtil), :jm_waitObject, [JR.get(this, :lockObject)])
                end
            end
        end)
    end)
  end

  def jm_waitOnNotify(this, a1), do: JR.scall(MyCanvas, :jm_waitOnNotify, [this, a1])


  def jm_processSleep(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        J.Thread.jm_sleep(JR.get(this, :pauseWait))
    end)
  end


  def jm_isPausable(this) do
    _ = this
    false
  end


  def jm_processGameSleep(this, p_sleep) when is_integer(p_sleep) do
    JR.method(fn ->
      _ = this
      _ = nil
        J.Thread.jm_sleep(p_sleep)
    end)
  end

  def jm_processGameSleep(this, a1), do: JR.scall(MyCanvas, :jm_processGameSleep, [this, a1])


  def jm_processLoopSleep(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :runnableCanvasRefreshHelper), :jm_process, [])
        if JR.call(this, :jm_isPaused, []) do
            l_stringMaker = StringMaker.jnew()
            if (JR.call(this, :jm_isRunning, []) && !JR.call(this, :jm_isSingleThread, [])) do
                JR.call(l_stringMaker, :jm_delete, [0, JR.call(l_stringMaker, :jm_length, [])])
                l_currentTimeMillis = JR.call(JR.get(this, :systemWrapper), :jm_currentTimeMillis, [])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(JR.call(l_stringMaker, :jm_append, [JR.get(this, :START_PAUSE)]), :jm_appendlong, [l_currentTimeMillis]), :jm_append, [JR.get(this, :PAUSE_SLEEP)]), :jm_appendlong, [JR.get(this, :pauseWait)]), :jm_toString, []), this, JR.get(this, :PROCESS_LOOP_SLEEP)])
                JR.jwhile(fn -> ((JR.call(this, :jm_isPaused, []) && JR.call(this, :jm_isRunning, [])) && !JR.call(this, :jm_isSingleThread, [])) end, fn ->
                    JR.call(this, :jm_processSleep, [])
                    if !JR.call(this, :jm_isPausable, []) do
                        JR.call(l_stringMaker, :jm_delete, [0, JR.call(l_stringMaker, :jm_length, [])])
                        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(l_stringMaker, :jm_append, [JR.get(this, :END_PAUSE)]), :jm_appendlong, [l_currentTimeMillis]), :jm_toString, []), this, JR.get(this, :PROCESS_LOOP_SLEEP)])
                        throw({:jreturn, nil})
                    end
                end)
            end
        end
        JR.lset(f, :elapsedTime, JR.call(JR.get(this, :loopTimeHelper), :jm_getElapsedTNT, []))
        l_wait = JR.get(JR.get(this, :loopTimeHelper), :delay)
        if (JR.lget(f, :elapsedTime) > l_wait) do
            JR.lset(f, :elapsedTime, l_wait)
        else
            JR.call(this, :jm_processGameSleep, [JR.int64(l_wait - JR.lget(f, :elapsedTime))])
        end
    end)
  end


  def jm_isSingleThread(this) do
    _ = this
    false
  end


  def jm_run(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setCurrentThread, [])
    end)
  end


  def jm_end2(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getType(this) do
    _ = this
    -1
  end
end


