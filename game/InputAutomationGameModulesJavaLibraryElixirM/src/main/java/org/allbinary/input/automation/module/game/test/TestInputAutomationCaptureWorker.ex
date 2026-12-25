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
# package org.allbinary.input.automation.module.game.test

defmodule TestInputAutomationCaptureWorker do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AbstractInputAutomationWorker
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setGenericProfileActions), do: GenericProfileActions
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :genericProfileActions, nil)
    JR.put(this, :MESSAGE, nil)
    JR.put(this, :PROCESS_DATA_WORKER_RESULTS, nil)
    JR.put(this, :IMAGE_AVAILABLE_SO_PROCESSING, nil)
    JR.put(this, :IMAGE_NOT_AVAILABLE, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        JR.rput(this, :MESSAGE, "GenericInputAutomationCaptureWorker")
        JR.rput(this, :PROCESS_DATA_WORKER_RESULTS, "processDataWorkerResults")
        JR.rput(this, :IMAGE_AVAILABLE_SO_PROCESSING, "Image Available so processing")
        JR.rput(this, :IMAGE_NOT_AVAILABLE, "Image Not Available")
    nil
  end


  def jnew(p_inputAutomationActionInterface, p_genericProfileActions, p_imageComparatorConstraintsInterface, p_motionRectangleConstraintsInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_inputAutomationActionInterface, p_genericProfileActions, p_imageComparatorConstraintsInterface, p_motionRectangleConstraintsInterface)
    this
  end

  def jinit(this, p_inputAutomationActionInterface, p_genericProfileActions, p_imageComparatorConstraintsInterface, p_motionRectangleConstraintsInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AbstractInputAutomationWorker.jinit(this, p_inputAutomationActionInterface)
        TestInputAutomationCaptureWorker.jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(this, :MESSAGE), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        JR.call(this, :jm_setGenericProfileActions, [p_genericProfileActions])
    end)
  end


  def jm_processDataWorkerResults(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_cacheInterface = CapturedBufferedImagesCacheSingleton.jm_getInstance()
        if (JR.call(JR.call(l_cacheInterface, :jm_keySet, []), :jm_size, []) > 0) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(this, :IMAGE_AVAILABLE_SO_PROCESSING), this, JR.get(this, :PROCESS_DATA_WORKER_RESULTS)])
            l_anyType = JR.aget(JR.call(JR.call(l_cacheInterface, :jm_keySet, []), :jm_toArray, []), 0)
            l_hashMap = JR.call(JR.call(this, :jm_getGenericProfileActions, []), :jm_getHashMap, [])
            l_set = JR.call(l_hashMap, :jm_keySet, [])
            l_actionNameArray = JR.call(l_set, :jm_toArray, [])
            l_size = JR.alength(l_actionNameArray)
            (jloop_n72144 = fn jloop_n72144, l_index ->
              if (l_index < l_size) do
                l_actionNameString = JR.aget(l_actionNameArray, l_index)
                l_genericProfileAction = JR.call(l_hashMap, :jm_get, [l_actionNameString])
                l_genericProfileActionScript = JR.call(l_genericProfileAction, :jm_getGenericProfileActionScript, [])
                l_vector = JR.call(l_genericProfileActionScript, :jm_getProfileActionConditionInterfaceVector, [])
                jloop_n72144.(jloop_n72144, JR.int32(l_index + 1))
              end
            end
            jloop_n72144.(jloop_n72144, 0))
            JR.call(l_cacheInterface, :jm_get, [l_anyType])
        else
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(this, :IMAGE_NOT_AVAILABLE), this, JR.get(this, :PROCESS_DATA_WORKER_RESULTS)])
        end
    end)
  end


  def jm_process(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
        JR.call(this, :jm_startDataWorkers, [])
        JR.call(this, :jm_processDataWorkerResults, [])
    end)
  end


  def jm_getGenericProfileActions(this) do
    _ = this
    JR.get(this, :genericProfileActions)
  end


  def jm_setGenericProfileActions(this, p_genericProfileActions) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :genericProfileActions, p_genericProfileActions)
    end)
  end
end


