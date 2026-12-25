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
# package org.allbinary.game.score.BasicHighScoresFactory

defmodule BasicHighScoresFactory_Anon_fetchHighScoresPreload_1 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ARunnable
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gameInfo, nil)
    JR.put(this, :preload, false)
    JR.put(this, :highScoresResultsListener, nil)
    JR.put(this, :jouter, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_gameInfo, p_preload, p_highScoresResultsListener, p_jouter) when is_boolean(p_preload) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_gameInfo, p_preload, p_highScoresResultsListener, p_jouter)
    this
  end

  def jinit(this, p_gameInfo, p_preload, p_highScoresResultsListener, p_jouter) when is_boolean(p_preload) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        ARunnable.jinit(this)
        BasicHighScoresFactory_Anon_fetchHighScoresPreload_1.jinitfields(this)
        JR.rput(this, :gameInfo, p_gameInfo)
        JR.put(this, :preload, p_preload)
        JR.rput(this, :highScoresResultsListener, p_highScoresResultsListener)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_run(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_logUtil = LogUtil.jm_getInstance()
        try do
            JR.call(l_logUtil, :jm_putF, [JR.get(JR.get(JR.get(this, :jouter), :commonStrings), :START), this, JR.get(JR.get(this, :jouter), :FETCH)])
            JR.aset(JR.get(JR.get(this, :jouter), :highScoresArray), 0, RecordStoreHighScores.jm_getInstance(JR.get(JR.get(this, :jouter), :abeClientInformation), JR.get(this, :gameInfo), JR.get(JR.get(this, :jouter), :TOP), JR.get(JR.get(this, :jouter), :PERSONAL_HIGH_SCORES), JR.get(JR.get(this, :jouter), :SCORES), ScoreComparator.jnew(true)))
            l_gameType = JR.call(JR.get(this, :gameInfo), :jm_getGameType, [])
            l_gameTypeFactory = GameTypeFactory.jm_getInstance()
            JR.lset(f, :gameInfo2, JR.get(this, :gameInfo))
            if ((l_gameType == JR.get(l_gameTypeFactory, :SINGLE_PLAYER)) || (l_gameType == JR.get(l_gameTypeFactory, :BOT))) do
                JR.lset(f, :gameInfo2, JR.get(BasicHighScoresGameInfoFactory.jm_getInstance(), :SINGLE_PLAYER_SERVER))
            else
                if (l_gameType == JR.get(l_gameTypeFactory, :MULTI_PLAYER)) do
                JR.lset(f, :gameInfo2, JR.get(BasicHighScoresGameInfoFactory.jm_getInstance(), :MULTI_PLAYER_SERVER))
            end
            end
            JR.aset(JR.get(JR.get(this, :jouter), :highScoresArray), 1, RemoteHighScores.jm_getInstancePreload(JR.get(JR.get(this, :jouter), :abeClientInformation), JR.get(JR.get(this, :jouter), :softwareInformation), JR.lget(f, :gameInfo2), JR.get(JR.get(this, :jouter), :WORLD_TOP_SCORES), JR.get(JR.get(this, :jouter), :SCORES), JR.get(BooleanFactory.jm_getInstance(), :FALSE), JR.get(this, :preload)))
            JR.call(l_logUtil, :jm_putF, [JR.get(JR.get(JR.get(this, :jouter), :commonStrings), :END), this, JR.get(JR.get(this, :jouter), :FETCH)])
            JR.rput(LastFetchHighScoresFactory.jm_getInstance(), :highScoresArray, JR.get(JR.get(this, :jouter), :highScoresArray))
            JR.call(JR.get(this, :highScoresResultsListener), :jm_setHighScoresArray, [JR.get(JR.get(this, :jouter), :highScoresArray)])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(l_logUtil, :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :jouter), :FETCH), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


