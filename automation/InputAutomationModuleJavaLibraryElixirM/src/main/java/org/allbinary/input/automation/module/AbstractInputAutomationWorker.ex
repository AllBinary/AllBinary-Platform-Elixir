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
# package org.allbinary.input.automation.module

defmodule AbstractInputAutomationWorker do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [RunnableInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setThread), do: J.Thread
  def jparam_type(:jm_setInputAutomationActionInterface), do: InputAutomationActionInterface
  def jparam_type(:jm_setCaptureWorker), do: CaptureWorkerInterface
  def jparam_type(:jm_setImageComparisonWorker), do: ImageComparisonWorker
  def jparam_type(:jm_setMotionRectanglesWorker), do: MotionRectanglesWorker
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :index, 0)
    JR.put(this, :running, false)
    JR.put(this, :inputAutomationActionInterface, nil)
    JR.put(this, :captureWorkerInterface, nil)
    JR.put(this, :imageComparisonWorker, nil)
    JR.put(this, :motionRectanglesWorker, nil)
    JR.put(this, :captureThread, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_inputAutomationActionInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_inputAutomationActionInterface)
    this
  end

  def jinit(this, p_inputAutomationActionInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_setThread(this, p_thread) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_isRunning(this) do
    _ = this
    JR.get(this, :running)
  end


  def jm_setRunning(this, p_running) when is_boolean(p_running) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :running, p_running)
    end)
  end


  def jm_isAnyDataWorkerRunning(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((JR.get(this, :captureThread) != nil) && ((((JR.call(JR.get(this, :captureThread), :jm_isAlive, []) || JR.call(JR.call(this, :jm_getCaptureWorker, []), :jm_isRunning, [])) || JR.call(JR.call(this, :jm_getMotionRectanglesWorker, []), :jm_isRunning, [])) || JR.call(JR.call(this, :jm_getImageComparisonWorker, []), :jm_isRunning, [])))) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_startDataWorkers(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.implicit(this, __MODULE__, :jm_isAnyDataWorkerRunning, []) do
            JR.rput(this, :captureThread, J.Thread.jnew(JR.call(this, :jm_getCaptureWorker, [])))
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Starting CaptureWorkers - Need more images - Thread State: " <> JR.str(JR.call(JR.call(JR.get(this, :captureThread), :jm_getState, []), :jm_toString, [])), this, "startCaptureWorkers"])
            JR.call(JR.get(this, :captureThread), :jm_start, [])
        end
    end)
  end


  def jm_waitForDataWorkers(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.jwhile(fn -> JR.implicit(this, __MODULE__, :jm_isAnyDataWorkerRunning, []) end, fn ->
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Waiting", this, JR.get(JR.get(this, :commonStrings), :RUN)])
            J.Thread.jm_sleep(250)
        end)
    end)
  end


  def jm_stopDataWorkers(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(this, :jm_getCaptureWorker, []), :jm_setRunning, [false])
    end)
  end


  def jm_process(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_run(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :RUN)])
            JR.call(this, :jm_setRunning, [true])
            l_timeHelper = TimeDelayHelper.jnew(1000)
            JR.jwhile(fn -> JR.call(this, :jm_isRunning, []) end, fn ->
                JR.call(l_timeHelper, :jm_setStartTimeTNT, [])
                JR.call(this, :jm_process, [])
                JR.postinc(this, :index, 1, :int64)
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(CommonLabels.jm_getInstance(), :ELAPSED)) <> JR.str(JR.call(l_timeHelper, :jm_getElapsedTNT, [])) <> " Index: " <> JR.str(JR.get(this, :index)), this, JR.get(JR.get(this, :commonStrings), :RUN)])
            end)
            JR.call(this, :jm_stopDataWorkers, [])
            JR.call(this, :jm_waitForDataWorkers, [])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :END), this, JR.get(JR.get(this, :commonStrings), :RUN)])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :RUN), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getInputAutomationActionInterface(this) do
    _ = this
    JR.get(this, :inputAutomationActionInterface)
  end


  def jm_setInputAutomationActionInterface(this, p_inputAutomationActionInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :inputAutomationActionInterface, p_inputAutomationActionInterface)
    end)
  end


  def jm_getCaptureWorker(this) do
    _ = this
    JR.get(this, :captureWorkerInterface)
  end


  def jm_setCaptureWorker(this, p_captureWorkerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :captureWorkerInterface, p_captureWorkerInterface)
    end)
  end


  def jm_getImageComparisonWorker(this) do
    _ = this
    JR.get(this, :imageComparisonWorker)
  end


  def jm_setImageComparisonWorker(this, p_imageComparisonWorker) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :imageComparisonWorker, p_imageComparisonWorker)
    end)
  end


  def jm_getMotionRectanglesWorker(this) do
    _ = this
    JR.get(this, :motionRectanglesWorker)
  end


  def jm_setMotionRectanglesWorker(this, p_motionRectanglesWorker) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :motionRectanglesWorker, p_motionRectanglesWorker)
    end)
  end
end


