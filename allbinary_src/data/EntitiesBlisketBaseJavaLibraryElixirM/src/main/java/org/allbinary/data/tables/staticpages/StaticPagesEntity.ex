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
# package org.allbinary.data.tables.staticpages

defmodule StaticPagesEntity do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AbSqlBean
  def jinterfaces(), do: [StaticPagesEntityInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_insert), do: BasicArrayList
  def jparam_type(:jm_delete), do: String
  def jparam_type(:jm_update), do: J.HashMap
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :basicItemData, nil)
    JR.put(this, :TABLENAME, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :basicItemData, BasicItemData.jm_getInstance())
        JR.rput(this, :TABLENAME, "staticpages")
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
        AbSqlBean.jinit(this, StaticPagesDbInitInfo.jnew())
        StaticPagesEntity.jinitfields(this)
        JR.call(this, :jm_setTableName, [JR.get(this, :TABLENAME)])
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


  def jm_getFile(this, p_store, p_keywords) when (is_binary(p_store) or is_nil(p_store)) and (is_binary(p_keywords) or is_nil(p_keywords)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_whereHashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_whereHashMap, :jm_put, [JR.get(StoreFrontData.jm_getInstance(), :NAME), p_store])
        JR.call(l_whereHashMap, :jm_put, [JR.get(JR.get(this, :basicItemData), :KEYWORDS), p_keywords])
        l_file = JR.scall(AbSqlBean, :jm_getField, [this, l_whereHashMap, SearchData.jstatic_PAGE()])
        throw({:jreturn, l_file})
    end)
  end

  def jm_getFile(this, a1, a2), do: JR.scall(AbSqlBean, :jm_getFile, [this, a1, a2])


  def jm_delete(this, p_keywords) when (is_binary(p_keywords) or is_nil(p_keywords)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(AbSqlBean, :jm_deleteWhere, [this, JR.get(JR.get(this, :basicItemData), :KEYWORDS), p_keywords])
    end)
  end

  def jm_delete(this, a1), do: JR.scall(AbSqlBean, :jm_delete, [this, a1])


  def jm_dropTable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_returnStr = JR.scall(AbSqlBean, :jm_dropTable, [this])
        throw({:jreturn, l_returnStr})
    end)
  end


  def jm_update(this, p_updatedValues) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(AbSqlBean, :jm_updateWhere, [this, JR.get(JR.get(this, :basicItemData), :KEYWORDS), JR.call(p_updatedValues, :jm_get, [JR.get(JR.get(this, :basicItemData), :KEYWORDS)]), p_updatedValues])
    end)
  end


  def jm_createTableStatement(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :CREATE_TABLE)]), :jm_append, [JR.get(this, :TABLENAME)]), :jm_append, [JR.get(JR.get(this, :sqlStrings), :START)]), :jm_append, [JR.get(StoreFrontData.jm_getInstance(), :NAME)]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :SIXTY_CHAR_COLUMN_NOT_NULL)]), :jm_append, [JR.get(JR.get(this, :basicItemData), :KEYWORDS)]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [SearchData.jstatic_PAGE()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [JR.get(JR.get(this, :sqlStrings), :PRIMARY_KEY)]), :jm_append, [JR.get(StoreFrontData.jm_getInstance(), :NAME)]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :COMMA_SEP)]), :jm_append, [JR.get(JR.get(this, :basicItemData), :KEYWORDS)]), :jm_append, [JR.get(JR.get(this, :sqlStrings), :END)])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_createTable(this) do
    _ = this
    JR.scall(AbSqlBean, :jm_createTable, [this, __MODULE__.jm_createTableStatement(this)])
  end
end


