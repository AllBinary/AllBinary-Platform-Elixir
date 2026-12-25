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
# package org.allbinary.game

defmodule GameInfo do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NONE(), do: JR.static_get(__MODULE__, :NONE, fn -> nil end)
  def jstatic_set_NONE(value), do: JR.static_put(__MODULE__, :NONE, value)
def jstatic_LEVEL_NAME(), do: "LEVEL"
  def jstatic_set_LEVEL_NAME(value), do: JR.static_put(__MODULE__, :LEVEL_NAME, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NONE, fn -> jstatic_set_NONE(GameInfo.jnew(JR.get(GameTypeFactory.jm_getInstance(), :NONE), GameMode.jstatic_NONE(), JR.get(PlayerTypesFactory.jm_getInstance(), :PLAYER_TYPE_ONE), -1, -1)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :gameInfoData, nil)
    JR.put(this, :gameType, nil)
    JR.put(this, :gameMode, nil)
    JR.put(this, :playerType, nil)
    JR.put(this, :highestLevel, 0)
    JR.put(this, :currentLevel, 0)
    JR.put(this, :NEW_LEVEL, nil)
    JR.put(this, :SET_CURRENT_LEVEL, nil)
    JR.put(this, :NEXT_GAME_LEVEL, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :gameInfoData, GameInfoData.jm_getInstance())
        
        
        
        
        
        JR.rput(this, :NEW_LEVEL, "New Level: ")
        JR.rput(this, :SET_CURRENT_LEVEL, "setCurrentLevel")
        JR.rput(this, :NEXT_GAME_LEVEL, "nextGameLevel")
    nil
  end


  def jnew(p_gameType, p_gameMode, p_playerType, p_highestLevel, p_currentLevel) when is_integer(p_highestLevel) and is_integer(p_currentLevel) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_gameType, p_gameMode, p_playerType, p_highestLevel, p_currentLevel)
    this
  end

  def jinit(this, p_gameType, p_gameMode, p_playerType, p_highestLevel, p_currentLevel) when is_integer(p_highestLevel) and is_integer(p_currentLevel) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :gameType, p_gameType)
        JR.rput(this, :gameMode, p_gameMode)
        JR.call(this, :jm_setHighestLevel, [p_highestLevel])
        JR.put(this, :currentLevel, p_currentLevel)
        JR.rput(this, :playerType, p_playerType)
    end)
  end


  def jm_getGameType(this) do
    _ = this
    JR.get(this, :gameType)
  end


  def jm_getGameMode(this) do
    _ = this
    JR.get(this, :gameMode)
  end


  def jm_getPlayerType(this) do
    _ = this
    JR.get(this, :playerType)
  end


  def jm_getHighestLevel(this) do
    _ = this
    JR.get(this, :highestLevel)
  end


  def jm_setHighestLevel(this, p_highestLevel) when is_integer(p_highestLevel) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :highestLevel, p_highestLevel)
    end)
  end


  def jm_getCurrentLevel(this) do
    _ = this
    JR.get(this, :currentLevel)
  end


  def jm_setCurrentLevel(this, p_currentLevel) when is_integer(p_currentLevel) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :currentLevel, p_currentLevel)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :NEW_LEVEL)]), :jm_appendint, [JR.call(this, :jm_getCurrentLevel, [])]), :jm_toString, []), this, JR.get(this, :SET_CURRENT_LEVEL)])
    end)
  end


  def jm_nextGameLevel(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(this, :jm_getCurrentLevel, []) < JR.call(this, :jm_getHighestLevel, [])) do
            JR.postinc(this, :currentLevel, 1, :int32)
        end
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(CommonLabels.jm_getInstance(), :NEXT)]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)]), :jm_append, [JR.get(this, :NEW_LEVEL)]), :jm_appendint, [JR.call(this, :jm_getCurrentLevel, [])]), :jm_toString, []), this, JR.get(this, :NEXT_GAME_LEVEL)])
    end)
  end


  def jm_previousGameLevel(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(this, :jm_getCurrentLevel, []) > 1) do
            JR.postinc(this, :currentLevel, -1, :int32)
        end
    end)
  end


  def jm_isLastLevel(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(this, :jm_getCurrentLevel, []) >= JR.call(this, :jm_getHighestLevel, [])) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_toHashtable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashtable = JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, [])
        JR.call(l_hashtable, :jm_put, [JR.get(JR.get(this, :gameInfoData), :GAME_TYPE), JR.call(JR.call(this, :jm_getGameType, []), :jm_toString, [])])
        JR.call(l_hashtable, :jm_put, [JR.get(JR.get(this, :gameInfoData), :GAME_MODE), JR.call(JR.get(this, :gameMode), :jm_toString, [])])
        JR.call(l_hashtable, :jm_put, [JR.get(JR.get(this, :gameInfoData), :PLAYER_TYPE), JR.call(JR.get(this, :playerType), :jm_toString, [])])
        JR.call(l_hashtable, :jm_put, [JR.get(JR.get(this, :gameInfoData), :HIGHEST_LEVEL), JR.str(JR.call(this, :jm_getHighestLevel, []))])
        JR.call(l_hashtable, :jm_put, [JR.get(JR.get(this, :gameInfoData), :CURRENT_LEVEL), JR.str(JR.get(this, :currentLevel))])
        throw({:jreturn, l_hashtable})
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        l_commonSeps = CommonSeps.jm_getInstance()
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :gameInfoData), :GAME_TYPE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :EQUALS)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.call(this, :jm_getGameType, []), :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :COMMA_SEP)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :gameInfoData), :GAME_MODE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :EQUALS)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :gameMode), :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :COMMA_SEP)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :gameInfoData), :PLAYER_TYPE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :EQUALS)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [JR.get(this, :playerType)])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :COMMA_SEP)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :gameInfoData), :HIGHEST_LEVEL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :EQUALS)])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(this, :jm_getHighestLevel, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :COMMA_SEP)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :gameInfoData), :CURRENT_LEVEL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :EQUALS)])
        JR.call(l_stringBuffer, :jm_appendint, [JR.get(this, :currentLevel)])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


