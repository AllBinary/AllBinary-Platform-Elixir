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
# package org.allbinary.media.image.search

defmodule ImageComparisonSearchWorker do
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
    JR.put(this, :index, 0)
    JR.put(this, :running, false)
    JR.put(this, :imageSearchConstraintsInterface, nil)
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


  def jnew(p_imageSearchConstraintsInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_imageSearchConstraintsInterface)
    this
  end

  def jinit(this, p_imageSearchConstraintsInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      BasicEventHandler.jinit(this)
      jinitfields(this)
        JR.rput(this, :imageComparisonInfoVector, BasicArrayListD.jnew())
        JR.rput(this, :imageSearchConstraintsInterface, p_imageSearchConstraintsInterface)
    end)
  end


  def jm_onImageComparisonResultsEvent(this, p_imageComparisonResultsEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :imageComparisonInfoVector), :jm_add, [JR.call(p_imageComparisonResultsEvent, :jm_getImageComparisonResult, [])])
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
            l_imageComparisonInfo = JR.call(JR.get(this, :imageComparisonInfoVector), :jm_get, [0])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_imageComparisonInfo, :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :RUN)])
            l_latestBufferedImage = JR.aget(JR.call(l_imageComparisonInfo, :jm_getBufferedImages, []), 1)
            JR.call(JR.get(this, :imageComparisonInfoVector), :jm_remove, [l_imageComparisonInfo])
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


