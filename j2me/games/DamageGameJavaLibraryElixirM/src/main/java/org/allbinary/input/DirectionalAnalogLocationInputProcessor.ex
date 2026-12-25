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
# package org.allbinary.input

defmodule DirectionalAnalogLocationInputProcessor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AnalogLocationInputProcessor
  def jinterfaces(), do: [GameKeyEventSourceInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :inputProcessorArray, nil)
    JR.put(this, :gameKeyFactory, nil)
    JR.put(this, :leftGameKeyEvent, nil)
    JR.put(this, :rightGameKeyEvent, nil)
    JR.put(this, :upGameKeyEvent, nil)
    JR.put(this, :downGameKeyEvent, nil)
    JR.put(this, :leftTriggerGameKeyEvent, nil)
    JR.put(this, :rightTriggerGameKeyEvent, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        JR.rput(this, :gameKeyFactory, GameKeyFactory.jm_getInstance())
        JR.rput(this, :leftGameKeyEvent, GameKeyEvent.jstatic_NONE())
        JR.rput(this, :rightGameKeyEvent, GameKeyEvent.jstatic_NONE())
        JR.rput(this, :upGameKeyEvent, GameKeyEvent.jstatic_NONE())
        JR.rput(this, :downGameKeyEvent, GameKeyEvent.jstatic_NONE())
        JR.rput(this, :leftTriggerGameKeyEvent, GameKeyEvent.jstatic_NONE())
        JR.rput(this, :rightTriggerGameKeyEvent, GameKeyEvent.jstatic_NONE())
    nil
  end


  def jnew(p_inputProcessorArray) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_inputProcessorArray)
    this
  end

  def jinit(this, p_inputProcessorArray) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      AnalogLocationInputProcessor.jinit(this)
      jinitfields(this)
        JR.rput(this, :inputProcessorArray, p_inputProcessorArray)
        try do
            JR.rput(this, :leftGameKeyEvent, JR.call(GameKeyEventFactory.jm_getInstance(), :jm_getInstanceForInput, [this, JR.get(JR.get(this, :gameKeyFactory), :LEFT)]))
            JR.rput(this, :rightGameKeyEvent, JR.call(GameKeyEventFactory.jm_getInstance(), :jm_getInstanceForInput, [this, JR.get(JR.get(this, :gameKeyFactory), :RIGHT)]))
            JR.rput(this, :upGameKeyEvent, JR.call(GameKeyEventFactory.jm_getInstance(), :jm_getInstanceForInput, [this, JR.get(JR.get(this, :gameKeyFactory), :UP)]))
            JR.rput(this, :downGameKeyEvent, JR.call(GameKeyEventFactory.jm_getInstance(), :jm_getInstanceForInput, [this, JR.get(JR.get(this, :gameKeyFactory), :DOWN)]))
            JR.rput(this, :leftTriggerGameKeyEvent, JR.call(GameKeyEventFactory.jm_getInstance(), :jm_getInstanceForInput, [this, JR.get(JR.get(this, :gameKeyFactory), :KEY_NUM0)]))
            JR.rput(this, :rightTriggerGameKeyEvent, JR.call(GameKeyEventFactory.jm_getInstance(), :jm_getInstanceForInput, [this, JR.get(JR.get(this, :gameKeyFactory), :KEY_NUM5)]))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :CONSTRUCTOR), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_process(this, p_allbinaryLayerManager, p_analogLocationInput) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.lset(f, :customGPoint, nil)
            JR.lset(f, :customGPoint, JR.call(p_analogLocationInput, :jm_getCustomGPoint, []))
            l_x = JR.call(JR.lget(f, :customGPoint), :jm_getX, [])
            l_y = JR.call(JR.lget(f, :customGPoint), :jm_getY, [])
            l_leftTrigger = JR.call(p_analogLocationInput, :jm_getLeftTrigger, [])
            l_rightTrigger = JR.call(p_analogLocationInput, :jm_getRightTrigger, [])
            if (l_x < 0) do
                JR.call(JR.aget(JR.get(this, :inputProcessorArray), JR.call(JR.get(this, :leftGameKeyEvent), :jm_getKey, [])), :jm_processAnalog, [p_allbinaryLayerManager, JR.get(this, :leftGameKeyEvent), l_x])
            else
                if (l_x > 0) do
                JR.call(JR.aget(JR.get(this, :inputProcessorArray), JR.call(JR.get(this, :rightGameKeyEvent), :jm_getKey, [])), :jm_processAnalog, [p_allbinaryLayerManager, JR.get(this, :rightGameKeyEvent), l_x])
            end
            end
            if (l_y < 0) do
                JR.call(JR.aget(JR.get(this, :inputProcessorArray), JR.call(JR.get(this, :downGameKeyEvent), :jm_getKey, [])), :jm_processAnalog, [p_allbinaryLayerManager, JR.get(this, :downGameKeyEvent), l_y])
            else
                if (l_y > 0) do
                JR.call(JR.aget(JR.get(this, :inputProcessorArray), JR.call(JR.get(this, :upGameKeyEvent), :jm_getKey, [])), :jm_processAnalog, [p_allbinaryLayerManager, JR.get(this, :upGameKeyEvent), l_y])
            end
            end
            if (l_leftTrigger > 0) do
                JR.call(JR.aget(JR.get(this, :inputProcessorArray), JR.call(JR.get(this, :leftTriggerGameKeyEvent), :jm_getKey, [])), :jm_processAnalog, [p_allbinaryLayerManager, JR.get(this, :leftTriggerGameKeyEvent), l_leftTrigger])
            end
            if (l_rightTrigger > 0) do
                JR.call(JR.aget(JR.get(this, :inputProcessorArray), JR.call(JR.get(this, :rightTriggerGameKeyEvent), :jm_getKey, [])), :jm_processAnalog, [p_allbinaryLayerManager, JR.get(this, :rightTriggerGameKeyEvent), l_rightTrigger])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_put, ["Unable to process analog input", this, JR.get(l_commonStrings, :PROCESS), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getSourceId(this) do
    _ = this
    0
  end
end


