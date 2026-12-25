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
# package org.allbinary.data.tables.context.module.storefronts

defmodule StoreFrontsEntity do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AbSqlBean
  def jinterfaces(), do: [StoreFrontsEntityInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_insert), do: BasicArrayList
  def jparam_type(:jm_delete), do: String
  def jparam_type(:jm_getStoreFrontInterface), do: String
  def jparam_type(:jm_update), do: J.HashMap
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :tableName, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :tableName, "storefronts")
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
        AbSqlBean.jinit(this, UserDbInitInfo.jnew())
        StoreFrontsEntity.jinitfields(this)
        JR.call(this, :jm_setTableName, [JR.get(this, :tableName)])
    end)
  end


  def jm_insert(this, p_values) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.scall(AbSqlBean, :jm_insert, [this, p_values])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :SUCCESS), this, JR.get(this, :INSERT)])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, JR.get(this, :INSERT), JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_delete(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.scall(AbSqlBean, :jm_deleteWhere, [this, JR.get(StoreFrontData.jm_getInstance(), :NAME), p_value])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :SUCCESS), this, JR.get(JR.get(this, :commonStrings), :delete)])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, JR.get(JR.get(this, :commonStrings), :delete), JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_delete(this, a1), do: JR.scall(AbSqlBean, :jm_delete, [this, a1])


  def jm_getStoreFrontInterface(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_keysAndValues = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_keysAndValues, :jm_put, [JR.get(StoreFrontData.jm_getInstance(), :NAME), p_name])
        l_storeHashMap = JR.scall(AbSqlBean, :jm_getRow, [this, l_keysAndValues])
        if (l_storeHashMap != nil) do
            throw({:jreturn, StoreFront.jnew(l_storeHashMap)})
        else
            throw({:jreturn, StoreFront.jnew()})
        end
    end)
  end

  def jm_getStoreFrontInterface(this, a1), do: JR.scall(AbSqlBean, :jm_getStoreFrontInterface, [this, a1])


  def jm_getStoreFrontNames(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_storeFrontNames = JR.scall(AbSqlBean, :jm_getColumn, [this, JR.get(StoreFrontData.jm_getInstance(), :NAME)])
        throw({:jreturn, l_storeFrontNames})
    end)
  end


  def jm_update(this, p_updatedValues) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(AbSqlBean, :jm_updateWhere, [this, JR.get(StoreFrontData.jm_getInstance(), :NAME), JR.call(p_updatedValues, :jm_get, [JR.get(StoreFrontData.jm_getInstance(), :NAME)]), p_updatedValues])
    end)
  end


  def jm_createTableStatement(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_storeFrontData = StoreFrontData.jm_getInstance()
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :CREATE_TABLE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :tableName)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :START)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_storeFrontData, :NAME)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :SIXTY_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_storeFrontData, :HOMEHOSTNAME)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_storeFrontData, :HOMEHOSTNAMEPATH)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_storeFrontData, :HOSTNAME)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_storeFrontData, :HOSTNAMEPATH)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_storeFrontData, :TESTHOMEHOSTNAME)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_storeFrontData, :TESTHOMEHOSTNAMEPATH)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_storeFrontData, :TESTHOSTNAME)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_storeFrontData, :TESTHOSTNAMEPATH)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_storeFrontData, :IMAGEPATH)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_storeFrontData, :STATICPATH)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_storeFrontData, :CATEGORYPATH)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_storeFrontData, :INVENTORYCONTROL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_storeFrontData, :CONFIGURATION)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :BLOB_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_storeFrontData, :SUBSTORES)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_storeFrontData, :TAGLOCATION)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_storeFrontData, :PACKAGELOCATION)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_storeFrontData, :FTP)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_storeFrontData, :FTPPATH)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_storeFrontData, :FTPUSERNAME)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_storeFrontData, :FTPPASSWORD)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_storeFrontData, :TESTFTP)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_storeFrontData, :TESTFTPPATH)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_storeFrontData, :TESTFTPUSERNAME)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_storeFrontData, :TESTFTPPASSWORD)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(EntryData.jm_getInstance(), :TIMECREATED)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.call(EntryData.jm_getInstance(), :jm_getInstance, []), :LASTMODIFIED)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :PRIMARY_KEY)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_storeFrontData, :NAME)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :END)])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_createTable(this) do
    _ = this
    JR.scall(AbSqlBean, :jm_createTable, [this, __MODULE__.jm_createTableStatement(this)])
  end


  def jm_dropTable(this) do
    _ = this
    JR.scall(AbSqlBean, :jm_dropTable, [this])
  end
end


