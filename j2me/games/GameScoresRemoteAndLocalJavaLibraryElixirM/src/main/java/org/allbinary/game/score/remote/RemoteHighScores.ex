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

defmodule RemoteHighScores do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: HighScores
  def jstatic_method?(:jm_getInstance, 6), do: true
  def jstatic_method?(:jm_getInstancePreload, 7), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addHighScore), do: HighScore
  def jparam_type(:jm_update), do: ABHashtable
  def jparam_type(:jm_setAscending), do: J.Boolean
  def jparam_type(_), do: nil

def jstatic_hashTable(), do: JR.static_get(__MODULE__, :hashTable, fn -> nil end)
  def jstatic_set_hashTable(value), do: JR.static_put(__MODULE__, :hashTable, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :hashTable, fn -> jstatic_set_hashTable(JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, [])) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :enumerationUtil, nil)
    JR.put(this, :abeClientInformation, nil)
    JR.put(this, :softwareInformation, nil)
    JR.put(this, :ascending, nil)
    JR.put(this, :ASCENDING, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :enumerationUtil, EnumerationUtil.jm_getInstance())
        
        
        
        JR.rput(this, :ASCENDING, "ASCENDING")
    nil
  end


  def jnew(p_abeClientInformation, p_softwareInformation, p_gameInfo, p_heading, p_columnTwoHeading, p_ascending, p_preload) when (is_binary(p_heading) or is_nil(p_heading)) and (is_binary(p_columnTwoHeading) or is_nil(p_columnTwoHeading)) and is_boolean(p_preload) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_abeClientInformation, p_softwareInformation, p_gameInfo, p_heading, p_columnTwoHeading, p_ascending, p_preload)
    this
  end

  def jinit(this, p_abeClientInformation, p_softwareInformation, p_gameInfo, p_heading, p_columnTwoHeading, p_ascending, p_preload) when (is_binary(p_heading) or is_nil(p_heading)) and (is_binary(p_columnTwoHeading) or is_nil(p_columnTwoHeading)) and is_boolean(p_preload) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        HighScores.jinit(this, JR.call(p_gameInfo, :jm_toString, []), p_heading, p_columnTwoHeading)
        RemoteHighScores.jinitfields(this)
        JR.rput(this, :abeClientInformation, p_abeClientInformation)
        JR.rput(this, :softwareInformation, p_softwareInformation)
        __MODULE__.jm_setAscending(this, p_ascending)
        if p_preload do
            JR.call(RemoteHighScoresProcessorFactory.jm_getInstance(), :jm_process, [this, JR.get(this, :abeClientInformation), p_gameInfo])
        end
    end)
  end


  def jm_getInstance(p_abeClientInformation, p_softwareInformation, p_gameInfo, p_heading, p_columnTwoHeading, p_isAscending) when (is_binary(p_heading) or is_nil(p_heading)) and (is_binary(p_columnTwoHeading) or is_nil(p_columnTwoHeading)) do
    JR.class_init(__MODULE__)
    RemoteHighScores.jm_getInstancePreload(p_abeClientInformation, p_softwareInformation, p_gameInfo, p_heading, p_columnTwoHeading, p_isAscending, true)
  end

  def jm_getInstance(a1, a2, a3, a4, a5, a6), do: JR.scall(HighScores, :jm_getInstance, [a1, a2, a3, a4, a5, a6])


  def jm_getInstancePreload(p_abeClientInformation, p_softwareInformation, p_gameInfo, p_heading, p_columnTwoHeading, p_isAscending, p_preload) when (is_binary(p_heading) or is_nil(p_heading)) and (is_binary(p_columnTwoHeading) or is_nil(p_columnTwoHeading)) and is_boolean(p_preload) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      f = JR.frame()
      _ = f
        l_logUtil = LogUtil.jm_getInstance()
        try do
            JR.lset(f, :highScores, JR.call(RemoteHighScores.jstatic_hashTable(), :jm_get, [p_gameInfo]))
            if (JR.lget(f, :highScores) == nil) do
                JR.lset(f, :highScores, RemoteHighScores.jnew(p_abeClientInformation, p_softwareInformation, p_gameInfo, p_heading, p_columnTwoHeading, p_isAscending, p_preload))
                JR.call(RemoteHighScores.jstatic_hashTable(), :jm_put, [p_gameInfo, JR.lget(f, :highScores)])
            end
            throw({:jreturn, JR.lget(f, :highScores)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(l_logUtil, :jm_put, [JR.get(l_commonStrings, :EXCEPTION), RemoteErrorHighScoresSingletonFactory.jm_getInstance(), JR.get(l_commonStrings, :GET_INSTANCE), JR.lget(f, :e)])
            throw({:jreturn, RemoteErrorHighScoresSingletonFactory.jm_getInstance()})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_getInstancePreload(a1, a2, a3, a4, a5, a6, a7), do: JR.scall(HighScores, :jm_getInstancePreload, [a1, a2, a3, a4, a5, a6, a7])


  def jm_addHighScore(this, p_newHighScore) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(RemoteHighScoresSubmissionProcessorFactory.jm_getInstance(), :jm_process, [this, JR.get(this, :abeClientInformation), p_newHighScore])
    end)
  end


  def jm_update(this, p_hashtable) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.call(this, :jm_getList, []), :jm_clear, [])
        l_vector = JR.call(p_hashtable, :jm_get, [JR.get(RemoteHighScoresData.jm_getInstance(), :HIGH_SCORES)])
        if (l_vector != nil) do
            l_size = JR.call(l_vector, :jm_size, [])
            (jloop_n73025 = fn jloop_n73025, l_index ->
              if (l_index < l_size) do
                l_highScoreVector = JR.call(l_vector, :jm_get, [l_index])
                l_displayName = JR.call(l_highScoreVector, :jm_get, [0])
                l_score = JR.call(l_highScoreVector, :jm_get, [1])
                l_longScore = JR.parse_integer(l_score, 10, 64)
                l_highScore = HighScore.jnew(-1, l_displayName, nil, l_longScore)
                JR.call(JR.call(this, :jm_getList, []), :jm_add, [l_highScore])
                jloop_n73025.(jloop_n73025, JR.int32(l_index + 1))
              end
            end
            jloop_n73025.(jloop_n73025, 0))
        else
            l_NEXT_ELEMENT = JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(CommonLabels.jm_getInstance(), :NEXT)]), :jm_append, ["Element: "]), :jm_toString, [])
            l_commonStrings = CommonStrings.jm_getInstance()
            l_enumeration = JR.call(p_hashtable, :jm_elements, [])
            JR.lset(f, :nextElement, nil)
            JR.jwhile(fn -> JR.call(JR.get(this, :enumerationUtil), :jm_hasMoreElements, [l_enumeration]) end, fn ->
                JR.lset(f, :nextElement, JR.call(JR.get(this, :enumerationUtil), :jm_nextElement, [l_enumeration]))
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(l_NEXT_ELEMENT) <> JR.str(JR.lget(f, :nextElement)), this, JR.get(l_commonStrings, :PROCESS)])
            end)
        end
    end)
  end


  def jm_setAscending(this, p_ascending) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :ascending, p_ascending)
    end)
  end


  def jm_getAscending(this) do
    _ = this
    JR.get(this, :ascending)
  end


  def jm_getSoftwareInformation(this) do
    _ = this
    JR.get(this, :softwareInformation)
  end
end


