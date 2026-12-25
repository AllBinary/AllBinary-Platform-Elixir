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
# package org.allbinary.data.tables.log

defmodule LogTableEntity do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AbSqlBean
  def jinterfaces(), do: [LogTableEntityInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_insert), do: BasicArrayList
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :tableName, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :tableName, "log")
    nil
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AbSqlBean.jinit(this, LogDbInitInfo.jnew())
        LogTableEntity.jinitfields(this)
        JR.call(this, :jm_setTableName, [JR.get(this, :tableName)])
    end)
  end


  def jm_createTableStatement(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_abeHttpRequestInfoData = AbeHttpRequestInfoData.jm_getInstance()
        l_stringBuffer = StringMaker.jnew()
        JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :CREATE_TABLE)]), :jm_append, [JR.get(this, :tableName)]), :jm_append, [JR.get(JR.get(this, :sqlStrings), :START)]), :jm_append, [JR.get(JR.get(this, :sqlStrings), :ID)]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [JR.get(l_abeHttpRequestInfoData, :HTTP_USER_AGENT)]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [JR.get(l_abeHttpRequestInfoData, :REMOTE_HOST)]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN)]), :jm_append, [JR.get(l_abeHttpRequestInfoData, :REMOTE_ADDRESS)]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [JR.get(l_abeHttpRequestInfoData, :REQUEST_FILE_PATH)]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [JR.get(l_abeHttpRequestInfoData, :REMOTE_PORT)]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_INT_UNSIGNED_NOT_NULL)]), :jm_append, [JR.get(EntryData.jm_getInstance(), :TIMECREATED)]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)]), :jm_append, [JR.get(JR.get(this, :sqlStrings), :PRIMARY_KEY)]), :jm_append, [JR.get(JR.get(this, :sqlStrings), :ID)]), :jm_append, [JR.get(JR.get(this, :sqlStrings), :END)])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_createTable(this) do
    _ = this
    JR.scall(AbSqlBean, :jm_createTable, [this, __MODULE__.jm_createTableStatement(this)])
  end


  def jm_deleteWhere(this, p_key, p_value) when (is_binary(p_key) or is_nil(p_key)) and (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(AbSqlBean, :jm_deleteWhere, [this, p_key, p_value])
    end)
  end

  def jm_deleteWhere(this, a1, a2), do: JR.scall(AbSqlBean, :jm_deleteWhere, [this, a1, a2])


  def jm_insert(this, p_values) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(AbSqlBean, :jm_insert, [this, p_values])
    end)
  end


  def jm_dropTable(this) do
    _ = this
    JR.scall(AbSqlBean, :jm_dropTable, [this])
  end
end


