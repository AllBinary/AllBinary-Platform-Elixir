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
# package org.allbinary.input.automation.module.generic

defmodule GenericInputAutomationWorker do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AbstractInputAutomationWorker
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setGenericProfile), do: GenericProfile
  def jparam_type(:jm_setFrame), do: J.Long
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :PROCESS_DATA_WORKER_RESULTS, nil)
    JR.put(this, :lastFrame, nil)
    JR.put(this, :frame, nil)
    JR.put(this, :genericProfile, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :PROCESS_DATA_WORKER_RESULTS, "processDataWorkerResults")
        JR.rput(this, :lastFrame, -1)
        
        
    nil
  end


  def jnew(p_inputAutomationActionInterface, p_genericProfile, p_motionRectangleConstraintsInterface, p_imageComparatorConstraintsInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_inputAutomationActionInterface, p_genericProfile, p_motionRectangleConstraintsInterface, p_imageComparatorConstraintsInterface)
    this
  end

  def jinit(this, p_inputAutomationActionInterface, p_genericProfile, p_motionRectangleConstraintsInterface, p_imageComparatorConstraintsInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AbstractInputAutomationWorker.jinit(this, p_inputAutomationActionInterface)
        GenericInputAutomationWorker.jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        JR.call(this, :jm_setCaptureWorker, [GenericProfileCaptureWorkerFactory.jm_getInstance(p_genericProfile)])
        JR.call(this, :jm_setInputAutomationActionInterface, [p_inputAutomationActionInterface])
        JR.call(this, :jm_setImageComparisonWorker, [ImageComparisonWorker.jnew(p_imageComparatorConstraintsInterface)])
        JR.call(this, :jm_setMotionRectanglesWorker, [MotionRectanglesWorker.jnew(p_motionRectangleConstraintsInterface)])
        JR.call(this, :jm_setGenericProfile, [p_genericProfile])
        l_vector = JR.call(JR.call(this, :jm_getGenericProfile, []), :jm_getGenericProfileDataWorkerTypeVector, [])
        l_size = JR.call(l_vector, :jm_size, [])
        (jloop_n71058 = fn jloop_n71058, l_index ->
          if (l_index < l_size) do
            l_genericProfileDataWorkerType = JR.call(l_vector, :jm_get, [l_index])
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Adding Listener: " <> JR.str(l_genericProfileDataWorkerType), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
            if (l_genericProfileDataWorkerType == GenericProfileDataWorkerType.jstatic_COMPARISON()) do
                JR.call(JR.call(this, :jm_getCaptureWorker, []), :jm_addListenerInterface, [JR.call(this, :jm_getImageComparisonWorker, [])])
            else
                if (l_genericProfileDataWorkerType == GenericProfileDataWorkerType.jstatic_MOTION()) do
                JR.call(JR.call(this, :jm_getImageComparisonWorker, []), :jm_addListenerInterface, [JR.call(this, :jm_getMotionRectanglesWorker, [])])
            end
            end
            jloop_n71058.(jloop_n71058, JR.int32(l_index + 1))
          end
        end
        jloop_n71058.(jloop_n71058, 0))
    end)
  end


  def jm_processDataWorkerResults(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(this, :PROCESS_DATA_WORKER_RESULTS)])
        JR.call(this, :jm_waitForDataWorkers, [])
        l_cacheInterface = CapturedBufferedImagesCacheSingleton.jm_getInstance()
        l_keyArray = JR.call(JR.call(l_cacheInterface, :jm_keySet, []), :jm_toArray, [])
        if (JR.alength(l_keyArray) > 0) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Image Available", this, JR.get(this, :PROCESS_DATA_WORKER_RESULTS)])
            JR.call(this, :jm_setFrame, [JR.aget(l_keyArray, JR.int32(JR.alength(l_keyArray) - 1))])
            if (JR.implicit(this, __MODULE__, :jm_getFrame, []) > JR.get(this, :lastFrame)) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Processing new frame: " <> JR.str(JR.implicit(this, __MODULE__, :jm_getFrame, [])), this, JR.get(this, :PROCESS_DATA_WORKER_RESULTS)])
                l_hashMap = JR.call(JR.call(JR.call(this, :jm_getGenericProfile, []), :jm_getGenericProfileActions, []), :jm_getHashMap, [])
                l_set = JR.call(l_hashMap, :jm_keySet, [])
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Processing " <> JR.str(JR.call(l_set, :jm_size, [])) <> "Actions", this, JR.get(this, :PROCESS_DATA_WORKER_RESULTS)])
                l_actionNameArray = JR.call(l_set, :jm_toArray, [])
                l_size = JR.alength(l_actionNameArray)
                (jloop_n72325 = fn jloop_n72325, l_index ->
                  if (l_index < l_size) do
                    l_actionNameString = JR.aget(l_actionNameArray, l_index)
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Processing Action: " <> JR.str(l_actionNameString), this, JR.get(this, :PROCESS_DATA_WORKER_RESULTS)])
                    l_genericProfileAction = JR.call(l_hashMap, :jm_get, [l_actionNameString])
                    l_genericProfileActionScript = JR.call(l_genericProfileAction, :jm_getGenericProfileActionScript, [])
                    l_vector = JR.call(l_genericProfileActionScript, :jm_getProfileActionConditionInterfaceVector, [])
                    CaptureWorkerUtil.jm_processProfileActionConditions(l_vector, JR.implicit(this, __MODULE__, :jm_getFrame, []))
                    jloop_n72325.(jloop_n72325, JR.int32(l_index + 1))
                  end
                end
                jloop_n72325.(jloop_n72325, 0))
                JR.rput(this, :lastFrame, JR.call(this, :jm_getFrame, []))
            end
        else
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Image Not Available", this, JR.get(this, :PROCESS_DATA_WORKER_RESULTS)])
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


  def jm_getGenericProfile(this) do
    _ = this
    JR.get(this, :genericProfile)
  end


  def jm_setGenericProfile(this, p_genericProfile) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :genericProfile, p_genericProfile)
    end)
  end


  def jm_getFrame(this) do
    _ = this
    JR.get(this, :frame)
  end


  def jm_setFrame(this, p_frame) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :frame, p_frame)
    end)
  end
end


