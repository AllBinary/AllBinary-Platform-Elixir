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
# package org.allbinary.media.image.comparison

defmodule ImageComparisonWorker do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicEventHandler
  def jinterfaces(), do: [CapturedImageWorkerResultsListener]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onCaptureEvent), do: CapturedImageWorkerResultsEvent
  def jparam_type(:jm_onEvent), do: AllBinaryEventObject
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :bufferedImageVector, nil)
    JR.put(this, :imageComparatorConstraintsInterface, nil)
    JR.put(this, :imageComparator, nil)
    JR.put(this, :running, false)
    JR.put(this, :index2, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :bufferedImageVector, BasicArrayListD.jnew())
        
        
        
        
    nil
  end


  def jnew(p_imageComparatorConstraintsInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_imageComparatorConstraintsInterface)
    this
  end

  def jinit(this, p_imageComparatorConstraintsInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      BasicEventHandler.jinit(this)
      jinitfields(this)
        JR.rput(this, :imageComparatorConstraintsInterface, p_imageComparatorConstraintsInterface)
        JR.rput(this, :imageComparator, ImageComparator.jnew(p_imageComparatorConstraintsInterface))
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


  def jm_onCaptureEvent(this, p_capturedImageWorkerResultsEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :bufferedImageVector), :jm_add, [p_capturedImageWorkerResultsEvent])
        if (JR.call(JR.get(this, :bufferedImageVector), :jm_size, []) > 1) do
            JR.call(this, :jm_run, [])
        end
    end)
  end


  def jm_onEvent(this, p_allBinaryEventObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_onCaptureEvent, [p_allBinaryEventObject])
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
            JR.call(l_timeHelper, :jm_setStartTimeTNT, [])
            if JR.call(JR.get(this, :imageComparatorConstraintsInterface), :jm_isFrameAllowed, [JR.get(this, :index2)]) do
                l_capturedImageWorkerResultsEvent = JR.anew(2, nil)
                JR.aset(l_capturedImageWorkerResultsEvent, 0, JR.call(JR.get(this, :bufferedImageVector), :jm_get, [0]))
                JR.aset(l_capturedImageWorkerResultsEvent, 1, JR.call(JR.get(this, :bufferedImageVector), :jm_get, [1]))
                if (JR.call(JR.get(this, :imageComparatorConstraintsInterface), :jm_isImageValid, [JR.call(JR.aget(l_capturedImageWorkerResultsEvent, 0), :jm_getBufferedImage, [])]) && JR.call(JR.get(this, :imageComparatorConstraintsInterface), :jm_isImageValid, [JR.call(JR.aget(l_capturedImageWorkerResultsEvent, 1), :jm_getBufferedImage, [])])) do
                    l_imageComparisonResult = JR.call(JR.get(this, :imageComparator), :jm_compare, [JR.call(JR.aget(l_capturedImageWorkerResultsEvent, 0), :jm_getBufferedImage, []), JR.call(JR.aget(l_capturedImageWorkerResultsEvent, 1), :jm_getBufferedImage, []), JR.call(JR.aget(l_capturedImageWorkerResultsEvent, 0), :jm_getFrame, []), JR.call(JR.aget(l_capturedImageWorkerResultsEvent, 1), :jm_getFrame, []), 0])
                    l_frame = JR.call(JR.aget(l_capturedImageWorkerResultsEvent, 1), :jm_getFrame, [])
                    l_imageComparisonResultFrameCacheable = ImageComparisonResultFrameCacheable.jnew(l_imageComparisonResult, l_frame)
                    JR.call(ImageComparisonResultCacheSingleton.jm_getInstance(), :jm_add, [l_imageComparisonResultFrameCacheable])
                    JR.call(this, :jm_fireEvent, [ImageComparisonResultsEvent.jnew(this, l_imageComparisonResult)])
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Image Comparison Result: "]), :jm_append, [JR.call(l_imageComparisonResult, :jm_toString, [])]), :jm_append, [" for frame: "]), :jm_appendlong, [l_frame]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :RUN)])
                else
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["An Image Was Not Valid: Image Worker Event Processing terminated", this, JR.get(JR.get(this, :commonStrings), :RUN)])
                end
            end
            JR.call(JR.get(this, :bufferedImageVector), :jm_remove, [0])
            JR.postinc(this, :index2, 1, :int32)
            l_message = JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Frame: "]), :jm_appendint, [JR.get(this, :index2)]), :jm_append, [JR.get(CommonLabels.jm_getInstance(), :ELAPSED)]), :jm_appendlong, [JR.call(l_timeHelper, :jm_getElapsedTNT, [])]), :jm_toString, [])
            JR.call(JR.get(this, :logUtil), :jm_putF, [l_message, this, JR.get(JR.get(this, :commonStrings), :RUN)])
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


