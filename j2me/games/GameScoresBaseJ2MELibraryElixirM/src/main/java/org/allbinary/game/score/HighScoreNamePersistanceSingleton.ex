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

defmodule HighScoreNamePersistanceSingleton do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getRecordId), do: AbeClientInformationInterface
  def jparam_type(_), do: nil

def jstatic_SINGLETON(), do: JR.static_get(__MODULE__, :SINGLETON, fn -> nil end)
  def jstatic_set_SINGLETON(value), do: JR.static_put(__MODULE__, :SINGLETON, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SINGLETON, fn -> jstatic_set_SINGLETON(HighScoreNamePersistanceSingleton.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :tsUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :platformRecordIdUtil, nil)
    JR.put(this, :RECORD_ID, nil)
    JR.put(this, :name, nil)
    JR.put(this, :nameBasicArrayList, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :tsUtil, TsUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :platformRecordIdUtil, PlatformRecordIdUtil.jm_getInstance())
        JR.rput(this, :RECORD_ID, "_SN")
        JR.rput(this, :name, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.rput(this, :nameBasicArrayList, BasicArrayListD.jnew())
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


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    HighScoreNamePersistanceSingleton.jstatic_SINGLETON()
  end


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :name, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
    end)
  end


  def jm_deleteAll(this, p_abeClientInformation, p_gameInfo) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_size = JR.call(JR.get(this, :nameBasicArrayList), :jm_size, [])
        (jloop_n72852 = fn jloop_n72852, l_index ->
          if (l_index < l_size) do
            l_integer = JR.aget(JR.get(JR.get(this, :nameBasicArrayList), :objectArray), l_index)
            JR.call(this, :jm_delete, [p_abeClientInformation, p_gameInfo, JR.call(l_integer, :jm_intValue, [])])
            jloop_n72852.(jloop_n72852, JR.int32(l_index + 1))
          end
        end
        jloop_n72852.(jloop_n72852, 0))
        JR.call(this, :jm_clear, [])
    end)
  end


  def jm_getRecordId(this, p_abeClientInformation) do
    _ = this
    JR.call(JR.get(this, :platformRecordIdUtil), :jm_getRecordId, [p_abeClientInformation, JR.get(this, :RECORD_ID)])
  end


  def jm_delete(this, p_abeClientInformation, p_gameInfo, p_deleteId) when is_integer(p_deleteId) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :recordStore, NullRecordStore.jstatic_NULL_RECORD_STORE())
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Deleting: "]), :jm_appendint, [p_deleteId]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :delete)])
            JR.lset(f, :recordStore, RecordStore.jm_openRecordStore(__MODULE__.jm_getRecordId(this, p_abeClientInformation), true))
            JR.call(JR.lget(f, :recordStore), :jm_deleteRecord, [p_deleteId])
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
                PreLogUtil.jm_put("Closing RecordStore", this, JR.get(JR.get(this, :commonStrings), :delete))
                JR.call(JR.lget(f, :recordStore), :jm_closeRecordStore, [])
            end
        end
    end)
  end


  def jm_getIds(this) do
    _ = this
    JR.get(this, :nameBasicArrayList)
  end


  def jm_load(this, p_abeClientInformation, p_gameInfo) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :recordStore, NullRecordStore.jstatic_NULL_RECORD_STORE())
        try do
            if (JR.get(this, :name) == JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)) do
                l_LOADING_ID = "Loading id: "
                JR.lset(f, :recordStore, RecordStore.jm_openRecordStore(__MODULE__.jm_getRecordId(this, p_abeClientInformation), true))
                l_recordEnum = JR.call(JR.lget(f, :recordStore), :jm_enumerateRecords, [NullRecordFilter.jstatic_NULL_RECORD_FILTER(), NullRecordComparator.jstatic_NULL_RECORD_COMPARATOR(), true])
                l_smallIntegerSingletonFactory = SmallIntegerSingletonFactory.jm_getInstance()
                JR.lset(f, :recordAsBytes, nil)
                JR.lset(f, :byteArrayInputStream, nil)
                JR.lset(f, :inputStream, nil)
                JR.jwhile(fn -> JR.call(l_recordEnum, :jm_hasNextElement, []) end, fn ->
                    l_id = JR.call(l_recordEnum, :jm_nextRecordId, [])
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [l_LOADING_ID]), :jm_appendint, [l_id]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :LOAD)])
                    JR.lset(f, :recordAsBytes, JR.call(JR.get(this, :tsUtil), :jm_getRecord, [JR.lget(f, :recordStore), l_id]))
                    JR.lset(f, :byteArrayInputStream, ByteArrayInputStream.jnew(JR.lget(f, :recordAsBytes)))
                    JR.lset(f, :inputStream, DataInputStream.jnew(JR.lget(f, :byteArrayInputStream)))
                    JR.jwhile(fn -> (JR.call(JR.lget(f, :inputStream), :jm_available, []) > 0) end, fn ->
                        JR.rput(this, :name, JR.call(JR.lget(f, :inputStream), :jm_readUTF, []))
                    end)
                    JR.call(JR.get(this, :nameBasicArrayList), :jm_add, [JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [l_id])])
                end)
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(this, :jm_save, [p_abeClientInformation, p_gameInfo, JR.get(this, :name)])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)]), :jm_append, [JR.call(ExceptionUtil.jm_getInstance(), :jm_getStackTrace, [JR.lget(f, :e)])]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :LOAD)])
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
        throw({:jreturn, JR.get(this, :name)})
    end)
  end


  def jm_save(this, p_abeClientInformation, p_gameInfo, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :recordStore, NullRecordStore.jstatic_NULL_RECORD_STORE())
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Saving: "]), :jm_append, [p_name]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :SAVE)])
            JR.lset(f, :recordStore, RecordStore.jm_openRecordStore(__MODULE__.jm_getRecordId(this, p_abeClientInformation), true))
            l_byteArrayOutputStream = J.ByteArrayOutputStream.jnew()
            l_outputStream = DataOutputStream.jnew(l_byteArrayOutputStream)
            JR.call(l_outputStream, :jm_writeUTF, [p_name])
            l_savedGameBytes = JR.call(l_byteArrayOutputStream, :jm_toByteArray, [])
            JR.call(JR.lget(f, :recordStore), :jm_addRecord, [l_savedGameBytes, 0, JR.alength(l_savedGameBytes)])
            JR.rput(this, :name, p_name)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :SAVE), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        after
            try do
                if (JR.lget(f, :recordStore) != nil) do
                    PreLogUtil.jm_put("Closing RecordStore", this, JR.get(JR.get(this, :commonStrings), :SAVE))
                    JR.call(JR.lget(f, :recordStore), :jm_closeRecordStore, [])
                end
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "RecordStoreException", RecordStoreException) ->
                            JR.lset(f, :e, jexception)
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :SAVE), JR.lget(f, :e)])
                        true -> throw({:jexception, jexception})
                    end
            end
        end
    end)
  end
end


