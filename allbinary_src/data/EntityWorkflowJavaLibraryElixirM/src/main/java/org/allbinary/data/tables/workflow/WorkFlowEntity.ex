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
# package org.allbinary.data.tables.workflow

defmodule WorkFlowEntity do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AbSqlBean
  def jinterfaces(), do: [WorkFlowEntityInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_insert), do: BasicArrayList
  def jparam_type(:jm_get), do: String
  def jparam_type(:jm_update), do: J.HashMap
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :abeClientInformation, nil)
    JR.put(this, :tableName, nil)
    JR.put(this, :METHOD_GET, nil)
    JR.put(this, :METHOD_UPDATE, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :abeClientInformation, ServiceClientInformationInterfaceFactory.jm_getInstance())
        JR.rput(this, :tableName, "workflows")
        JR.rput(this, :METHOD_GET, "get()")
        JR.rput(this, :METHOD_UPDATE, "update")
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
        WorkFlowEntity.jinitfields(this)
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


  def jm_delete(this, p_name, p_storeName) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_storeName) or is_nil(p_storeName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_keysAndValues = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
            JR.call(l_keysAndValues, :jm_put, [JR.get(WorkFlowData.jm_getInstance(), :NAME), p_name])
            JR.call(l_keysAndValues, :jm_put, [JR.get(StoreFrontData.jm_getInstance(), :NAME), p_storeName])
            JR.scall(AbSqlBean, :jm_deleteWhere, [this, l_keysAndValues])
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

  def jm_delete(this, a1, a2), do: JR.scall(AbSqlBean, :jm_delete, [this, a1, a2])


  def jm_get(this, p_name, p_storeName) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_storeName) or is_nil(p_storeName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_keysAndValues = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
            JR.call(l_keysAndValues, :jm_put, [JR.get(WorkFlowData.jm_getInstance(), :NAME), p_name])
            JR.call(l_keysAndValues, :jm_put, [JR.get(StoreFrontData.jm_getInstance(), :NAME), p_storeName])
            l_hashMap = JR.scall(AbSqlBean, :jm_getRow, [this, l_keysAndValues])
            throw({:jreturn, JR.call(DbWorkFlowFactory.jm_getInstance(), :jm_getInstance, [JR.get(this, :abeClientInformation), l_hashMap])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "LicensingException", LicensingException) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, JR.get(this, :METHOD_GET), JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, JR.get(this, :METHOD_GET), JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_get(this, a1, a2), do: JR.scall(AbSqlBean, :jm_get, [this, a1, a2])


  def jm_get(this, p_storeName) when (is_binary(p_storeName) or is_nil(p_storeName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_workFlowsVector = BasicArrayListD.jnew()
            l_keysAndValues = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
            JR.call(l_keysAndValues, :jm_put, [JR.get(StoreFrontData.jm_getInstance(), :NAME), p_storeName])
            l_hashMapVector = JR.scall(AbSqlBean, :jm_getRows, [this, l_keysAndValues])
            l_size = JR.call(l_hashMapVector, :jm_size, [])
            (jloop_n76013 = fn jloop_n76013, l_i ->
              if (l_i < l_size) do
                l_workFlowHashMap = JR.call(l_hashMapVector, :jm_get, [l_i])
                if (l_workFlowHashMap != nil) do
                    JR.call(l_workFlowsVector, :jm_add, [JR.call(DbWorkFlowFactory.jm_getInstance(), :jm_getInstance, [JR.get(this, :abeClientInformation), l_workFlowHashMap])])
                end
                jloop_n76013.(jloop_n76013, JR.int32(l_i + 1))
              end
            end
            jloop_n76013.(jloop_n76013, 0))
            throw({:jreturn, l_workFlowsVector})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, JR.get(this, :METHOD_GET), JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_get(this, a1), do: JR.scall(AbSqlBean, :jm_get, [this, a1])


  def jm_update(this, p_updatedValues) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_wherekeysAndValues = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
            JR.call(l_wherekeysAndValues, :jm_put, [JR.get(WorkFlowData.jm_getInstance(), :NAME), JR.call(p_updatedValues, :jm_get, [JR.get(WorkFlowData.jm_getInstance(), :NAME)])])
            JR.call(l_wherekeysAndValues, :jm_put, [JR.get(StoreFrontData.jm_getInstance(), :NAME), JR.call(p_updatedValues, :jm_get, [JR.get(StoreFrontData.jm_getInstance(), :NAME)])])
            JR.scall(AbSqlBean, :jm_updateWhere, [this, l_wherekeysAndValues, p_updatedValues])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, JR.get(this, :METHOD_UPDATE), JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_createTableStatement(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_workFlowData = WorkFlowData.jm_getInstance()
        l_stringBuffer = StringMaker.jnew()
        JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :CREATE_TABLE)]), :jm_append, [JR.get(this, :tableName)]), :jm_append, [JR.get(JR.get(this, :sqlStrings), :START)]), :jm_append, [JR.get(l_workFlowData, :NAME)]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [JR.get(StoreFrontData.jm_getInstance(), :NAME)]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [DynamicObjectData.jstatic_NAME()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [JR.get(l_workFlowData, :DATA)]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :BLOB_NOT_NULL)]), :jm_append, [JR.get(EntryData.jm_getInstance(), :TIMECREATED)]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)]), :jm_append, [JR.get(EntryData.jm_getInstance(), :LASTMODIFIED)]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)]), :jm_append, [JR.get(JR.get(this, :sqlStrings), :PRIMARY_KEY)]), :jm_append, [JR.get(l_workFlowData, :NAME)]), :jm_append, [JR.get(JR.get(this, :sqlStrings), :END)])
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


