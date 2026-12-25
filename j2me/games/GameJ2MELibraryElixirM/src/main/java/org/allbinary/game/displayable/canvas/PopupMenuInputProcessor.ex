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

defmodule PopupMenuInputProcessor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicMenuInputProcessor
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_init), do: GameRectangle
  def jparam_type(:jm_processMotionInput), do: MotionGestureEvent
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :rectangleCollisionUtil, nil)
    JR.put(this, :CLICK_DELAY, 0)
    JR.put(this, :clickTimeHelper, nil)
    JR.put(this, :rectangle, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :rectangleCollisionUtil, RectangleCollisionUtil.jm_getInstance())
        JR.put(this, :CLICK_DELAY, 120)
        JR.rput(this, :clickTimeHelper, TimeDelayHelper.jnew(JR.get(this, :CLICK_DELAY)))
        
    nil
  end


  def jnew(p_gameKeyEventList, p_playerInputId, p_gameCanvas, p_rectangle) when is_integer(p_playerInputId) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_gameKeyEventList, p_playerInputId, p_gameCanvas, p_rectangle)
    this
  end

  def jinit(this, p_gameKeyEventList, p_playerInputId, p_gameCanvas, p_rectangle) when is_integer(p_playerInputId) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicMenuInputProcessor.jinit(this, p_gameKeyEventList, p_playerInputId, p_gameCanvas)
        PopupMenuInputProcessor.jinitfields(this)
        JR.rput(this, :rectangle, p_rectangle)
    end)
  end


  def jm_init(this, p_rectangle) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :rectangle, p_rectangle)
    end)
  end


  def jm_processInput(this, p_key) when is_integer(p_key) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_key == MidpCanvas.jstatic_KEY_STAR()) do
            l_gameCanvas = JR.call(this, :jm_getCanvas, [])
            JR.call(l_gameCanvas, :jm_toggleMenu, [])
            throw({:jreturn, 1})
        end
        throw({:jreturn, 0})
    end)
  end

  def jm_processInput(this, a1), do: JR.scall(BasicMenuInputProcessor, :jm_processInput, [this, a1])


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
                if (JR.lget(f, :gameKeyEvent) != nil) do
                    JR.lset(f, :key, JR.call(JR.lget(f, :gameKeyEvent), :jm_getKey, []))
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
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(GameInputStrings.jm_getInstance(), :PROCESS_INPUT), JR.lget(f, :e)])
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
        if (p_motionGestureEvent == nil) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Exception: Bug", this, JR.get(JR.get(this, :gameInputStrings), :PROCESS_MOTION_INPUT)])
            throw({:jreturn, nil})
        end
        l_touchMotionGestureFactory = TouchMotionGestureFactory.jm_getInstance()
        l_motionGestureInput = JR.call(p_motionGestureEvent, :jm_getMotionGesture, [])
        if (l_motionGestureInput == JR.get(l_touchMotionGestureFactory, :RELEASED)) do
            l_point = JR.call(p_motionGestureEvent, :jm_getCurrentPoint, [])
            l_rectPoint = JR.call(JR.get(this, :rectangle), :jm_getPoint, [])
            if JR.call(JR.get(this, :rectangleCollisionUtil), :jm_isInside, [JR.call(l_rectPoint, :jm_getX, []), JR.call(l_rectPoint, :jm_getY, []), JR.int32(JR.call(JR.get(this, :rectangle), :jm_getMaxX, []) + 20), JR.call(JR.get(this, :rectangle), :jm_getMaxY, []), JR.call(l_point, :jm_getX, []), JR.call(l_point, :jm_getY, [])]) do
                if JR.call(JR.get(this, :clickTimeHelper), :jm_isTimeTNT, []) do
                    l_gameCanvas = JR.call(this, :jm_getCanvas, [])
                    JR.call(l_gameCanvas, :jm_toggleMenu, [])
                end
            end
        end
    end)
  end
end


