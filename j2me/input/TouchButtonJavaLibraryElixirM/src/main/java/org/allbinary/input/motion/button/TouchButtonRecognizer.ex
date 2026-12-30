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
# package org.allbinary.input.motion.button

defmodule TouchButtonRecognizer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :lockObject, nil)
    JR.put(this, :logUtil, nil)
    JR.put(this, :rectangleCollisionUtil, nil)
    JR.put(this, :upGameKeyEventHandler, nil)
    JR.put(this, :downGameKeyEventHandler, nil)
    JR.put(this, :lastPressedTouchButtonInput, nil)
    JR.put(this, :currentlyPressedTouchButtonSingleton, nil)
    JR.put(this, :releaseHelper, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :lockObject, SynchObject.jnew())
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :rectangleCollisionUtil, RectangleCollisionUtil.jm_getInstance())
        JR.rput(this, :upGameKeyEventHandler, UpGameKeyEventHandler.jm_getInstance())
        JR.rput(this, :downGameKeyEventHandler, DownGameKeyEventHandler.jm_getInstance())
        JR.rput(this, :lastPressedTouchButtonInput, JR.get(BasicTouchInputFactory.jm_getInstance(), :NONE))
        JR.rput(this, :currentlyPressedTouchButtonSingleton, CurrentlyPressedTouchButtonSingleton.jm_getInstance())
        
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
        if JR.call(TouchScreenFactory.jm_getInstance(), :jm_isMultiTouch, []) do
            JR.rput(this, :releaseHelper, MultitouchReleaseHelper.jnew(this))
        else
            JR.rput(this, :releaseHelper, ReleaseHelper.jnew(this))
        end
    end)
  end


  def jm_processRelease(this, p_touchButtonInput, p_deviceId) when is_integer(p_deviceId) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :releaseHelper), :jm_release, [p_touchButtonInput, p_deviceId])
        l_gameKeyEvent = JR.call(p_touchButtonInput, :jm_getGameKeyEvent, [])
        JR.call(JR.get(this, :upGameKeyEventHandler), :jm_fireEvent, [l_gameKeyEvent])
        JR.call(JR.call(JR.get(this, :upGameKeyEventHandler), :jm_getInstanceForDevice, [p_deviceId]), :jm_fireEvent, [l_gameKeyEvent])
        JR.call(JR.get(this, :currentlyPressedTouchButtonSingleton), :jm_remove, [p_touchButtonInput])
    end)
  end


  def jm_releaseTouchButtonInput(this, p_x, p_y, p_deviceId) when is_integer(p_x) and is_integer(p_y) and is_integer(p_deviceId) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.synchronized(JR.get(this, :lockObject), fn ->
            JR.lset(f, :touchButtonInput, JR.get(this, :lastPressedTouchButtonInput))
            if JR.call(JR.get(this, :currentlyPressedTouchButtonSingleton), :jm_contains, [JR.lget(f, :touchButtonInput)]) do
                JR.rput(this, :lastPressedTouchButtonInput, JR.get(BasicTouchInputFactory.jm_getInstance(), :NONE))
                __MODULE__.jm_processRelease(this, JR.lget(f, :touchButtonInput), p_deviceId)
                throw({:jreturn, true})
            else
                l_list = JR.call(TouchButtonFactory.jm_getInstance(), :jm_getList, [])
                JR.lset(f, :rectangle, nil)
                JR.lset(f, :point, nil)
                JR.lset(f, :touchButton, nil)
                (jloop_n71415 = fn jloop_n71415, l_index ->
                  if (l_index >= 0) do
                    JR.lset(f, :touchButton, JR.aget(JR.get(l_list, :objectArray), l_index))
                    JR.lset(f, :rectangle, JR.call(JR.lget(f, :touchButton), :jm_getRectangle, []))
                    JR.lset(f, :point, JR.call(JR.lget(f, :rectangle), :jm_getPoint, []))
                    if JR.call(JR.get(this, :rectangleCollisionUtil), :jm_isInside, [JR.call(JR.lget(f, :point), :jm_getX, []), JR.call(JR.lget(f, :point), :jm_getY, []), JR.call(JR.lget(f, :rectangle), :jm_getMaxX, []), JR.call(JR.lget(f, :rectangle), :jm_getMaxY, []), p_x, p_y]) do
                        JR.lset(f, :touchButtonInput, JR.call(JR.lget(f, :touchButton), :jm_getTouchButtonInput, []))
                        __MODULE__.jm_processRelease(this, JR.lget(f, :touchButtonInput), p_deviceId)
                        throw({:jreturn, true})
                    end
                    jloop_n71415.(jloop_n71415, JR.int32(l_index - 1))
                  end
                end
                jloop_n71415.(jloop_n71415, JR.int32(JR.call(l_list, :jm_size, []) - 1)))
            end
            throw({:jreturn, false})
        end)
    end)
  end


  def jm_pressTouchButtonInput(this, p_x, p_y, p_deviceId) when is_integer(p_x) and is_integer(p_y) and is_integer(p_deviceId) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.synchronized(JR.get(this, :lockObject), fn ->
            l_list = JR.call(TouchButtonFactory.jm_getInstance(), :jm_getList, [])
            JR.lset(f, :rectangle, nil)
            JR.lset(f, :point, nil)
            JR.lset(f, :touchButton, nil)
            JR.lset(f, :touchButtonInput, nil)
            JR.lset(f, :gameKeyEvent, nil)
            (jloop_n72232 = fn jloop_n72232, l_index ->
              if (l_index >= 0) do
                JR.lset(f, :touchButton, JR.aget(JR.get(l_list, :objectArray), l_index))
                JR.lset(f, :rectangle, JR.call(JR.lget(f, :touchButton), :jm_getRectangle, []))
                JR.lset(f, :point, JR.call(JR.lget(f, :rectangle), :jm_getPoint, []))
                if JR.call(JR.get(this, :rectangleCollisionUtil), :jm_isInside, [JR.call(JR.lget(f, :point), :jm_getX, []), JR.call(JR.lget(f, :point), :jm_getY, []), JR.call(JR.lget(f, :rectangle), :jm_getMaxX, []), JR.call(JR.lget(f, :rectangle), :jm_getMaxY, []), p_x, p_y]) do
                    JR.lset(f, :touchButtonInput, JR.call(JR.lget(f, :touchButton), :jm_getTouchButtonInput, []))
                    if !JR.call(JR.get(this, :currentlyPressedTouchButtonSingleton), :jm_contains, [JR.lget(f, :touchButtonInput)]) do
                        JR.call(JR.get(this, :releaseHelper), :jm_release, [JR.lget(f, :touchButtonInput), p_deviceId])
                        JR.rput(this, :lastPressedTouchButtonInput, JR.lget(f, :touchButtonInput))
                        JR.call(JR.get(this, :currentlyPressedTouchButtonSingleton), :jm_add, [JR.lget(f, :touchButtonInput)])
                        JR.lset(f, :gameKeyEvent, JR.call(JR.lget(f, :touchButtonInput), :jm_getGameKeyEvent, []))
                        JR.call(JR.get(this, :downGameKeyEventHandler), :jm_fireEvent, [JR.lget(f, :gameKeyEvent)])
                        JR.call(JR.call(JR.get(this, :downGameKeyEventHandler), :jm_getInstanceForDevice, [p_deviceId]), :jm_fireEvent, [JR.lget(f, :gameKeyEvent)])
                    end
                    throw({:jreturn, true})
                end
                jloop_n72232.(jloop_n72232, JR.int32(l_index - 1))
              end
            end
            jloop_n72232.(jloop_n72232, JR.int32(JR.call(l_list, :jm_size, []) - 1)))
            throw({:jreturn, false})
        end)
    end)
  end
end


