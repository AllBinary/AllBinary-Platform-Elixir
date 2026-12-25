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

defmodule GameCanvasInputProcessor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: InputProcessor
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :allBinaryGameCanvas, nil)
    JR.put(this, :downGameKeyEventHandler, nil)
    JR.put(this, :upGameKeyEventHandler, nil)
    JR.put(this, :downKeyEventHandler, nil)
    JR.put(this, :smallIntegerSingletonFactory, nil)
    JR.put(this, :inputToGameKeyMapping, nil)
    JR.put(this, :NONE, nil)
    JR.put(this, :gameKeyEventFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        JR.rput(this, :downGameKeyEventHandler, DownGameKeyEventHandler.jm_getInstance())
        JR.rput(this, :upGameKeyEventHandler, UpGameKeyEventHandler.jm_getInstance())
        JR.rput(this, :downKeyEventHandler, DownKeyEventHandler.jm_getInstance())
        JR.rput(this, :smallIntegerSingletonFactory, SmallIntegerSingletonFactory.jm_getInstance())
        JR.rput(this, :inputToGameKeyMapping, JR.call(JR.call(PlatformInputMappingFactory.jm_getInstance(), :jm_getPersistentInputMappingInstance, []), :jm_getInputMapping, []))
        JR.rput(this, :NONE, JR.get(GameKeyFactory.jm_getInstance(), :NONE))
        JR.rput(this, :gameKeyEventFactory, GameKeyEventFactory.jm_getInstance())
    nil
  end


  def jnew(p_allBinaryGameCanvas) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_allBinaryGameCanvas)
    this
  end

  def jinit(this, p_allBinaryGameCanvas) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      InputProcessor.jinit(this)
      jinitfields(this)
        JR.rput(this, :allBinaryGameCanvas, p_allBinaryGameCanvas)
        JR.call(JR.get(this, :inputToGameKeyMapping), :jm_init, [JR.get(this, :allBinaryGameCanvas)])
    end)
  end


  def jm_keyPressedByDevice(this, p_keyCode, p_deviceId) when is_integer(p_keyCode) and is_integer(p_deviceId) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_gameKey = JR.call(JR.get(this, :inputToGameKeyMapping), :jm_getInstanceForCanvas, [JR.get(this, :allBinaryGameCanvas), p_keyCode])
            if (l_gameKey != JR.get(this, :NONE)) do
                l_gameKeyEvent = JR.call(JR.get(this, :gameKeyEventFactory), :jm_getInstanceForInput, [JR.get(this, :allBinaryGameCanvas), l_gameKey])
                JR.call(JR.get(this, :downGameKeyEventHandler), :jm_fireEvent, [l_gameKeyEvent])
                JR.call(JR.call(JR.get(this, :downGameKeyEventHandler), :jm_getInstanceForDevice, [p_deviceId]), :jm_fireEvent, [l_gameKeyEvent])
            else
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(JR.get(this, :gameInputStrings), :NO_KEY)]), :jm_appendint, [p_keyCode]), :jm_toString, []), this, JR.get(JR.get(this, :gameInputStrings), :ADD_KEY_EVENT)])
            end
            l_keyCodeAsInteger = JR.call(JR.get(this, :smallIntegerSingletonFactory), :jm_getAtNoThrow, [p_keyCode])
            JR.call(JR.get(this, :downKeyEventHandler), :jm_fireEventI, [l_keyCodeAsInteger])
            JR.call(JR.call(JR.get(this, :downKeyEventHandler), :jm_getInstanceForDevice, [p_deviceId]), :jm_fireEventI, [l_keyCodeAsInteger])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, ["Key Event Error", this, JR.get(JR.get(this, :gameInputStrings), :ADD_KEY_EVENT), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_keyPressedByDevice(this, a1, a2), do: JR.scall(InputProcessor, :jm_keyPressedByDevice, [this, a1, a2])


  def jm_keyReleasedByDevice(this, p_canvas, p_keyCode, p_deviceId) when is_integer(p_keyCode) and is_integer(p_deviceId) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_removeGameKeyEvent(this, p_canvas, p_keyCode, p_deviceId, false)
    end)
  end

  def jm_keyReleasedByDevice(this, a1, a2, a3), do: JR.scall(InputProcessor, :jm_keyReleasedByDevice, [this, a1, a2, a3])


  def jm_removeGameKeyEvent(this, p_canvas, p_keyCode, p_deviceId, p_repeated) when is_integer(p_keyCode) and is_integer(p_deviceId) and is_boolean(p_repeated) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_gameKey = JR.call(JR.get(this, :inputToGameKeyMapping), :jm_getInstanceForCanvas, [p_canvas, p_keyCode])
            if (l_gameKey != JR.get(this, :NONE)) do
                l_gameKeyEventSourceInterface = p_canvas
                l_gameKeyEvent = JR.call(JR.get(this, :gameKeyEventFactory), :jm_getInstanceForInput, [l_gameKeyEventSourceInterface, l_gameKey])
                JR.call(JR.get(this, :upGameKeyEventHandler), :jm_fireEvent, [l_gameKeyEvent])
                JR.call(JR.call(JR.get(this, :upGameKeyEventHandler), :jm_getInstanceForDevice, [p_deviceId]), :jm_fireEvent, [l_gameKeyEvent])
            else
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(JR.get(this, :gameInputStrings), :NO_KEY)]), :jm_appendint, [p_keyCode]), :jm_toString, []), this, JR.get(JR.get(this, :gameInputStrings), :REMOVE_KEY_EVENT)])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, ["Key Event Error", this, JR.get(JR.get(this, :gameInputStrings), :REMOVE_KEY_EVENT), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_removeGameKeyEvent(this, a1, a2, a3, a4), do: JR.scall(InputProcessor, :jm_removeGameKeyEvent, [this, a1, a2, a3, a4])
end


