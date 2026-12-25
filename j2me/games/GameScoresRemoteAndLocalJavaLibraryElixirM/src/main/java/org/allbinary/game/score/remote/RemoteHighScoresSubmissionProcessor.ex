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
# package org.allbinary.game.score.remote

defmodule RemoteHighScoresSubmissionProcessor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [RemoteHighScoresSubmissionProcessorInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :noCrypt, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :noCrypt, NoCrypt.jnew())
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
        nil
    end)
  end


  def jm_process(this, p_remoteHighScores, p_abeClientInformation, p_highScore) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Begin Remote HighScores Submission", this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
            l_gameInfoData = GameInfoData.jm_getInstance()
            l_hashtable = JR.call(p_abeClientInformation, :jm_toHashtable, [])
            JR.call(HashtableUtil.jm_getInstance(), :jm_putAll, [JR.call(JR.call(p_highScore, :jm_getGameInfo, []), :jm_toHashtable, []), l_hashtable])
            JR.call(l_hashtable, :jm_put, [JR.get(RemoteHighScoresData.jm_getInstance(), :CUSTOMER_USER_NAME), "None"])
            JR.call(l_hashtable, :jm_put, [JR.get(RemoteHighScoresData.jm_getInstance(), :DISPLAY_NAME), JR.call(p_highScore, :jm_getName, [])])
            JR.call(l_hashtable, :jm_put, [JR.get(l_gameInfoData, :SOFTWARE_INFORMATION), JR.call(JR.call(p_remoteHighScores, :jm_getSoftwareInformation, []), :jm_toString, [])])
            JR.call(l_hashtable, :jm_put, [JR.get(p_remoteHighScores, :ASCENDING), JR.call(JR.call(p_remoteHighScores, :jm_getAscending, []), :jm_toString, [])])
            l_displayInfoSingleton = DisplayInfoSingleton.jm_getInstance()
            JR.call(l_hashtable, :jm_put, [JR.get(l_displayInfoSingleton, :ORIENTATION), JR.call(BooleanFactory.jm_getInstance(), :jm_toStringb, [JR.call(l_displayInfoSingleton, :jm_isPortrait, [])])])
            JR.call(l_hashtable, :jm_put, [JR.get(RemoteHighScoresData.jm_getInstance(), :GAME_CONFIGURATION), JR.call(GameConfigurationCentral.jm_getInstance(), :jm_toString, [])])
            JR.call(l_hashtable, :jm_put, [JR.get(RemoteHighScoresData.jm_getInstance(), :SCORE), JR.str(JR.call(p_highScore, :jm_getScore, []))])
            if XmlRpcAbeClient.jstatic_isOnline() do
                l_resultHashtable = JR.call(XmlRpcRemoteHighScoresClient.jnew(p_abeClientInformation, "highscoresubmissionservicessl.php", "HighScoreSubmissionService.process"), :jm_get, [l_hashtable, JR.get(this, :noCrypt)])
                JR.call(p_remoteHighScores, :jm_update, [l_resultHashtable])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


