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
# package org.allbinary.game.score.displayable

defmodule HighScoreUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [HighScoresResultsListener]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_update), do: String
  def jparam_type(:jm_submit), do: MyCanvas
  def jparam_type(_), do: nil

def jstatic_SUBMIT_TEXTBOX_COMMAND(), do: JR.static_get(__MODULE__, :SUBMIT_TEXTBOX_COMMAND, fn -> nil end)
  def jstatic_set_SUBMIT_TEXTBOX_COMMAND(value), do: JR.static_put(__MODULE__, :SUBMIT_TEXTBOX_COMMAND, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SUBMIT_TEXTBOX_COMMAND, fn -> jstatic_set_SUBMIT_TEXTBOX_COMMAND(Command.jnew("Submit", JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Command.jstatic_SCREEN(), 1)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :highScoresFactoryInterface, nil)
    JR.put(this, :highScoresArray, nil)
    JR.put(this, :highScore, nil)
    JR.put(this, :abeClientInformation, nil)
    JR.put(this, :gameInfo, nil)
    JR.put(this, :highScoresHelper, nil)
    JR.put(this, :firstTime, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        
        
        
        
        
        
        JR.put(this, :firstTime, true)
    nil
  end


  def jnew(p_highScoresFactoryInterface, p_highScoresHelper, p_abeClientInformation, p_gameInfo, p_cmdListener, p_name, p_highScore) when (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_highScoresFactoryInterface, p_highScoresHelper, p_abeClientInformation, p_gameInfo, p_cmdListener, p_name, p_highScore)
    this
  end

  def jinit(this, p_highScoresFactoryInterface, p_highScoresHelper, p_abeClientInformation, p_gameInfo, p_cmdListener, p_name, p_highScore) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :highScoresFactoryInterface, p_highScoresFactoryInterface)
        JR.rput(this, :highScoresHelper, p_highScoresHelper)
        JR.rput(this, :highScoresArray, JR.call(JR.get(this, :highScoresHelper), :jm_getHighScoresArray, []))
        JR.rput(this, :highScore, p_highScore)
        JR.rput(this, :abeClientInformation, p_abeClientInformation)
        JR.rput(this, :gameInfo, p_gameInfo)
    end)
  end


  def jm_setHighScoresArray(this, p_highScoresArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :highScoresArray, p_highScoresArray)
        JR.put(this, :firstTime, false)
        JR.call(this, :jm_saveHighScore, [])
    end)
  end


  def jm_update(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(HighScoreNamePersistanceSingleton.jm_getInstance(), :jm_save, [JR.get(this, :abeClientInformation), JR.get(this, :gameInfo), p_name])
        JR.call(JR.get(this, :highScore), :jm_setName, [p_name])
    end)
  end


  def jm_saveHighScore(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(JR.get(this, :commonStrings), :START)]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [JR.get(this, :highScore)])]), :jm_toString, []), this, "saveHighScore"])
        l_size = JR.alength(JR.get(this, :highScoresArray))
        if (JR.get(this, :firstTime) && (l_size == 0)) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Games canvas did not give us any HighScores", this, "saveHighScore"])
            JR.call(JR.get(this, :highScoresFactoryInterface), :jm_fetchHighScores, [JR.get(this, :gameInfo), this])
            throw({:jreturn, nil})
        end
        JR.lset(f, :highScores, nil)
        JR.lset(f, :highScoresAsString, nil)
        (jloop_n80263 = fn jloop_n80263, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :highScores, JR.aget(JR.get(this, :highScoresArray), l_index))
            JR.call(JR.lget(f, :highScores), :jm_addHighScore, [JR.get(this, :highScore)])
            JR.lset(f, :highScoresAsString, JR.call(JR.lget(f, :highScores), :jm_toString, []))
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Added/Adding Score: "]), :jm_append, [JR.lget(f, :highScoresAsString)]), :jm_toString, []), this, "saveHighScore"])
            jloop_n80263.(jloop_n80263, JR.int32(l_index + 1))
          end
        end
        jloop_n80263.(jloop_n80263, 0))
        JR.call(JR.get(this, :highScoresHelper), :jm_setHighScoresArray, [JR.get(this, :highScoresArray)])
    end)
  end


  def jm_submit(this, p_myCanvas) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_commandListener = JR.call(p_myCanvas, :jm_getCustomCommandListener, [])
        JR.call(l_commandListener, :jm_commandAction, [HighScoreUtil.jstatic_SUBMIT_TEXTBOX_COMMAND(), p_myCanvas])
    end)
  end
end


