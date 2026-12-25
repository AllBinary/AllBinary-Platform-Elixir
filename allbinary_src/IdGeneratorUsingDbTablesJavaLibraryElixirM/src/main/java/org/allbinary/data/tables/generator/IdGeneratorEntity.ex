# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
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
# package org.allbinary.data.tables.generator

defmodule IdGeneratorEntity do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AbSqlBean
  def jinterfaces(), do: [IdGeneratorEntityInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_get), do: String
  def jparam_type(:jm_insert), do: BasicArrayList
  def jparam_type(:jm_delete), do: String
  def jparam_type(:jm_update), do: J.HashMap
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :tableName, nil)
    JR.put(this, :tableData, nil)
    JR.put(this, :NAME, nil)
    JR.put(this, :VALUE, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :tableName, "idgenerator")
        
        JR.rput(this, :NAME, "NAME")
        JR.rput(this, :VALUE, "VALUE")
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
        IdGeneratorEntity.jinitfields(this)
        JR.rput(this, :tableData, JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(JR.get(this, :sqlStrings), :CREATE_TABLE)]), :jm_append, [JR.get(this, :tableName)]), :jm_append, [JR.get(JR.get(this, :sqlStrings), :START)]), :jm_append, [JR.get(this, :NAME)]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [JR.get(this, :VALUE)]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)]), :jm_append, [JR.get(JR.get(this, :sqlStrings), :PRIMARY_KEY)]), :jm_append, [JR.get(this, :NAME)]), :jm_append, [JR.get(JR.get(this, :sqlStrings), :END)]), :jm_toString, []))
        JR.scall(AbSqlBean, :jm_setTableName, [this, JR.get(this, :tableName)])
    end)
  end


  def jm_get(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_keysAndValues = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_keysAndValues, :jm_put, [JR.get(this, :NAME), p_name])
        l_hashMap = JR.scall(AbSqlBean, :jm_getRow, [this, l_keysAndValues])
        if (JR.call((JR.call(l_hashMap, :jm_get, [JR.get(this, :NAME)])), :jm_compareTo, [p_name]) != 0) do
            throw({:jexception, JR.exception("Exception", "results do not match")})
        end
        l_value = JR.call(l_hashMap, :jm_get, [JR.get(this, :VALUE)])
        throw({:jreturn, JR.parse_integer(l_value, 10, 64)})
    end)
  end

  def jm_get(this, a1), do: JR.scall(AbSqlBean, :jm_get, [this, a1])


  def jm_insert(this, p_values) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.scall(AbSqlBean, :jm_insert, [this, p_values])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :SUCCESS), this, JR.get(this, :INSERT)])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, JR.get(this, :INSERT), JR.lget(f, :e)])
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
            JR.scall(AbSqlBean, :jm_deleteWhere, [this, JR.get(this, :NAME), p_value])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :SUCCESS), this, JR.get(JR.get(this, :commonStrings), :delete)])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, JR.get(JR.get(this, :commonStrings), :delete), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_delete(this, a1), do: JR.scall(AbSqlBean, :jm_delete, [this, a1])


  def jm_update(this, p_name, p_value) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_map = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_map, :jm_put, [JR.get(this, :NAME), p_name])
        JR.call(l_map, :jm_put, [JR.get(this, :VALUE), JR.call(p_value, :jm_toString, [])])
        JR.call(this, :jm_update, [l_map])
    end)
  end

  def jm_update(this, a1, a2), do: JR.scall(AbSqlBean, :jm_update, [this, a1, a2])


  def jm_update(this, p_hashMap) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(AbSqlBean, :jm_updateWhere, [this, JR.get(this, :NAME), JR.call(p_hashMap, :jm_get, [JR.get(this, :NAME)]), p_hashMap])
    end)
  end


  def jm_createTable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_returnStr = JR.scall(AbSqlBean, :jm_createTable, [this, JR.get(this, :tableData)])
        throw({:jreturn, l_returnStr})
    end)
  end


  def jm_dropTable(this) do
    _ = this
    JR.scall(AbSqlBean, :jm_dropTable, [this])
  end


  def jm_deleteWhere(this, p_key, p_value) when (is_binary(p_key) or is_nil(p_key)) and (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(AbSqlBean, :jm_deleteWhere, [this, p_key, p_value])
    end)
  end

  def jm_deleteWhere(this, a1, a2), do: JR.scall(AbSqlBean, :jm_deleteWhere, [this, a1, a2])
end


