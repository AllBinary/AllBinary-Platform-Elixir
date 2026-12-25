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

defmodule TestInputForMotionRectanglesResultsWorker do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [MotionRectanglesResultsListener]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onMotionRectanglesImageComparisonResultsEvent), do: MotionRectanglesResultsEvent
  def jparam_type(:jm_onEvent), do: AllBinaryEventObject
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :index, 0)
    JR.put(this, :running, false)
    JR.put(this, :motionRectanglesVector, nil)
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


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :motionRectanglesVector, BasicArrayListD.jnew())
    end)
  end


  def jm_getMotionRectanglesVector(this) do
    _ = this
    JR.get(this, :motionRectanglesVector)
  end


  def jm_onMotionRectanglesImageComparisonResultsEvent(this, p_motionRectanglesImageComparisonResultsEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(this, :jm_getMotionRectanglesVector, []), :jm_add, [JR.call(p_motionRectanglesImageComparisonResultsEvent, :jm_getMotionRectangles, [])])
        JR.call(this, :jm_run, [])
    end)
  end


  def jm_onEvent(this, p_allBinaryEventObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_onMotionRectanglesImageComparisonResultsEvent, [p_allBinaryEventObject])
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
            l_motionRectangles = JR.call(JR.call(this, :jm_getMotionRectanglesVector, []), :jm_get, [0])
            l_motionRectangleVector = JR.call(l_motionRectangles, :jm_getVector, [])
            if (JR.call(l_motionRectangleVector, :jm_size, []) > 0) do
                l_rectangle = JR.call(l_motionRectangleVector, :jm_get, [0])
                l_robotHashtable = JR.call(InputRobotFactory.jm_getInstance(), :jm_get, [])
                l_inputTypeNameArray = JR.call(JR.call(l_robotHashtable, :jm_keySet, []), :jm_toArray, [])
                l_size = JR.alength(l_inputTypeNameArray)
                (jloop_n76738 = fn jloop_n76738, l_index ->
                  if (l_index < l_size) do
                    l_inputTypeNameString = JR.aget(l_inputTypeNameArray, l_index)
                    l_inputRobotInterface = JR.call(l_robotHashtable, :jm_get, [l_inputTypeNameString])
                    JR.call(l_inputRobotInterface, :jm_mouseMoveToTarget, [l_rectangle])
                    if (JR.call(JR.call(l_inputRobotInterface, :jm_getName, []), :jm_compareTo, [TempInputRobotNames.jstatic_DX_NAME()]) == 0) do
                        JR.call(l_inputRobotInterface, :jm_mousePress, [InputEvent.jstatic_BUTTON1_MASK()])
                        J.Thread.jm_sleep(300)
                        JR.call(l_inputRobotInterface, :jm_mouseRelease, [InputEvent.jstatic_BUTTON1_MASK()])
                        JR.call(l_inputRobotInterface, :jm_mousePress, [InputEvent.jstatic_BUTTON2_MASK()])
                        J.Thread.jm_sleep(300)
                        JR.call(l_inputRobotInterface, :jm_mouseRelease, [InputEvent.jstatic_BUTTON2_MASK()])
                        JR.call(l_inputRobotInterface, :jm_mousePress, [InputEvent.jstatic_BUTTON3_MASK()])
                        J.Thread.jm_sleep(300)
                        JR.call(l_inputRobotInterface, :jm_mouseRelease, [InputEvent.jstatic_BUTTON3_MASK()])
                        JR.call(l_inputRobotInterface, :jm_keyPress, [49])
                        J.Thread.jm_sleep(300)
                        JR.call(l_inputRobotInterface, :jm_keyRelease, [49])
                        JR.call(l_inputRobotInterface, :jm_keyPress, [50])
                        J.Thread.jm_sleep(300)
                        JR.call(l_inputRobotInterface, :jm_keyRelease, [50])
                        JR.call(l_inputRobotInterface, :jm_keyPress, [51])
                        J.Thread.jm_sleep(300)
                        JR.call(l_inputRobotInterface, :jm_keyRelease, [51])
                        JR.call(l_inputRobotInterface, :jm_keyPress, [52])
                        J.Thread.jm_sleep(300)
                        JR.call(l_inputRobotInterface, :jm_keyRelease, [52])
                        JR.call(l_inputRobotInterface, :jm_keyPress, [112])
                        J.Thread.jm_sleep(300)
                        JR.call(l_inputRobotInterface, :jm_keyRelease, [112])
                    end
                    jloop_n76738.(jloop_n76738, JR.int32(l_index + 1))
                  end
                end
                jloop_n76738.(jloop_n76738, 0))
            end
            JR.postinc(this, :index, 1, :int64)
            JR.call(JR.call(this, :jm_getMotionRectanglesVector, []), :jm_remove, [l_motionRectangles])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(CommonLabels.jm_getInstance(), :ELAPSED)) <> JR.str(JR.call(l_timeHelper, :jm_getElapsedTNT, [])), this, JR.get(JR.get(this, :commonStrings), :RUN)])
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


