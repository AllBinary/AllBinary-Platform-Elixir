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
# package org.allbinary.game.displayable.canvas

#In general allow scrolling of the menu and selection the center item
defmodule CommandFormInputProcessor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicMenuInputProcessor
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processMotionInput), do: MotionGestureEvent
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :MOTION_GESTURE_SOURCE_ID, 0)
    JR.put(this, :CLICK_DELAY, 0)
    JR.put(this, :clickTimeHelper, nil)
    JR.put(this, :DOUBLE_CLICK_DELAY, 0)
    JR.put(this, :doubleClickTimeHelper, nil)
    JR.put(this, :isSingleKeyProcessing, false)
    JR.put(this, :form, nil)
    JR.put(this, :hasPressed, false)
    JR.put(this, :PROCESS_COMMAND, nil)
    JR.put(this, :NAME_LABEL, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :MOTION_GESTURE_SOURCE_ID, JR.get(GameKeyEventFactory.jm_getInstance(), :MOTION_GESTURE_SOURCE_ID))
        JR.put(this, :CLICK_DELAY, 150)
        JR.rput(this, :clickTimeHelper, TimeDelayHelper.jnew(JR.get(this, :CLICK_DELAY)))
        JR.put(this, :DOUBLE_CLICK_DELAY, 1200)
        JR.rput(this, :doubleClickTimeHelper, TimeDelayHelper.jnew(JR.get(this, :DOUBLE_CLICK_DELAY)))
        JR.put(this, :isSingleKeyProcessing, JR.call(InputFeatureFactory.jm_getInstance(), :jm_isSingleKeyProcessing, []))
        
        JR.put(this, :hasPressed, false)
        JR.rput(this, :PROCESS_COMMAND, "processCommand")
        JR.rput(this, :NAME_LABEL, " ScrollSelectionForm: ")
    nil
  end


  def jnew(p_gameKeyEventList, p_playerInputId, p_gameCanvas, p_form) when is_integer(p_playerInputId) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_gameKeyEventList, p_playerInputId, p_gameCanvas, p_form)
    this
  end

  def jinit(this, p_gameKeyEventList, p_playerInputId, p_gameCanvas, p_form) when is_integer(p_playerInputId) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicMenuInputProcessor.jinit(this, p_gameKeyEventList, p_playerInputId, p_gameCanvas)
        CommandFormInputProcessor.jinitfields(this)
        JR.rput(this, :form, p_form)
    end)
  end


  def jm_processInput(this, p_key) when is_integer(p_key) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((((p_key == MidpCanvas.jstatic_LEFT()) || (p_key == MidpCanvas.jstatic_RIGHT())) || (p_key == MidpCanvas.jstatic_UP())) || (p_key == MidpCanvas.jstatic_DOWN())) do
            JR.call(PrimaryPlayerQueueFactory.jm_getInstance(), :jm_add, [SelectSound.jm_getInstance()])
            JR.call(JR.get(this, :form), :jm_processInputKey, [p_key])
            throw({:jreturn, 1})
        else
            if (p_key == MidpCanvas.jstatic_FIRE()) do
            JR.call(PrimaryPlayerQueueFactory.jm_getInstance(), :jm_add, [SelectSound.jm_getInstance()])
            throw({:jreturn, __MODULE__.jm_processCommand(this)})
        end
        end
        throw({:jreturn, 0})
    end)
  end

  def jm_processInput(this, a1), do: JR.scall(BasicMenuInputProcessor, :jm_processInput, [this, a1])


  def jm_processCommand(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_commandCurrentSelectionForm = JR.get(this, :form)
        l_command = JR.call(l_commandCurrentSelectionForm, :jm_getSelectedCommand, [])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_command, :jm_toString, []), this, JR.get(this, :PROCESS_COMMAND)])
        l_features = Features.jm_getInstance()
        l_openGLFeatureFactory = OpenGLFeatureFactory.jm_getInstance()
        if ((SWTUtil.jstatic_isSWT() && JR.call(l_features, :jm_isFeature, [JR.get(l_openGLFeatureFactory, :OPENGL)])) && (l_command != JR.get(GameCommandsFactory.jm_getInstance(), :EXIT_COMMAND))) do
            JR.call(CommandRunnable.jnew(this, l_command), :jm_run, [])
        else
            JR.call(PrimaryThreadPool.jm_getInstance(), :jm_runTask, [CommandRunnable.jnew(this, l_command)])
        end
        if (l_command == JR.get(GameCommandsFactory.jm_getInstance(), :QUIT_COMMAND)) do
            throw({:jreturn, -1})
        else
            throw({:jreturn, 1})
        end
    end)
  end


  def jm_processInputList(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_motionInputsIndex = JR.call(this, :jm_processMotionInputs, [])
            l_list = JR.call(this, :jm_getGameKeyEventList, [])
            l_size = JR.call(l_list, :jm_size, [])
            JR.lset(f, :key, 0)
            JR.lset(f, :gameKeyEvent, nil)
            JR.lset(f, :index, 0)
            JR.jfor(fn -> (JR.lget(f, :index) < l_size) end, fn -> JR.lpostinc(f, :index, 1, :int32) end, fn ->
                JR.lset(f, :gameKeyEvent, JR.aget(JR.get(l_list, :objectArray), JR.lget(f, :index)))
                JR.lset(f, :key, JR.call(JR.lget(f, :gameKeyEvent), :jm_getKey, []))
                if (JR.call(JR.lget(f, :gameKeyEvent), :jm_getSourceId, []) != JR.get(this, :MOTION_GESTURE_SOURCE_ID)) do
                    if (JR.call(this, :jm_processInput, [JR.lget(f, :key)]) == 1) do
                        throw(:jbreak)
                    end
                end
            end)
            JR.call(this, :jm_clear, [])
            if ((l_size > 0) || (l_motionInputsIndex >= 0)) do
                throw({:jreturn, 1})
            else
                throw({:jreturn, -1})
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :gameInputStrings), :PROCESS_INPUT), JR.lget(f, :e)])
            throw({:jreturn, -1})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_processMotionInputs(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_lastIndex = JR.int32(JR.call(JR.get(this, :motionGestureEventList), :jm_size, []) - 1)
        if (l_lastIndex >= 0) do
            l_motionGestureEvent = JR.aget(JR.get(JR.get(this, :motionGestureEventList), :objectArray), l_lastIndex)
            JR.call(this, :jm_processMotionInput, [l_motionGestureEvent])
        end
        JR.call(JR.get(this, :motionGestureEventList), :jm_clear, [])
        throw({:jreturn, l_lastIndex})
    end)
  end


  def jm_processMotionInput(this, p_motionGestureEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_touchMotionGestureFactory = TouchMotionGestureFactory.jm_getInstance()
        l_motionGestureInput = JR.call(p_motionGestureEvent, :jm_getMotionGesture, [])
        if (l_motionGestureInput == JR.get(l_touchMotionGestureFactory, :RELEASED)) do
            l_point = JR.call(p_motionGestureEvent, :jm_getCurrentPoint, [])
            if JR.call(JR.get(this, :form), :jm_isInForm, [l_point]) do
                l_index = JR.call(JR.get(this, :form), :jm_getSelectedIndexForPoint, [l_point])
                if (l_index != -1) do
                    JR.call(PrimaryPlayerQueueFactory.jm_getInstance(), :jm_add, [SelectSound.jm_getInstance()])
                    if (l_index == JR.call(JR.get(this, :form), :jm_getSelectedIndex, [])) do
                        if JR.call(JR.get(this, :clickTimeHelper), :jm_isTimeTNT, []) do
                            __MODULE__.jm_processCommand(this)
                        end
                    else
                        JR.call(JR.get(this, :form), :jm_setSelectedIndex, [l_index])
                    end
                else
                    nil
                end
            end
            if JR.get(this, :hasPressed) do
                if !JR.call(JR.get(this, :doubleClickTimeHelper), :jm_isTimeTNT, []) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Double Press", this, JR.get(JR.get(this, :gameInputStrings), :PROCESS_MOTION_INPUT)])
                    __MODULE__.jm_processCommand(this)
                end
                JR.put(JR.get(this, :doubleClickTimeHelper), :delay, JR.get(this, :DOUBLE_CLICK_DELAY))
                JR.call(JR.get(this, :doubleClickTimeHelper), :jm_setStartTimeTNT, [])
            end
            JR.put(this, :hasPressed, false)
        else
            if (l_motionGestureInput == JR.get(l_touchMotionGestureFactory, :PRESSED)) do
            JR.put(JR.get(this, :doubleClickTimeHelper), :delay, 0)
            JR.put(this, :hasPressed, true)
        end
        end
    end)
  end


  def jm_toString(this) do
    _ = this
    JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.scall(BasicMenuInputProcessor, :jm_toString, [this])]), :jm_append, [JR.get(this, :NAME_LABEL)]), :jm_append, [JR.call(JR.get(this, :form), :jm_toString, [])]), :jm_toString, [])
  end
end


