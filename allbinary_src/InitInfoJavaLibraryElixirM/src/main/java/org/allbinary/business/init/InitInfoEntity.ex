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
# package org.allbinary.business.init

defmodule InitInfoEntity do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: InitSql
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :NAME, nil)
    JR.put(this, :NOTHING, nil)
    JR.put(this, :tableName, nil)
    JR.put(this, :tableData, nil)
    JR.put(this, :NOT_IN_DB, nil)
    JR.put(this, :METHOD_GET, nil)
    JR.put(this, :METHOD_IS, nil)
    JR.put(this, :METHOD_ADD, nil)
    JR.put(this, :CREATED_SUCCESS, nil)
    JR.put(this, :FAILED_TO_CREATE, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :NAME, "InitInfoEntity")
        JR.rput(this, :NOTHING, "NOTHING")
        JR.rput(this, :tableName, "initdata")
        
        JR.rput(this, :NOT_IN_DB, "Not In DB")
        JR.rput(this, :METHOD_GET, "get()")
        JR.rput(this, :METHOD_IS, "is()")
        JR.rput(this, :METHOD_ADD, "add()")
        JR.rput(this, :CREATED_SUCCESS, " Created Successfully")
        JR.rput(this, :FAILED_TO_CREATE, "Failed to create ")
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
        InitSql.jinit(this, UserDbInitInfo.jnew())
        InitInfoEntity.jinitfields(this)
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :CREATE_TABLE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :tableName)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :START)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :NOTHING)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(InitInfo.jm_getInstance(), :TESTING)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(InitInfo.jm_getInstance(), :TESTHTMLPATH)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(InitInfo.jm_getInstance(), :MAINPATH)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :PRIMARY_KEY)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :NOTHING)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :END)])
        JR.rput(this, :tableData, JR.call(l_stringBuffer, :jm_toString, []))
        JR.call(this, :jm_setTable, [JR.get(this, :tableName)])
    end)
  end


  def jm_get(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_keyAndValue = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
            JR.call(l_keyAndValue, :jm_put, [JR.get(this, :NOTHING), JR.get(this, :NOTHING)])
            l_hashMap = JR.implicit(this, __MODULE__, :jm_getRow, [l_keyAndValue])
            if (l_hashMap != nil) do
                JR.call(InitInfo.jm_getInstance(), :jm_set, [l_hashMap])
                throw({:jreturn, true})
            else
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PRELOADER)]) do
                    PreLogUtil.jm_put(JR.get(this, :NOT_IN_DB), JR.get(this, :NAME), JR.get(this, :METHOD_GET))
                end
                throw({:jreturn, false})
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PRELOADERERROR)]) do
                PreLogUtil.jm_putOE(JR.get(JR.get(this, :commonStrings), :EXCEPTION), JR.get(this, :NAME), JR.get(this, :METHOD_GET), JR.lget(f, :e))
            end
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_is(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_keyAndValue = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
            JR.call(l_keyAndValue, :jm_put, [JR.get(this, :NOTHING), JR.get(this, :NOTHING)])
            l_hashMap = JR.implicit(this, __MODULE__, :jm_getRow, [l_keyAndValue])
            if (l_hashMap != nil) do
                throw({:jreturn, true})
            else
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PRELOADER)]) do
                    PreLogUtil.jm_put(JR.get(this, :NOT_IN_DB), JR.get(this, :NAME), JR.get(this, :METHOD_IS))
                end
                throw({:jreturn, false})
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PRELOADERERROR)]) do
                PreLogUtil.jm_putOE(JR.get(JR.get(this, :commonStrings), :EXCEPTION), JR.get(this, :NAME), JR.get(this, :METHOD_IS), JR.lget(f, :e))
            end
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.implicit(this, __MODULE__, :jm_updateWhere, [JR.get(this, :NOTHING), JR.get(this, :NOTHING), JR.call(InitInfo.jm_getInstance(), :jm_toHashMap, [])])
    end)
  end


  def jm_add(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_values = BasicArrayListD.jnew()
            JR.call(l_values, :jm_add, [JR.get(this, :NOTHING)])
            JR.call(l_values, :jm_add, [JR.call(InitInfo.jm_getInstance(), :jm_getTesting, [])])
            JR.call(l_values, :jm_add, [JR.call(InitInfo.jm_getInstance(), :jm_getTestHtmlPath, [])])
            JR.call(l_values, :jm_add, [JR.call(InitInfo.jm_getInstance(), :jm_getMainPath, [])])
            JR.implicit(this, __MODULE__, :jm_insert, [l_values])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PRELOADERERROR)]) do
                PreLogUtil.jm_putOE(JR.get(JR.get(this, :commonStrings), :EXCEPTION), JR.get(this, :NAME), JR.get(this, :METHOD_ADD), JR.lget(f, :e))
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_createTable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.scall(InitSql, :jm_createTable, [this, JR.get(this, :tableData)]) do
            throw({:jreturn, JR.str(JR.get(this, :tableName)) <> JR.str(JR.get(this, :CREATED_SUCCESS))})
        else
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, [JR.get(this, :FAILED_TO_CREATE)])
            JR.call(l_stringBuffer, :jm_append, [JR.get(this, :tableData)])
            JR.call(l_stringBuffer, :jm_append, [JR.get(AbPathData.jm_getInstance(), :EXTENSION_SEP)])
            throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
        end
    end)
  end
end


