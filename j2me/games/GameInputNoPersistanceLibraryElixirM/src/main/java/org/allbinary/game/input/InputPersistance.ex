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

#GameInputNoPersistanceLibrary
defmodule InputPersistance do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicPersitance
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_loadAll), do: AbeClientInformationInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :hashtableUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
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
        l_recordStore = RecordStore.jm_openRecordStore(JR.call(this, :jm_getRecordId, [p_abeClientInformation]), true)
        l_recordEnum = JR.call(l_recordStore, :jm_enumerateRecords, [NullRecordFilter.jstatic_NULL_RECORD_FILTER(), NullRecordComparator.jstatic_NULL_RECORD_COMPARATOR(), true])
        JR.lset(f, :hashtable, nil)
        l_stringBuffer = StringMaker.jnew()
        l_smallIntegerSingletonFactory = SmallIntegerSingletonFactory.jm_getInstance()
        JR.lset(f, :id, 0)
        JR.jwhile(fn -> JR.call(l_recordEnum, :jm_hasNextElement, []) end, fn ->
            JR.lset(f, :id, JR.call(l_recordEnum, :jm_nextRecordId, []))
            JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :persistanceStrings), :LOADING_ID)]), :jm_appendint, [JR.lget(f, :id)]), :jm_toString, []), this, JR.get(JR.get(this, :persistanceStrings), :LOAD_ALL)])
            JR.lset(f, :hashtable, JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, []))
            JR.call(JR.get(this, :valueList), :jm_add, [JR.lget(f, :hashtable)])
            JR.call(JR.get(this, :idList), :jm_add, [JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [JR.lget(f, :id)])])
        end)
        JR.call(l_recordStore, :jm_closeRecordStore, [])
    end)
  end


  def jm_save(this, p_abeClientInformation, p_hashtable) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        PreLogUtil.jm_put(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(JR.get(this, :persistanceStrings), :NOT_SAVING)]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [p_hashtable])]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :SAVE))
        l_recordStore = RecordStore.jm_openRecordStore(JR.call(this, :jm_getRecordId, [p_abeClientInformation]), true)
        JR.lset(f, :gameActionInput, nil)
        JR.lset(f, :list, nil)
        JR.lset(f, :input, nil)
        l_inputObjectArray = JR.call(JR.get(this, :hashtableUtil), :jm_getKeysAsArray, [p_hashtable])
        l_size = JR.alength(l_inputObjectArray)
        (jloop_n71356 = fn jloop_n71356, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :gameActionInput, JR.aget(l_inputObjectArray, l_index))
            JR.lset(f, :list, JR.call(p_hashtable, :jm_get, [JR.aget(l_inputObjectArray, l_index)]))
            (jloop_n71481 = fn jloop_n71481, l_index2 ->
              if (l_index2 < JR.call(JR.lget(f, :list), :jm_size, [])) do
                JR.lset(f, :input, JR.call(JR.lget(f, :list), :jm_get, [l_index2]))
                jloop_n71481.(jloop_n71481, JR.int32(l_index2 + 1))
              end
            end
            jloop_n71481.(jloop_n71481, 0))
            jloop_n71356.(jloop_n71356, JR.int32(l_index + 1))
          end
        end
        jloop_n71356.(jloop_n71356, 0))
        JR.call(l_recordStore, :jm_closeRecordStore, [])
    end)
  end
end


