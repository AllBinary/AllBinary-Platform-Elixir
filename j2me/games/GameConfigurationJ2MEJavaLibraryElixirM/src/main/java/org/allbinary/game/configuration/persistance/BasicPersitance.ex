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

defmodule BasicPersitance do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_deleteRecoreStore), do: AbeClientInformationInterface
  def jparam_type(:jm_deleteAll), do: AbeClientInformationInterface
  def jparam_type(:jm_getRecordId), do: AbeClientInformationInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :persistanceStrings, nil)
    JR.put(this, :platformRecordIdUtil, nil)
    JR.put(this, :recordId, nil)
    JR.put(this, :valueList, nil)
    JR.put(this, :idList, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :persistanceStrings, PersistanceStrings.jm_getInstance())
        JR.rput(this, :platformRecordIdUtil, PlatformRecordIdUtil.jm_getInstance())
        
        JR.rput(this, :valueList, BasicArrayListD.jnew())
        JR.rput(this, :idList, BasicArrayListD.jnew())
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
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :recordId, p_recordId)
    end)
  end


  def jm_deleteRecoreStore(this, p_abeClientInformation) do
    JR.method(fn ->
      _ = this
      _ = nil
        RecordStore.jm_deleteRecordStore(JR.call(this, :jm_getRecordId, [p_abeClientInformation]))
    end)
  end


  def jm_deleteAll(this, p_abeClientInformation) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_size = JR.call(JR.get(this, :idList), :jm_size, [])
        (jloop_n69600 = fn jloop_n69600, l_index ->
          if (l_index < l_size) do
            l_integer = JR.aget(JR.get(JR.get(this, :idList), :objectArray), l_index)
            JR.call(this, :jm_delete, [p_abeClientInformation, JR.call(l_integer, :jm_intValue, [])])
            jloop_n69600.(jloop_n69600, JR.int32(l_index + 1))
          end
        end
        jloop_n69600.(jloop_n69600, 0))
        JR.call(this, :jm_clear, [])
    end)
  end


  def jm_delete(this, p_abeClientInformation, p_deleteId) when is_integer(p_deleteId) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :recordStore, NullRecordStore.jstatic_NULL_RECORD_STORE())
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(JR.get(this, :persistanceStrings), :DELETING_WITH_ID)]), :jm_appendint, [p_deleteId]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :delete)])
            JR.lset(f, :recordStore, RecordStore.jm_openRecordStore(JR.call(this, :jm_getRecordId, [p_abeClientInformation]), true))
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
                PreLogUtil.jm_put(JR.get(JR.get(this, :persistanceStrings), :CLOSING_RECORDSTORE), this, JR.get(JR.get(this, :commonStrings), :delete))
                JR.call(JR.lget(f, :recordStore), :jm_closeRecordStore, [])
            end
        end
    end)
  end


  def jm_getRecordId(this, p_abeClientInformation) do
    _ = this
    JR.call(JR.get(this, :platformRecordIdUtil), :jm_getRecordId, [p_abeClientInformation, JR.get(this, :recordId)])
  end


  def jm_getList(this) do
    _ = this
    JR.get(this, :valueList)
  end


  def jm_getIds(this) do
    _ = this
    JR.get(this, :idList)
  end


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :valueList), :jm_clear, [])
        JR.call(JR.get(this, :idList), :jm_clear, [])
    end)
  end
end


