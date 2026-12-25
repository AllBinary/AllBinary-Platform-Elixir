# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

defmodule HighScoresHelperBase do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [HighScoresHelperBaseInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setSelectedHighScores), do: HighScores
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :highScoresArrayP, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :highScoresArrayP, JR.get(LastFetchHighScoresFactory.jm_getInstance(), :highScoresArray))
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_setHighScoresArray(this, p_highScoresArrayP) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (p_highScoresArrayP != nil) do
            JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(JR.lget(f, :commonStrings), :START)]), :jm_appendint, [JR.alength(p_highScoresArrayP)]), :jm_toString, []), this, "setHighScoresArray"])
        else
            JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.lget(f, :commonStrings), :START), this, "setHighScoresArray"])
        end
        JR.rput(this, :highScoresArrayP, p_highScoresArrayP)
    end)
  end


  def jm_getNextHighScores(this) do
    _ = this
    NullHighScoresSingletonFactory.jm_getInstance()
  end


  def jm_isAnyHighScores(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_setSelectedHighScores(this, p_selectedHighScores) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getSelectedHighScores(this) do
    _ = this
    NullHighScoresSingletonFactory.jm_getInstance()
  end


  def jm_getHighScoresArray(this) do
    _ = this
    JR.get(this, :highScoresArrayP)
  end


  def jm_selectHighScores(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


