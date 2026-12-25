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
# package org.allbinary.game.configuration.persistance

defmodule KeyValuePersistance do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicPersitance
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_loadAll), do: AbeClientInformationInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :tsUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :tsUtil, TsUtil.jm_getInstance())
    nil
  end


  def jnew(p_recordId) when (is_binary(p_recordId) or is_nil(p_recordId)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_recordId)
    this
  end

  def jinit(this, p_recordId) when (is_binary(p_recordId) or is_nil(p_recordId)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicPersitance.jinit(this, p_recordId)
        KeyValuePersistance.jinitfields(this)
    end)
  end


  def jm_loadAll(this, p_abeClientInformation) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_loadAllSize, [p_abeClientInformation, 1])
    end)
  end


  def jm_loadAllSize(this, p_abeClientInformation, p_size) when is_integer(p_size) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :recordStore, NullRecordStore.jstatic_NULL_RECORD_STORE())
        try do
            JR.lset(f, :recordStore, RecordStore.jm_openRecordStore(JR.call(this, :jm_getRecordId, [p_abeClientInformation]), true))
            l_recordEnum = JR.call(JR.lget(f, :recordStore), :jm_enumerateRecords, [NullRecordFilter.jstatic_NULL_RECORD_FILTER(), NullRecordComparator.jstatic_NULL_RECORD_COMPARATOR(), true])
            JR.lset(f, :hashtable, nil)
            JR.lset(f, :name, nil)
            JR.lset(f, :value, nil)
            l_smallIntegerSingletonFactory = SmallIntegerSingletonFactory.jm_getInstance()
            l_stringBuffer = StringMaker.jnew()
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
                    JR.lset(f, :hashtable, ABHashtable.jnew())
                    (jloop_n73048 = fn jloop_n73048, l_index ->
                      if (l_index < p_size) do
                        JR.lset(f, :name, JR.call(JR.lget(f, :inputStream), :jm_readUTF, []))
                        JR.call(JR.lget(f, :inputStream), :jm_readUTF, [])
                        JR.lset(f, :value, JR.call(JR.lget(f, :inputStream), :jm_readUTF, []))
                        JR.call(JR.lget(f, :hashtable), :jm_put, [JR.lget(f, :name), JR.lget(f, :value)])
                        jloop_n73048.(jloop_n73048, JR.int32(l_index + 1))
                      end
                    end
                    jloop_n73048.(jloop_n73048, 0))
                    JR.call(JR.get(this, :valueList), :jm_add, [JR.lget(f, :hashtable)])
                    JR.call(JR.get(this, :idList), :jm_add, [JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [l_id])])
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

  def jm_loadAllSize(this, a1, a2), do: JR.scall(BasicPersitance, :jm_loadAllSize, [this, a1, a2])


  def jm_save(this, p_abeClientInformation, p_hashtable) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :recordStore, NullRecordStore.jstatic_NULL_RECORD_STORE())
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(JR.get(this, :persistanceStrings), :SAVING)]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [p_hashtable])]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :SAVE)])
            JR.lset(f, :recordStore, RecordStore.jm_openRecordStore(JR.call(this, :jm_getRecordId, [p_abeClientInformation]), true))
            l_byteArrayOutputStream = J.ByteArrayOutputStream.jnew()
            l_outputStream = DataOutputStream.jnew(l_byteArrayOutputStream)
            JR.lset(f, :value, nil)
            l_commonSeps = CommonSeps.jm_getInstance()
            l_objectArray = JR.call(HashtableUtil.jm_getInstance(), :jm_getKeysAsArray, [p_hashtable])
            JR.lset(f, :anyType, nil)
            l_size = JR.alength(l_objectArray)
            (jloop_n74180 = fn jloop_n74180, l_index ->
              if (l_index < l_size) do
                JR.call(l_outputStream, :jm_writeUTF, [JR.aget(l_objectArray, l_index)])
                JR.call(l_outputStream, :jm_writeUTF, [JR.get(l_commonSeps, :EQUALS)])
                JR.lset(f, :anyType, JR.aget(l_objectArray, l_index))
                JR.lset(f, :value, JR.call(p_hashtable, :jm_get, [JR.lget(f, :anyType)]))
                JR.call(l_outputStream, :jm_writeUTF, [JR.lget(f, :value)])
                jloop_n74180.(jloop_n74180, JR.int32(l_index + 1))
              end
            end
            jloop_n74180.(jloop_n74180, 0))
            l_tsUtil = TsUtil.jm_getInstance()
            l_savedGameBytes = JR.call(l_tsUtil, :jm_getByteArray, [JR.call(l_byteArrayOutputStream, :jm_toString, [])])
            JR.call(JR.lget(f, :recordStore), :jm_addRecord, [l_savedGameBytes, 0, JR.alength(l_savedGameBytes)])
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


  def jm_get(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashtable = JR.aget(JR.get(JR.get(this, :valueList), :objectArray), p_index)
        throw({:jreturn, l_hashtable})
    end)
  end

  def jm_get(this, a1), do: JR.scall(BasicPersitance, :jm_get, [this, a1])
end


