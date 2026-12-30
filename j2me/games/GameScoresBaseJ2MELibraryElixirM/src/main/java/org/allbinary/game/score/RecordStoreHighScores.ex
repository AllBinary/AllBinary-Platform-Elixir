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

defmodule RecordStoreHighScores do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: HighScores
  def jstatic_method?(:jm_getInstance, 6), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getRecordId), do: AbeClientInformationInterface
  def jparam_type(:jm_addHighScore), do: HighScore
  def jparam_type(:jm_isBestScore), do: HighScore
  def jparam_type(_), do: nil

def jstatic_CLASS_LOCK_OBJECT(), do: JR.static_get(__MODULE__, :CLASS_LOCK_OBJECT, fn -> nil end)
  def jstatic_set_CLASS_LOCK_OBJECT(value), do: JR.static_put(__MODULE__, :CLASS_LOCK_OBJECT, value)
def jstatic_hashTable(), do: JR.static_get(__MODULE__, :hashTable, fn -> nil end)
  def jstatic_set_hashTable(value), do: JR.static_put(__MODULE__, :hashTable, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :CLASS_LOCK_OBJECT, fn -> jstatic_set_CLASS_LOCK_OBJECT(SynchObject.jnew()) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :hashTable, fn -> jstatic_set_hashTable(JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, [])) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :lockObject, nil)
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :platformRecordIdUtil, nil)
    JR.put(this, :tsUtil, nil)
    JR.put(this, :RECORD_ID, nil)
    JR.put(this, :MAXHIGHSCORES, 0)
    JR.put(this, :gameInfo, nil)
    JR.put(this, :abeClientInformation, nil)
    JR.put(this, :recordComparatorInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :lockObject, SynchObject.jnew())
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :platformRecordIdUtil, PlatformRecordIdUtil.jm_getInstance())
        JR.rput(this, :tsUtil, TsUtil.jm_getInstance())
        JR.rput(this, :RECORD_ID, "_HS")
        JR.put(this, :MAXHIGHSCORES, 100)
        
        
        
    nil
  end


  def jnew(p_abeClientInformation, p_gameInfo, p_name, p_heading, p_columnTwoHeading, p_recordComparatorInterface) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_heading) or is_nil(p_heading)) and (is_binary(p_columnTwoHeading) or is_nil(p_columnTwoHeading)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_abeClientInformation, p_gameInfo, p_name, p_heading, p_columnTwoHeading, p_recordComparatorInterface)
    this
  end

  def jinit(this, p_abeClientInformation, p_gameInfo, p_name, p_heading, p_columnTwoHeading, p_recordComparatorInterface) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_heading) or is_nil(p_heading)) and (is_binary(p_columnTwoHeading) or is_nil(p_columnTwoHeading)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        HighScores.jinit(this, p_name, p_heading, p_columnTwoHeading)
        RecordStoreHighScores.jinitfields(this)
        JR.rput(this, :abeClientInformation, p_abeClientInformation)
        JR.rput(this, :gameInfo, p_gameInfo)
        JR.rput(this, :recordComparatorInterface, p_recordComparatorInterface)
        __MODULE__.jm_load(this)
    end)
  end


  def jm_getInstance(p_abeClientInformation, p_gameInfo, p_highScoreName, p_heading, p_columnTwoHeading, p_recordComparatorInterface) when (is_binary(p_highScoreName) or is_nil(p_highScoreName)) and (is_binary(p_heading) or is_nil(p_heading)) and (is_binary(p_columnTwoHeading) or is_nil(p_columnTwoHeading)) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        JR.synchronized(RecordStoreHighScores.jstatic_CLASS_LOCK_OBJECT(), fn ->
            l_highScoresCanBeNull = JR.call(RecordStoreHighScores.jstatic_hashTable(), :jm_get, [p_highScoreName])
            if (l_highScoresCanBeNull == nil) do
                l_highScores = RecordStoreHighScores.jnew(p_abeClientInformation, p_gameInfo, p_highScoreName, p_heading, p_columnTwoHeading, p_recordComparatorInterface)
                JR.call(RecordStoreHighScores.jstatic_hashTable(), :jm_put, [JR.call(l_highScores, :jm_getName, []), l_highScores])
                throw({:jreturn, l_highScores})
            end
            throw({:jreturn, l_highScoresCanBeNull})
        end)
    end)
  end

  def jm_getInstance(a1, a2, a3, a4, a5, a6), do: JR.scall(HighScores, :jm_getInstance, [a1, a2, a3, a4, a5, a6])


  def jm_getRecordId(this, p_abeClientInformation) do
    _ = this
    JR.call(JR.get(this, :platformRecordIdUtil), :jm_getRecordId, [p_abeClientInformation, JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :UNDERSCORE)]), :jm_append, [JR.call(this, :jm_getName, [])]), :jm_append, [JR.get(this, :RECORD_ID)]), :jm_toString, [])])
  end


  def jm_addHighScore(this, p_newHighScore) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.synchronized(JR.get(this, :lockObject), fn ->
            JR.lset(f, :recordStore, NullRecordStore.jstatic_NULL_RECORD_STORE())
            try do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Adding HighScore: "]), :jm_appendlong, [JR.call(p_newHighScore, :jm_getScore, [])]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :ADD)])
                if __MODULE__.jm_isTooManyHighScores(this) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Removing Lowest Score", this, JR.get(JR.get(this, :commonStrings), :ADD)])
                    __MODULE__.jm_removeLowestHighScore(this)
                end
                JR.lset(f, :recordStore, RecordStore.jm_openRecordStore(__MODULE__.jm_getRecordId(this, JR.get(this, :abeClientInformation)), true))
                l_highScoreBytes = JR.call(p_newHighScore, :jm_getAsBytes, [])
                l_recordId = JR.call(JR.lget(f, :recordStore), :jm_addRecord, [l_highScoreBytes, 0, JR.alength(l_highScoreBytes)])
                __MODULE__.jm_load(this)
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "RecordStoreException", RecordStoreException) ->
                            JR.lset(f, :e, jexception)
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :ADD), JR.lget(f, :e)])
                        JR.exception_is(jexception, "IOException", J.IOException) ->
                            JR.lset(f, :e, jexception)
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :ADD), JR.lget(f, :e)])
                        JR.exception_is(jexception, "Exception", J.Exception) ->
                            JR.lset(f, :e, jexception)
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :ADD), JR.lget(f, :e)])
                        true -> throw({:jexception, jexception})
                    end
            after
                try do
                    if (JR.lget(f, :recordStore) != nil) do
                        PreLogUtil.jm_put("Closing RecordStore", this, JR.get(JR.get(this, :commonStrings), :ADD))
                        JR.call(JR.lget(f, :recordStore), :jm_closeRecordStore, [])
                    end
                catch
                    jkind, jreason ->
                        jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                        cond do
                            JR.exception_is(jexception, "RecordStoreException", RecordStoreException) ->
                                JR.lset(f, :e, jexception)
                    JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :ADD), JR.lget(f, :e)])
                            true -> throw({:jexception, jexception})
                        end
                end
            end
        end)
    end)
  end


  def jm_removeLowestHighScore(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :recordStore, NullRecordStore.jstatic_NULL_RECORD_STORE())
        try do
            JR.lset(f, :recordStore, RecordStore.jm_openRecordStore(__MODULE__.jm_getRecordId(this, JR.get(this, :abeClientInformation)), true))
            l_recordEnum = JR.call(JR.lget(f, :recordStore), :jm_enumerateRecords, [NullRecordFilter.jstatic_NULL_RECORD_FILTER(), NullRecordComparator.jstatic_NULL_RECORD_COMPARATOR(), true])
            l_scoreComparator = (JR.get(this, :recordComparatorInterface))
            JR.lset(f, :bestHighScore, HighScore.jnew(-1, "none", GameInfo.jstatic_NONE(), JR.call(l_scoreComparator, :jm_getBestScore, [])))
            JR.lset(f, :recordAsBytes, nil)
            JR.lset(f, :byteArrayInputStream, nil)
            JR.lset(f, :inputStream, nil)
            JR.jwhile(fn -> JR.call(l_recordEnum, :jm_hasNextElement, []) end, fn ->
                l_id = JR.call(l_recordEnum, :jm_nextRecordId, [])
                JR.lset(f, :recordAsBytes, JR.call(JR.get(this, :tsUtil), :jm_getRecord, [JR.lget(f, :recordStore), l_id]))
                if (JR.lget(f, :recordAsBytes) != nil) do
                    JR.lset(f, :byteArrayInputStream, ByteArrayInputStream.jnew(JR.lget(f, :recordAsBytes)))
                    JR.lset(f, :inputStream, DataInputStream.jnew(JR.lget(f, :byteArrayInputStream)))
                    l_name = JR.call(JR.lget(f, :inputStream), :jm_readUTF, [])
                    l_nextScore = JR.call(JR.lget(f, :inputStream), :jm_readLong, [])
                    l_nextCurrentHighScore = HighScore.jnew(l_id, l_name, GameInfo.jstatic_NONE(), l_nextScore)
                    if (JR.call(JR.get(this, :recordComparatorInterface), :jm_compare, [JR.call(l_nextCurrentHighScore, :jm_getAsBytes, []), JR.call(JR.lget(f, :bestHighScore), :jm_getAsBytes, [])]) == RecordComparator.jstatic_FOLLOWS()) do
                        JR.lset(f, :bestHighScore, l_nextCurrentHighScore)
                    end
                end
            end)
            if (JR.call(JR.lget(f, :bestHighScore), :jm_getId, []) != -1) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Removing Lowest HighScore: "]), :jm_appendlong, [JR.call(JR.lget(f, :bestHighScore), :jm_getScore, [])]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :LOAD)])
                JR.call(JR.lget(f, :recordStore), :jm_deleteRecord, [JR.call(JR.lget(f, :bestHighScore), :jm_getId, [])])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "RecordStoreException", RecordStoreException) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "removeLowestHighScore", JR.lget(f, :e)])
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "removeLowestHighScore", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        after
            try do
                if (JR.lget(f, :recordStore) != nil) do
                    PreLogUtil.jm_put("Closing RecordStore", this, "removeLowestHighScore")
                    JR.call(JR.lget(f, :recordStore), :jm_closeRecordStore, [])
                end
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "RecordStoreException", RecordStoreException) ->
                            JR.lset(f, :e, jexception)
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "removeLowestHighScore", JR.lget(f, :e)])
                        true -> throw({:jexception, jexception})
                    end
            end
        end
    end)
  end


  def jm_load(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :recordStore, NullRecordStore.jstatic_NULL_RECORD_STORE())
        try do
            JR.lset(f, :recordStore, RecordStore.jm_openRecordStore(__MODULE__.jm_getRecordId(this, JR.get(this, :abeClientInformation)), true))
            JR.call(this, :jm_setList, [BasicArrayListD.jnew()])
            l_recordEnum = JR.call(JR.lget(f, :recordStore), :jm_enumerateRecords, [NullRecordFilter.jstatic_NULL_RECORD_FILTER(), NullRecordComparator.jstatic_NULL_RECORD_COMPARATOR(), true])
            JR.lset(f, :recordAsBytes, nil)
            JR.lset(f, :byteArrayInputStream, nil)
            JR.lset(f, :inputStream, nil)
            JR.jwhile(fn -> JR.call(l_recordEnum, :jm_hasNextElement, []) end, fn ->
                l_id = JR.call(l_recordEnum, :jm_nextRecordId, [])
                JR.lset(f, :recordAsBytes, JR.call(JR.get(this, :tsUtil), :jm_getRecord, [JR.lget(f, :recordStore), l_id]))
                if (JR.lget(f, :recordAsBytes) != nil) do
                    JR.lset(f, :byteArrayInputStream, ByteArrayInputStream.jnew(JR.lget(f, :recordAsBytes)))
                    JR.lset(f, :inputStream, DataInputStream.jnew(JR.lget(f, :byteArrayInputStream)))
                    try do
                        l_name = JR.call(JR.lget(f, :inputStream), :jm_readUTF, [])
                        l_score = JR.call(JR.lget(f, :inputStream), :jm_readLong, [])
                        l_newHighScore = HighScore.jnew(l_id, l_name, GameInfo.jstatic_NONE(), l_score)
                        l_list = JR.call(this, :jm_getList, [])
                        l_size = JR.call(l_list, :jm_size, [])
                        JR.lset(f, :lastIndex, l_size)
                        JR.lset(f, :index, 0)
                        JR.jfor(fn -> (JR.lget(f, :index) < l_size) end, fn -> JR.lpostinc(f, :index, 1, :int32) end, fn ->
                            l_highScore = JR.aget(JR.get(l_list, :objectArray), JR.lget(f, :index))
                            if (JR.call(JR.get(this, :recordComparatorInterface), :jm_compare, [JR.call(l_newHighScore, :jm_getAsBytes, []), JR.call(l_highScore, :jm_getAsBytes, [])]) == RecordComparator.jstatic_PRECEDES()) do
                                JR.lset(f, :lastIndex, JR.lget(f, :index))
                                throw(:jbreak)
                            end
                        end)
                        JR.call(l_list, :jm_addAt, [JR.lget(f, :lastIndex), l_newHighScore])
                    catch
                        jkind, jreason ->
                            jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                            cond do
                                JR.exception_is(jexception, "EOFException", J.EOFException) ->
                                    JR.lset(f, :e, jexception)
                        JR.call(JR.get(this, :logUtil), :jm_put, ["EOF", this, JR.get(JR.get(this, :commonStrings), :LOAD), JR.lget(f, :e)])
                        throw({:jexception, JR.lget(f, :e)})
                                true -> throw({:jexception, jexception})
                            end
                    end
                end
            end)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "RecordStoreNotFoundException", RecordStoreNotFoundException) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, ["No High Scores", this, JR.get(JR.get(this, :commonStrings), :LOAD), JR.lget(f, :e)])
                    JR.exception_is(jexception, "RecordStoreException", RecordStoreException) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :UNKNOWN), this, JR.get(JR.get(this, :commonStrings), :LOAD), JR.lget(f, :e)])
                    JR.exception_is(jexception, "IOException", J.IOException) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :UNKNOWN), this, JR.get(JR.get(this, :commonStrings), :LOAD), JR.lget(f, :e)])
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :UNKNOWN), this, JR.get(JR.get(this, :commonStrings), :LOAD), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        after
            try do
                if (JR.lget(f, :recordStore) != nil) do
                    PreLogUtil.jm_put("Closing RecordStore", this, JR.get(JR.get(this, :commonStrings), :LOAD))
                    JR.call(JR.lget(f, :recordStore), :jm_closeRecordStore, [])
                end
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "RecordStoreException", RecordStoreException) ->
                            JR.lset(f, :e, jexception)
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :LOAD), JR.lget(f, :e)])
                        true -> throw({:jexception, jexception})
                    end
            end
        end
    end)
  end


  def jm_isTooManyHighScores(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((JR.call(this, :jm_getList, []) != nil) && (JR.call(JR.call(this, :jm_getList, []), :jm_size, []) < JR.get(this, :MAXHIGHSCORES))) do
            throw({:jreturn, false})
        else
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["HighScores RecordStore Max Reached: "]), :jm_appendint, [JR.get(this, :MAXHIGHSCORES)]), :jm_toString, []), this, "isTooManyHighScores"])
            throw({:jreturn, true})
        end
    end)
  end


  def jm_isBestScore(this, p_newHighScore) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.synchronized(JR.get(this, :lockObject), fn ->
            try do
                if !__MODULE__.jm_isTooManyHighScores(this) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Slot Available for a High Score", this, "isBestScore"])
                    throw({:jreturn, true})
                else
                    l_list = JR.call(this, :jm_getList, [])
                    l_size = JR.call(l_list, :jm_size, [])
                    (jloop_n79502 = fn jloop_n79502, l_index ->
                      if (l_index < l_size) do
                        l_highScore = JR.aget(JR.get(l_list, :objectArray), l_index)
                        if (JR.call(JR.get(this, :recordComparatorInterface), :jm_compare, [JR.call(p_newHighScore, :jm_getAsBytes, []), JR.call(l_highScore, :jm_getAsBytes, [])]) == RecordComparator.jstatic_FOLLOWS()) do
                            JR.call(JR.get(this, :logUtil), :jm_putF, ["Obtained a High Score", this, "isBestScore"])
                            throw({:jreturn, true})
                        end
                        jloop_n79502.(jloop_n79502, JR.int32(l_index + 1))
                      end
                    end
                    jloop_n79502.(jloop_n79502, 0))
                end
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Not a High Score", this, "isBestScore"])
                throw({:jreturn, false})
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "Exception", J.Exception) ->
                            JR.lset(f, :e, jexception)
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :ADD), JR.lget(f, :e)])
                throw({:jexception, JR.lget(f, :e)})
                        true -> throw({:jexception, jexception})
                    end
            end
        end)
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.scall(HighScores, :jm_toString, [this])])
        l_list = JR.call(this, :jm_getList, [])
        l_size = JR.call(l_list, :jm_size, [])
        (jloop_n80263 = fn jloop_n80263, l_index ->
          if (l_index < l_size) do
            l_highScore = JR.aget(JR.get(l_list, :objectArray), l_index)
            JR.call(l_stringBuffer, :jm_append, [JR.call(l_highScore, :jm_getScoreString, [])])
            JR.call(l_stringBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :COMMA_SEP)])
            jloop_n80263.(jloop_n80263, JR.int32(l_index + 1))
          end
        end
        jloop_n80263.(jloop_n80263, 0))
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


