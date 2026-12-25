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
# package org.allbinary.data.tables.category

defmodule CategoryEntity do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AbSqlBean
  def jinterfaces(), do: [CategoryEntityInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_delete), do: String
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
        JR.rput(this, :tableName, "categories")
    nil
  end


  def jnew(p_categoryFactoryInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_categoryFactoryInterface)
    this
  end

  def jinit(this, p_categoryFactoryInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AbSqlBean.jinit(this, InventoryDbInitInfo.jnew())
        CategoryEntity.jinitfields(this)
        JR.call(this, :jm_setTableName, [JR.get(this, :tableName)])
    end)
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
        AbSqlBean.jinit(this, InventoryDbInitInfo.jnew())
        CategoryEntity.jinitfields(this)
        JR.call(this, :jm_setTableName, [JR.get(this, :tableName)])
    end)
  end


  def jm_insert(this, p_category) do
    cond do
      JR.instance_of(p_category, Category) -> jm_insert__LCategory_2(this, p_category)
      true -> jm_insert__LBasicArrayList_2(this, p_category)
    end
  end

  # Java overload insert(BasicArrayList values) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_insert__LCategory_2(this, p_category) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_categoryVector = JR.call(p_category, :jm_toVector, [])
            l_values = BasicArrayListD.jnew()
            JR.call(l_values, :jm_add, [JR.call(l_categoryVector, :jm_get, [0])])
            JR.call(l_values, :jm_add, [JR.call(l_categoryVector, :jm_get, [1])])
            JR.scall(AbSqlBean, :jm_insert, [this, l_values])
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

  def jm_insert__LBasicArrayList_2(this, p_values) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(AbSqlBean, :jm_insert, [this, p_values])
    end)
  end


  def jm_delete(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.scall(AbSqlBean, :jm_deleteWhere, [this, JR.get(CategoryData.jm_getInstance(), :NAME), p_value])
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


  def jm_createTableStatement(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :CREATE_TABLE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :tableName)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :START)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(CategoryData.jm_getInstance(), :NAME)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(CategoryData.jm_getInstance(), :LEVEL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :PRIMARY_KEY)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(CategoryData.jm_getInstance(), :NAME)])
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
        JR.scall(AbSqlBean, :jm_updateWhere, [this, JR.get(CategoryData.jm_getInstance(), :NAME), JR.call(p_updatedValues, :jm_get, [JR.get(CategoryData.jm_getInstance(), :NAME)]), p_updatedValues])
    end)
  end


  def jm_dropTable(this) do
    _ = this
    JR.scall(AbSqlBean, :jm_dropTable, [this])
  end

end


