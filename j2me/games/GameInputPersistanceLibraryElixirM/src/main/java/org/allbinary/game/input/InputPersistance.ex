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
# package org.allbinary.game.input

#GameInputPersistanceLibrary
defmodule InputPersistance do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicPersitance
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_loadAll), do: AbeClientInformationInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :tsUtil, nil)
    JR.put(this, :hashtableUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :tsUtil, TsUtil.jm_getInstance())
        JR.rput(this, :hashtableUtil, HashtableUtil.jm_getInstance())
    nil
  end


  def jnew(p_name) when (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name)
    this
  end

  def jinit(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicPersitance.jinit(this, p_name)
        InputPersistance.jinitfields(this)
    end)
  end


  def jm_loadAll(this, p_abeClientInformation) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :recordStore, NullRecordStore.jstatic_NULL_RECORD_STORE())
        try do
            JR.lset(f, :recordStore, RecordStore.jm_openRecordStore(JR.call(this, :jm_getRecordId, [p_abeClientInformation]), true))
            l_recordEnum = JR.call(JR.lget(f, :recordStore), :jm_enumerateRecords, [NullRecordFilter.jstatic_NULL_RECORD_FILTER(), NullRecordComparator.jstatic_NULL_RECORD_COMPARATOR(), true])
            JR.lset(f, :gameActionInputId, 0)
            JR.lset(f, :inputId, 0)
            JR.lset(f, :gameActionInput, nil)
            JR.lset(f, :input, nil)
            JR.lset(f, :hashtable, nil)
            l_gameKeyFactory = GameKeyMappingFactory.jm_getInstance()
            l_stringBuffer = StringMaker.jnew()
            l_inputFactory = InputFactory.jm_getInstance()
            l_smallIntegerSingletonFactory = SmallIntegerSingletonFactory.jm_getInstance()
            l_stdUtil = StdUtil.jm_getInstance()
            JR.lset(f, :recordAsBytes, nil)
            JR.lset(f, :byteArrayInputStream, nil)
            JR.lset(f, :inputStream, nil)
            JR.jwhile(fn -> JR.call(l_recordEnum, :jm_hasNextElement, []) end, fn ->
                l_id = JR.call(l_recordEnum, :jm_nextRecordId, [])
                JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :persistanceStrings), :LOADING_ID)]), :jm_appendint, [l_id]), :jm_toString, []), this, JR.get(JR.get(this, :persistanceStrings), :LOAD_ALL)])
                JR.lset(f, :recordAsBytes, JR.call(JR.get(this, :tsUtil), :jm_getRecord, [JR.lget(f, :recordStore), l_id]))
                if (JR.lget(f, :recordAsBytes) != nil) do
                    JR.lset(f, :byteArrayInputStream, ByteArrayInputStream.jnew(JR.lget(f, :recordAsBytes)))
                    JR.lset(f, :inputStream, DataInputStream.jnew(JR.lget(f, :byteArrayInputStream)))
                    JR.lset(f, :hashtable, JR.call(l_stdUtil, :jm_createHashtable, []))
                    JR.lset(f, :value, 0)
                    JR.jwhile(fn -> (JR.call(JR.lget(f, :inputStream), :jm_available, []) > 0) end, fn ->
                        l_gameActionInputIdAsString = JR.call(JR.lget(f, :inputStream), :jm_readUTF, [])
                        JR.lset(f, :value, JR.parse_integer(l_gameActionInputIdAsString, 10, 32))
                        JR.lset(f, :gameActionInputId, JR.lget(f, :value))
                        JR.call(JR.lget(f, :inputStream), :jm_readUTF, [])
                        JR.lset(f, :value, JR.parse_integer(JR.call(JR.lget(f, :inputStream), :jm_readUTF, []), 10, 32))
                        JR.lset(f, :inputId, JR.lget(f, :value))
                        JR.lset(f, :gameActionInput, JR.call(l_gameKeyFactory, :jm_getGameKey, [JR.int32(JR.lget(f, :gameActionInputId))]))
                        JR.lset(f, :input, JR.call(l_inputFactory, :jm_getInstanceById, [JR.int32(JR.lget(f, :inputId))]))
                        if ((JR.lget(f, :input) == JR.get(l_inputFactory, :NO_INPUT)) || (JR.lget(f, :gameActionInput) == nil)) do
                            JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
                            if (JR.lget(f, :input) == JR.get(l_inputFactory, :NO_INPUT)) do
                                JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :persistanceStrings), :ERROR_LOADING_ID)])
                                JR.call(l_stringBuffer, :jm_appendlong, [JR.lget(f, :inputId)])
                                JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :persistanceStrings), :GAME_ACTION_INPUT)])
                                JR.call(l_stringBuffer, :jm_appendlong, [JR.lget(f, :gameActionInputId)])
                                PreLogUtil.jm_put(JR.call(l_stringBuffer, :jm_toString, []), this, JR.get(JR.get(this, :persistanceStrings), :LOAD_ALL))
                            end
                            if (JR.lget(f, :gameActionInput) == nil) do
                                JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
                                JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :persistanceStrings), :ERROR_LOADING)])
                                JR.call(l_stringBuffer, :jm_appendlong, [JR.lget(f, :gameActionInputId)])
                                JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :persistanceStrings), :ID)])
                                JR.call(l_stringBuffer, :jm_appendlong, [JR.lget(f, :inputId)])
                                PreLogUtil.jm_put(JR.call(l_stringBuffer, :jm_toString, []), this, JR.get(JR.get(this, :persistanceStrings), :LOAD_ALL))
                            end
                        else
                            nil
                        end
                        JR.call(JR.lget(f, :hashtable), :jm_put, [JR.lget(f, :input), JR.lget(f, :gameActionInput)])
                    end)
                    JR.call(JR.get(this, :valueList), :jm_add, [JR.lget(f, :hashtable)])
                    JR.call(JR.get(this, :idList), :jm_add, [JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [l_id])])
                else
                    nil
                end
            end)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        after
            if (JR.lget(f, :recordStore) != nil) do
                PreLogUtil.jm_put(JR.get(JR.get(this, :persistanceStrings), :CLOSING_RECORDSTORE), this, JR.get(JR.get(this, :persistanceStrings), :LOAD_ALL))
                JR.call(JR.lget(f, :recordStore), :jm_closeRecordStore, [])
            end
        end
    end)
  end


  def jm_save(this, p_abeClientInformation, p_hashtable) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :recordStore, NullRecordStore.jstatic_NULL_RECORD_STORE())
        try do
            l_stringBuffer = StringMaker.jnew()
            PreLogUtil.jm_put(JR.call(JR.call(JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :persistanceStrings), :SAVING)]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [p_hashtable])]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :SAVE))
            JR.lset(f, :recordStore, RecordStore.jm_openRecordStore(JR.call(this, :jm_getRecordId, [p_abeClientInformation]), true))
            l_byteArrayOutputStream = J.ByteArrayOutputStream.jnew()
            l_outputStream = DataOutputStream.jnew(l_byteArrayOutputStream)
            JR.lset(f, :gameActionInput, nil)
            JR.lset(f, :list, nil)
            JR.lset(f, :input, nil)
            JR.lset(f, :savedGameBytes, nil)
            l_commonSeps = CommonSeps.jm_getInstance()
            l_smallIntegerSingletonFactory = SmallIntegerSingletonFactory.jm_getInstance()
            l_inputObjectArray = JR.call(JR.get(this, :hashtableUtil), :jm_getKeysAsArray, [p_hashtable])
            l_size = JR.alength(l_inputObjectArray)
            (jloop_n76287 = fn jloop_n76287, l_index ->
              if (l_index < l_size) do
                JR.lset(f, :gameActionInput, JR.aget(l_inputObjectArray, l_index))
                JR.lset(f, :list, JR.call(p_hashtable, :jm_get, [JR.aget(l_inputObjectArray, l_index)]))
                (jloop_n76424 = fn jloop_n76424, l_index2 ->
                  if (l_index2 < JR.call(JR.lget(f, :list), :jm_size, [])) do
                    l_gameActionInputIdAsString = JR.call(JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [JR.call(JR.lget(f, :gameActionInput), :jm_getId, [])]), :jm_toString, [])
                    JR.call(l_outputStream, :jm_writeUTF, [l_gameActionInputIdAsString])
                    JR.call(l_outputStream, :jm_writeUTF, [JR.get(l_commonSeps, :EQUALS)])
                    JR.lset(f, :input, JR.aget(JR.get(JR.lget(f, :list), :objectArray), l_index2))
                    l_inputIdAsString = JR.call(JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [JR.call(JR.lget(f, :input), :jm_getId, [])]), :jm_toString, [])
                    JR.call(l_outputStream, :jm_writeUTF, [l_inputIdAsString])
                    jloop_n76424.(jloop_n76424, JR.int32(l_index2 + 1))
                  end
                end
                jloop_n76424.(jloop_n76424, 0))
                jloop_n76287.(jloop_n76287, JR.int32(l_index + 1))
              end
            end
            jloop_n76287.(jloop_n76287, 0))
            JR.lset(f, :savedGameBytes, JR.call(l_byteArrayOutputStream, :jm_toByteArray, []))
            JR.call(JR.lget(f, :recordStore), :jm_addRecord, [JR.lget(f, :savedGameBytes), 0, JR.alength(JR.lget(f, :savedGameBytes))])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        after
            if (JR.lget(f, :recordStore) != nil) do
                PreLogUtil.jm_put(JR.get(JR.get(this, :persistanceStrings), :CLOSING_RECORDSTORE), this, JR.get(JR.get(this, :commonStrings), :SAVE))
                JR.call(JR.lget(f, :recordStore), :jm_closeRecordStore, [])
            end
        end
    end)
  end
end


