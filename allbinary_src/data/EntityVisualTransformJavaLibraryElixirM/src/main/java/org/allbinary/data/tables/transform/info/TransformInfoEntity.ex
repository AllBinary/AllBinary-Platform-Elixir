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
# package org.allbinary.data.tables.transform.info

defmodule TransformInfoEntity do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AbSqlBean
  def jinterfaces(), do: [TransformInfoEntityInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_insert), do: BasicArrayList
  def jparam_type(:jm_delete), do: String
  def jparam_type(:jm_getObjectConfigs), do: String
  def jparam_type(:jm_getNames), do: String
  def jparam_type(:jm_update), do: J.HashMap
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :tableName, nil)
    JR.put(this, :abeClientInformation, nil)
    JR.put(this, :transformInfoFactoryInterface, nil)
    JR.put(this, :transformInfoObjectConfigAndManipulatorFactoryInterface, nil)
    JR.put(this, :transformInfoObjectConfigGeneratorFactoryInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :tableName, "transforminfo")
        JR.rput(this, :abeClientInformation, ServiceClientInformationInterfaceFactory.jm_getInstance())
        
        
        
    nil
  end


  def jnew(p_transformInfoObjectConfigGeneratorFactoryInterface, p_transformInfoObjectConfigAndManipulatorFactoryInterface, p_transformInfoFactoryInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_transformInfoObjectConfigGeneratorFactoryInterface, p_transformInfoObjectConfigAndManipulatorFactoryInterface, p_transformInfoFactoryInterface)
    this
  end

  def jinit(this, p_transformInfoObjectConfigGeneratorFactoryInterface, p_transformInfoObjectConfigAndManipulatorFactoryInterface, p_transformInfoFactoryInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AbSqlBean.jinit(this, UserDbInitInfo.jnew())
        TransformInfoEntity.jinitfields(this)
        JR.call(this, :jm_setTableName, [JR.get(this, :tableName)])
        JR.rput(this, :transformInfoObjectConfigGeneratorFactoryInterface, p_transformInfoObjectConfigGeneratorFactoryInterface)
        JR.rput(this, :transformInfoObjectConfigAndManipulatorFactoryInterface, p_transformInfoObjectConfigAndManipulatorFactoryInterface)
        JR.rput(this, :transformInfoFactoryInterface, p_transformInfoFactoryInterface)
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
            JR.scall(AbSqlBean, :jm_deleteWhere, [this, JR.get(TransformInfoData.jm_getInstance(), :NAME), p_value])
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


  def jm_get(this, p_name, p_propertiesHashMap, p_pageContext) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_transformInfoData = TransformInfoData.jm_getInstance()
        l_keysAndValues = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_keysAndValues, :jm_put, [JR.get(l_transformInfoData, :NAME), p_name])
        l_hashMap = JR.scall(AbSqlBean, :jm_getRow, [this, l_keysAndValues])
        if (l_hashMap != nil) do
            l_anyType = JR.call(l_hashMap, :jm_get, [JR.get(l_transformInfoData, :OBJECTCONFIG)])
            if (l_anyType != nil) do
                JR.lset(f, :string, l_anyType)
                JR.call(l_hashMap, :jm_put, [JR.get(l_transformInfoData, :OBJECTCONFIG), JR.new_string(Encoder.jm_decode(JR.lget(f, :string)))])
            end
            l_objectData = JR.call(l_hashMap, :jm_get, [JR.get(l_transformInfoData, :DATA)])
            if (l_objectData != nil) do
                JR.lset(f, :string, l_objectData)
                JR.call(l_hashMap, :jm_put, [JR.get(l_transformInfoData, :DATA), JR.new_string(Encoder.jm_decode(JR.lget(f, :string)))])
            end
            throw({:jreturn, JR.call(JR.get(this, :transformInfoFactoryInterface), :jm_getInstance, [l_hashMap, p_propertiesHashMap, p_pageContext])})
        else
            throw({:jreturn, nil})
        end
    end)
  end

  def jm_get(this, a1, a2, a3), do: JR.scall(AbSqlBean, :jm_get, [this, a1, a2, a3])


  def jm_getObjectConfigs(this, p_storeName) when (is_binary(p_storeName) or is_nil(p_storeName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_objectConfigVector = BasicArrayListD.jnew()
        l_objectConfigColumnVector = JR.call(this, :jm_getColumnWhere, [JR.get(TransformInfoData.jm_getInstance(), :OBJECTCONFIG), JR.get(StoreFrontData.jm_getInstance(), :NAME), p_storeName])
        l_size = JR.call(l_objectConfigColumnVector, :jm_size, [])
        (jloop_n77018 = fn jloop_n77018, l_i ->
          if (l_i < l_size) do
            JR.lset(f, :objectConfigString, JR.call(l_objectConfigColumnVector, :jm_get, [l_i]))
            JR.lset(f, :objectConfigString, JR.new_string(Encoder.jm_decode(JR.lget(f, :objectConfigString))))
            JR.call(l_objectConfigVector, :jm_add, [JR.call(JR.get(this, :transformInfoObjectConfigAndManipulatorFactoryInterface), :jm_getInstance, [JR.get(this, :abeClientInformation), this, DomDocumentHelper.jm_create(JR.lget(f, :objectConfigString))])])
            jloop_n77018.(jloop_n77018, JR.int32(l_i + 1))
          end
        end
        jloop_n77018.(jloop_n77018, 0))
        throw({:jreturn, l_objectConfigVector})
    end)
  end

  def jm_getObjectConfigs(this, a1), do: JR.scall(AbSqlBean, :jm_getObjectConfigs, [this, a1])


  def jm_getNames(this, p_storeName) when (is_binary(p_storeName) or is_nil(p_storeName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_viewNameVector = BasicArrayListD.jnew()
        l_columnVector = JR.call(this, :jm_getColumnWhere, [JR.get(TransformInfoData.jm_getInstance(), :NAME), JR.get(StoreFrontData.jm_getInstance(), :NAME), p_storeName])
        l_size = JR.call(l_columnVector, :jm_size, [])
        (jloop_n77567 = fn jloop_n77567, l_i ->
          if (l_i < l_size) do
            l_viewNameString = JR.call(l_columnVector, :jm_get, [l_i])
            JR.call(l_viewNameVector, :jm_add, [l_viewNameString])
            jloop_n77567.(jloop_n77567, JR.int32(l_i + 1))
          end
        end
        jloop_n77567.(jloop_n77567, 0))
        throw({:jreturn, l_viewNameVector})
    end)
  end

  def jm_getNames(this, a1), do: JR.scall(AbSqlBean, :jm_getNames, [this, a1])


  def jm_createTableStatement(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_transformInfoData = TransformInfoData.jm_getInstance()
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :CREATE_TABLE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :tableName)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :START)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_transformInfoData, :NAME)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(StoreFrontData.jm_getInstance(), :NAME)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_transformInfoData, :OBJECTFILENAME)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_transformInfoData, :OBJECT)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :BLOB_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_transformInfoData, :OBJECTCONFIGFILENAME)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_transformInfoData, :OBJECTCONFIG)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :BLOB_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_transformInfoData, :TEMPLATEFILENAME)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_transformInfoData, :TEMPLATE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :BLOB_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_transformInfoData, :DATAFILENAME)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_transformInfoData, :DATA)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :BLOB_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(EntryData.jm_getInstance(), :LASTMODIFIED)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(EntryData.jm_getInstance(), :TIMECREATED)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :PRIMARY_KEY)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_transformInfoData, :NAME)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :END)])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_createTable(this) do
    _ = this
    JR.scall(AbSqlBean, :jm_createTable, [this, __MODULE__.jm_createTableStatement(this)])
  end


  def jm_update(this, p_updatedValues) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(AbSqlBean, :jm_updateWhere, [this, JR.get(TransformInfoData.jm_getInstance(), :NAME), JR.call(p_updatedValues, :jm_get, [JR.get(TransformInfoData.jm_getInstance(), :NAME)]), p_updatedValues])
    end)
  end


  def jm_dropTable(this) do
    _ = this
    JR.scall(AbSqlBean, :jm_dropTable, [this])
  end
end


