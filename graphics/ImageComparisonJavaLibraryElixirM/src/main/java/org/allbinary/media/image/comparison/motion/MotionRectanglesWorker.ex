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
# package org.allbinary.media.image.comparison.motion

defmodule MotionRectanglesWorker do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicEventHandler
  def jinterfaces(), do: [ImageComparisonResultsListener]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onImageComparisonResultsEvent), do: ImageComparisonResultsEvent
  def jparam_type(:jm_onEvent), do: AllBinaryEventObject
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :imageComparisonInfoVector, nil)
    JR.put(this, :motionRectangleConstraintsInterface, nil)
    JR.put(this, :index, 0)
    JR.put(this, :running, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :imageComparisonInfoVector, BasicArrayListD.jnew())
        
        
        
    nil
  end


  def jnew(p_motionRectangleConstraintsInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_motionRectangleConstraintsInterface)
    this
  end

  def jinit(this, p_motionRectangleConstraintsInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      BasicEventHandler.jinit(this)
      jinitfields(this)
        JR.rput(this, :motionRectangleConstraintsInterface, p_motionRectangleConstraintsInterface)
    end)
  end


  def jm_onImageComparisonResultsEvent(this, p_imageComparisonResultsEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :imageComparisonInfoVector), :jm_add, [p_imageComparisonResultsEvent])
        JR.call(this, :jm_run, [])
    end)
  end


  def jm_onEvent(this, p_allBinaryEventObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_onImageComparisonResultsEvent, [p_allBinaryEventObject])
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

  def jm_setRunning(this, a1), do: JR.scall(BasicEventHandler, :jm_setRunning, [this, a1])


  def jm_run(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :RUN)])
            JR.call(this, :jm_setRunning, [true])
            l_timeHelper = TimeDelayHelper.jnew(1000)
            JR.call(l_timeHelper, :jm_setStartTimeTNT, [])
            l_imageComparisonResultsEvent = JR.call(JR.get(this, :imageComparisonInfoVector), :jm_get, [0])
            l_imageComparisonInfo = JR.call(l_imageComparisonResultsEvent, :jm_getImageComparisonResult, [])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_imageComparisonInfo, :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :RUN)])
            l_allMotionRectangles = AllMotionRectangles.jnew(l_imageComparisonInfo)
            JR.call(AllMotionRectanglesResultsCacheSingleton.jm_getInstance(), :jm_add, [MotionRectanglesResultsFrameCacheable.jnew(l_allMotionRectangles, JR.call(l_imageComparisonInfo, :jm_getFrameTwo, []))])
            l_consolidatedMotionRectangles = ConsolidateMotionRectangles.jnew(l_allMotionRectangles)
            JR.call(ConsolidatedMotionRectanglesResultsCacheSingleton.jm_getInstance(), :jm_add, [MotionRectanglesResultsFrameCacheable.jnew(l_consolidatedMotionRectangles, JR.call(l_imageComparisonInfo, :jm_getFrameTwo, []))])
            l_constrainedMotionRectangles = ConstrainedMotionRectangles.jnew(JR.get(this, :motionRectangleConstraintsInterface), l_consolidatedMotionRectangles)
            JR.call(l_constrainedMotionRectangles, :jm_applyMotionRectangleConstraints, [l_consolidatedMotionRectangles])
            JR.call(ConstrainedMotionRectanglesResultsCacheSingleton.jm_getInstance(), :jm_add, [MotionRectanglesResultsFrameCacheable.jnew(l_constrainedMotionRectangles, JR.call(l_imageComparisonInfo, :jm_getFrameTwo, []))])
            JR.call(this, :jm_fireEvent, [MotionRectanglesResultsEvent.jnew(this, JR.call(l_imageComparisonInfo, :jm_getFrameTwo, []), l_constrainedMotionRectangles)])
            JR.call(JR.get(this, :imageComparisonInfoVector), :jm_remove, [l_imageComparisonResultsEvent])
            JR.postinc(this, :index, 1, :int64)
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(CommonLabels.jm_getInstance(), :ELAPSED)) <> JR.str(JR.call(l_timeHelper, :jm_getElapsedTNT, [])), this, JR.get(JR.get(this, :commonStrings), :RUN)])
            JR.call(this, :jm_setRunning, [false])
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
end


