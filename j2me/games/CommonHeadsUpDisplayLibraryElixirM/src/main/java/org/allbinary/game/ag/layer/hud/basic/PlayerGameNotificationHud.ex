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
# package org.allbinary.game.ag.layer.hud.basic

defmodule PlayerGameNotificationHud do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GameNotificationHud
  def jinterfaces(), do: [UpdateMyFontInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gameTickTimeDelayHelper, nil)
    JR.put(this, :EMPTY_STRING, nil)
    JR.put(this, :displayInfo_pPlayerGameNotificationHud, nil)
    JR.put(this, :timeDelayHelper, nil)
    JR.put(this, :circularIndexUtil, nil)
    JR.put(this, :gameNotification, nil)
    JR.put(this, :permanentGameNotification, nil)
    JR.put(this, :setAndRemoveProcessor, nil)
    JR.put(this, :nextUnremoveableProcessor, nil)
    JR.put(this, :processor, nil)
    JR.put(this, :PERMANENT_GAME_NOTIFICATION, nil)
    JR.put(this, :lastString, nil)
    JR.put(this, :string, nil)
    JR.put(this, :point, nil)
    JR.put(this, :width, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :gameTickTimeDelayHelper, GameTickTimeDelayHelperFactory.jm_getInstance())
        JR.rput(this, :EMPTY_STRING, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.rput(this, :displayInfo_pPlayerGameNotificationHud, DisplayInfoSingleton.jm_getInstance())
        JR.rput(this, :timeDelayHelper, TimeDelayHelper.jnew(0))
        
        JR.rput(this, :gameNotification, GameNotification.jnew())
        JR.rput(this, :permanentGameNotification, GameNotification.jnew())
        JR.rput(this, :setAndRemoveProcessor, SetAndRemoveProcessor.jnew(this))
        JR.rput(this, :nextUnremoveableProcessor, NextUnremoveableProcessor.jnew(this))
        JR.rput(this, :processor, Processor.jm_getInstance())
        JR.rput(this, :PERMANENT_GAME_NOTIFICATION, "Permanent Game Notification: ")
        JR.rput(this, :lastString, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.rput(this, :string, JR.get(this, :EMPTY_STRING))
        JR.rput(this, :point, CustomGPoint.jstatic_NULL_CUSTOM_POINT())
        
    nil
  end


  def jnew(p_location, p_direction, p_bufferZone, p_basicColor) when is_integer(p_location) and is_integer(p_direction) and is_integer(p_bufferZone) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_location, p_direction, p_bufferZone, p_basicColor)
    this
  end

  def jinit(this, p_location, p_direction, p_bufferZone, p_basicColor) when is_integer(p_location) and is_integer(p_direction) and is_integer(p_bufferZone) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        GameNotificationHud.jinit(this, p_location, p_direction, p_bufferZone, p_basicColor)
        PlayerGameNotificationHud.jinitfields(this)
        JR.rput(this, :circularIndexUtil, CircularIndexUtil.jm_createInstance(0))
        l_gameNotificationEventHandler = GameNotificationEventHandler.jm_getInstance()
        JR.call(l_gameNotificationEventHandler, :jm_removeAllListeners, [])
        JR.call(l_gameNotificationEventHandler, :jm_addListenerInterface, [this])
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.scall(GameNotificationHud, :jm_updateMeasurement, [this, p_graphics])
            l_font = JR.call(p_graphics, :jm_getFont, [])
            JR.put(this, :width, JR.call(l_font, :jm_stringWidth, [JR.get(this, :string)]))
            JR.call(JR.get(this, :processor), :jm_process, [])
            JR.rput(this, :processor, Processor.jm_getInstance())
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_logUtil = LogUtil.jm_getInstance()
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(l_logUtil, :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :UPDATE), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getPoint(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :point, CustomGPoint.jm_getInstance3(0, 0))
        JR.call(JR.get(this, :point), :jm_setX, [p_x])
        JR.call(JR.get(this, :point), :jm_setY, [p_y])
        throw({:jreturn, JR.get(this, :point)})
    end)
  end

  def jm_getPoint(this, a1, a2), do: JR.scall(GameNotificationHud, :jm_getPoint, [this, a1, a2])


  def jm_add(this, p_string, p_seconds, p_basicColor, p_permanent) when (is_binary(p_string) or is_nil(p_string)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(p_permanent, :jm_booleanValue, []) do
            if (JR.get(this, :lastString) != p_string) do
                JR.rput(this, :lastString, p_string)
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :PERMANENT_GAME_NOTIFICATION)]), :jm_append, [p_string]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :ADD)])
            end
            JR.call(JR.get(this, :permanentGameNotification), :jm_add, [p_string, p_seconds, p_basicColor])
            JR.call(JR.get(this, :circularIndexUtil), :jm_setSize, [JR.call(JR.get(this, :permanentGameNotification), :jm_getSize, [])])
        else
            JR.call(JR.get(this, :gameNotification), :jm_add, [p_string, p_seconds, p_basicColor])
        end
    end)
  end

  def jm_add(this, a1, a2, a3, a4), do: JR.scall(GameNotificationHud, :jm_add, [this, a1, a2, a3, a4])


  def jm_processTick(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :timeDelayHelper), :jm_isTime, [JR.get(JR.get(this, :gameTickTimeDelayHelper), :startTime)]) do
            l_gameAdState = JR.call(GameAdStateFactory.jm_getInstance(), :jm_getCurrentInstance, [])
            if JR.call(l_gameAdState, :jm_isShowingAtLocation, [JR.call(this, :jm_getLocation, [])]) do
                JR.rput(this, :offsetY, -54)
            else
                JR.rput(this, :offsetY, 0)
            end
            if (JR.call(JR.get(this, :gameNotification), :jm_getSize, []) > 0) do
                __MODULE__.jm_setAndRemove(this)
            else
                if (JR.call(JR.get(this, :permanentGameNotification), :jm_getSize, []) > 0) do
                __MODULE__.jm_setNextUnremoveable(this)
            else
                JR.rput(this, :string, JR.get(this, :EMPTY_STRING))
            end
            end
        end
    end)
  end


  def jm_setAndRemove(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :string, JR.call(JR.get(JR.get(this, :gameNotification), :stringList), :jm_removeAt, [0]))
        JR.rput(this, :processor, JR.get(this, :setAndRemoveProcessor))
        JR.rput(this, :myFontProcessor, JR.get(this, :updateMyFontProcessor))
    end)
  end


  def jm_setAndRemoveProcess(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(this, :jm_setX, [Bitwise.bsr((JR.int32(JR.call(JR.get(this, :displayInfo_pPlayerGameNotificationHud), :jm_getLastWidth, []) - JR.get(this, :width))), 1)])
        JR.call(JR.get(this, :point), :jm_setX, [JR.call(this, :jm_getX, [])])
        JR.call(JR.get(this, :point), :jm_setY, [JR.call(this, :jm_getY, [])])
        l_time = JR.call(JR.get(JR.get(this, :gameNotification), :timeList), :jm_removeAt, [0])
        JR.lset(f, :iTime, JR.int32(JR.call(l_time, :jm_intValue, []) * 1000))
        if (JR.lget(f, :iTime) == 0) do
            JR.lset(f, :iTime, 500)
        end
        JR.put(JR.get(this, :timeDelayHelper), :delay, JR.lget(f, :iTime))
        JR.call(this, :jm_setBasicColorP, [JR.call(JR.get(JR.get(this, :gameNotification), :colorList), :jm_removeAt, [0])])
    end)
  end


  def jm_setNextUnremoveable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_index = JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])
        JR.rput(this, :string, JR.aget(JR.get(JR.get(JR.get(this, :permanentGameNotification), :stringList), :objectArray), l_index))
        JR.rput(this, :processor, JR.get(this, :nextUnremoveableProcessor))
        JR.rput(this, :myFontProcessor, JR.get(this, :updateMyFontProcessor))
    end)
  end


  def jm_setNextUnremoveableProcess(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_index = JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])
        JR.call(this, :jm_setX, [Bitwise.bsr((JR.int32(JR.call(JR.get(this, :displayInfo_pPlayerGameNotificationHud), :jm_getLastWidth, []) - JR.get(this, :width))), 1)])
        JR.call(JR.get(this, :point), :jm_setX, [JR.call(this, :jm_getX, [])])
        JR.call(JR.get(this, :point), :jm_setY, [JR.call(this, :jm_getY, [])])
        l_time = JR.aget(JR.get(JR.get(JR.get(this, :permanentGameNotification), :timeList), :objectArray), l_index)
        JR.put(JR.get(this, :timeDelayHelper), :delay, JR.int32(JR.call(l_time, :jm_intValue, []) * 1000))
        JR.call(this, :jm_setBasicColorP, [JR.aget(JR.get(JR.get(JR.get(this, :permanentGameNotification), :colorList), :objectArray), l_index)])
        JR.call(JR.get(this, :circularIndexUtil), :jm_next, [])
    end)
  end


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gameNotification), :jm_clear, [])
        JR.call(JR.get(this, :permanentGameNotification), :jm_clear, [])
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :myFontProcessor), :jm_process, [p_graphics])
        JR.scall(GameNotificationHud, :jm_paintString, [this, p_graphics, JR.get(this, :string)])
    end)
  end
end


