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
# package org.allbinary.game.score

defmodule BasicHighScoresFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: HighScoresBase
  def jstatic_method?(:jm_loaded, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :abeClientInformation, nil)
    JR.put(this, :softwareInformation, nil)
    JR.put(this, :highScoresArray, nil)
    JR.put(this, :TOP, nil)
    JR.put(this, :SCORES, nil)
    JR.put(this, :PERSONAL_HIGH_SCORES, nil)
    JR.put(this, :WORLD_TOP_SCORES, nil)
    JR.put(this, :FETCH, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        JR.rput(this, :highScoresArray, JR.anew(2, nil))
        JR.rput(this, :TOP, "Top")
        JR.rput(this, :SCORES, "Scores")
        JR.rput(this, :PERSONAL_HIGH_SCORES, "Personal Top Scores")
        JR.rput(this, :WORLD_TOP_SCORES, "World Top Scores")
        JR.rput(this, :FETCH, "fetchHighScores")
    nil
  end


  def jnew(p_abeClientInformation, p_softwareInformation) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_abeClientInformation, p_softwareInformation)
    this
  end

  def jinit(this, p_abeClientInformation, p_softwareInformation) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      HighScoresBase.jinit(this)
      jinitfields(this)
        JR.rput(this, :abeClientInformation, p_abeClientInformation)
        JR.rput(this, :softwareInformation, p_softwareInformation)
    end)
  end


  def jm_fetchHighScores(this, p_gameInfo, p_highScoresResultsListener) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Getting Remote/Local HighScores", this, JR.get(this, :FETCH)])
        JR.call(this, :jm_fetchHighScoresPreload, [p_gameInfo, p_highScoresResultsListener, true])
    end)
  end


  def jm_fetchHighScoresPreload(this, p_gameInfo, p_highScoresResultsListener, p_preload) when is_boolean(p_preload) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(SecondaryThreadPool.jm_getInstance(), :jm_runTask, [BasicHighScoresFactory_Anon_fetchHighScoresPreload_1.jnew(p_gameInfo, p_preload, p_highScoresResultsListener, this)])
    end)
  end

  def jm_fetchHighScoresPreload(this, a1, a2, a3), do: JR.scall(HighScoresBase, :jm_fetchHighScoresPreload, [this, a1, a2, a3])


  def jm_createHighScoresHelper(this) do
    _ = this
    HighScoresHelper2.jnew()
  end


  def jm_loaded(p_index2) when is_integer(p_index2) do
    JR.method(fn ->
      _ = nil
        if (p_index2 >= 0) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end

  def jm_loaded(a1), do: JR.scall(HighScoresBase, :jm_loaded, [a1])
end


