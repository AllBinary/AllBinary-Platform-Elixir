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

defmodule FormInputProcessor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: InputProcessor
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :gameKeyEventFactory, nil)
    JR.put(this, :downKeyEventHandler, nil)
    JR.put(this, :upGameKeyEventHandler, nil)
    JR.put(this, :inputFactory, nil)
    JR.put(this, :platformKeyFactory, nil)
    JR.put(this, :allBinaryGameCanvas, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :gameKeyEventFactory, GameKeyEventFactory.jm_getInstance())
        JR.rput(this, :downKeyEventHandler, DownKeyEventHandler.jm_getInstance())
        JR.rput(this, :upGameKeyEventHandler, UpGameKeyEventHandler.jm_getInstance())
        JR.rput(this, :inputFactory, InputFactory.jm_getInstance())
        JR.rput(this, :platformKeyFactory, PlatformKeyFactory.jm_getInstance())
        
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
    end)
  end


  def jm_keyPressedByDevice(this, p_keyCode, p_deviceId) when is_integer(p_keyCode) and is_integer(p_deviceId) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            PreLogUtil.jm_put(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(JR.get(this, :inputFactory), :KEY_CODE_LABEL)]), :jm_appendint, [p_keyCode]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)]), :jm_append, [JR.get(JR.get(this, :inputFactory), :DEVICE_ID_LABEL)]), :jm_appendint, [p_deviceId]), :jm_toString, []), this, JR.get(JR.get(this, :gameInputStrings), :KEY_PRESSED))
            l_input = JR.call(JR.get(this, :inputFactory), :jm_getInstanceById, [p_keyCode])
            l_gameKeyEvent = JR.call(JR.get(this, :gameKeyEventFactory), :jm_getInstanceForInput, [JR.get(this, :allBinaryGameCanvas), l_input])
            JR.call(JR.get(this, :downKeyEventHandler), :jm_fireEventForGameKeyEvent, [l_gameKeyEvent])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :gameInputStrings), :ADD_KEY_EVENT), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_keyPressedByDevice(this, a1, a2), do: JR.scall(InputProcessor, :jm_keyPressedByDevice, [this, a1, a2])


  def jm_keyReleasedByDevice(this, p_canvas, p_keyCode, p_deviceId) when is_integer(p_keyCode) and is_integer(p_deviceId) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_input = JR.call(JR.get(this, :inputFactory), :jm_getInstanceById, [p_keyCode])
            if JR.call(JR.get(this, :platformKeyFactory), :jm_isEnter, [l_input]) do
                PreLogUtil.jm_put(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(JR.get(this, :inputFactory), :KEY_CODE_LABEL)]), :jm_appendint, [p_keyCode]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)]), :jm_append, [JR.get(JR.get(this, :inputFactory), :DEVICE_ID_LABEL)]), :jm_appendint, [p_deviceId]), :jm_toString, []), this, JR.get(JR.get(this, :gameInputStrings), :KEY_RELEASED))
                l_gameKey = JR.get(GameKeyFactory.jm_getInstance(), :KEY_NUM0)
                l_gameKeyEventSourceInterface = p_canvas
                l_gameKeyEvent = JR.call(JR.get(this, :gameKeyEventFactory), :jm_getInstanceForInput, [l_gameKeyEventSourceInterface, l_gameKey])
                JR.call(JR.get(this, :upGameKeyEventHandler), :jm_fireEvent, [l_gameKeyEvent])
                JR.call(JR.call(JR.get(this, :upGameKeyEventHandler), :jm_getInstanceForDevice, [p_deviceId]), :jm_fireEvent, [l_gameKeyEvent])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :gameInputStrings), :ADD_KEY_EVENT), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_keyReleasedByDevice(this, a1, a2, a3), do: JR.scall(InputProcessor, :jm_keyReleasedByDevice, [this, a1, a2, a3])
end


