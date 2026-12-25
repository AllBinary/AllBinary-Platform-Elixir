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
# package org.allbinary.game.input.MapSelectionGameInputProcessor

defmodule MapSelectionRunnable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ABRunnable
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :inputProcessor, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_jouter, p_inputProcessor) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter, p_inputProcessor)
    this
  end

  def jinit(this, p_jouter, p_inputProcessor) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      ABRunnable.jinit(this)
      jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
        JR.rput(this, :inputProcessor, p_inputProcessor)
    end)
  end


  def jm_run(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(this, :jm_setRunning, [true])
            JR.call(SecondaryPlayerQueueFactory.jm_getInstance(), :jm_add, [SelectSound.jm_getInstance()])
            l_track = JR.int32(JR.call(JR.call(JR.get(JR.get(this, :inputProcessor), :preGameSelectorPaintable), :jm_getPreGameSelectionForm, []), :jm_getSelectedIndex, []) + 1)
            l_wave = JR.call(JR.get(JR.get(this, :inputProcessor), :raceTrackGeographicMapInterfaceFactoryInterface), :jm_getFirstWaveWithTrack, [l_track])
            JR.call(JR.call(JR.call(JR.get(JR.get(this, :inputProcessor), :gameCanvas), :jm_getLayerManager, []), :jm_getGameInfo, []), :jm_setCurrentLevel, [l_wave])
            JR.call(JR.get(JR.get(this, :inputProcessor), :gameCanvas), :jm_buildGameInit, [false])
            JR.call(GameKeyEventHandler.jm_getInstance(), :jm_removeListener, [JR.call(JR.get(this, :inputProcessor), :jm_getPlayerGameInput, [])])
            JR.call(this, :jm_setRunning, [false])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(this, :jm_setRunning, [false])
            l_logUtil = LogUtil.jm_getInstance()
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(l_logUtil, :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :RUN), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


