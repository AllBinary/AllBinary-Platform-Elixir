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
# package org.allbinary.data.tables.user.commerce.inventory.item.options

defmodule BasicOptionItemsEntity do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AbSqlBean
  def jinterfaces(), do: [BasicOptionItemsEntityInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_insert), do: BasicArrayList
  def jparam_type(:jm_delete), do: String
  def jparam_type(:jm_update), do: J.HashMap
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :basicItemData, nil)
    JR.put(this, :tableName, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :basicItemData, BasicItemData.jm_getInstance())
        JR.rput(this, :tableName, "basicoptionitems")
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
        AbSqlBean.jinit(this, InventoryDbInitInfo.jnew())
        BasicOptionItemsEntity.jinitfields(this)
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
            JR.scall(AbSqlBean, :jm_deleteWhere, [this, JR.get(JR.get(this, :basicItemData), :ID), p_value])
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
        JR.call(JR.call(JR.call(JR.call(JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :CREATE_TABLE)]), :jm_append, [JR.get(this, :tableName)]), :jm_append, [JR.get(JR.get(this, :sqlStrings), :START)]), :jm_append, [JR.get(JR.get(this, :basicItemData), :ID)]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)])
        JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_stringBuffer, :jm_append, [BasicOptionItemData.jstatic_OPTION_ONE_TITLE()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [BasicOptionItemData.jstatic_DEFAULT_OPTION_ITEM()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)]), :jm_append, [BasicOptionItemData.jstatic_DEFAULT_OPTION_VALUE()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_stringBuffer, :jm_append, [BasicOptionItemData.jstatic_OPTION_ONE_ONE_ITEM()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)]), :jm_append, [BasicOptionItemData.jstatic_OPTION_ONE_ONE_VALUE()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [BasicOptionItemData.jstatic_OPTION_ONE_TWO_ITEM()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)]), :jm_append, [BasicOptionItemData.jstatic_OPTION_ONE_TWO_VALUE()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [BasicOptionItemData.jstatic_OPTION_ONE_THREE_ITEM()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)]), :jm_append, [BasicOptionItemData.jstatic_OPTION_ONE_THREE_VALUE()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [BasicOptionItemData.jstatic_OPTION_ONE_FOUR_ITEM()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)]), :jm_append, [BasicOptionItemData.jstatic_OPTION_ONE_FOUR_VALUE()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [BasicOptionItemData.jstatic_OPTION_ONE_FIVE_ITEM()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)]), :jm_append, [BasicOptionItemData.jstatic_OPTION_ONE_FIVE_VALUE()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [BasicOptionItemData.jstatic_OPTION_ONE_SIX_ITEM()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)]), :jm_append, [BasicOptionItemData.jstatic_OPTION_ONE_SIX_VALUE()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [BasicOptionItemData.jstatic_OPTION_ONE_SEVEN_ITEM()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)]), :jm_append, [BasicOptionItemData.jstatic_OPTION_ONE_SEVEN_VALUE()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [BasicOptionItemData.jstatic_OPTION_ONE_EIGHT_ITEM()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)]), :jm_append, [BasicOptionItemData.jstatic_OPTION_ONE_EIGHT_VALUE()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [BasicOptionItemData.jstatic_OPTION_ONE_NINE_ITEM()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)]), :jm_append, [BasicOptionItemData.jstatic_OPTION_ONE_NINE_VALUE()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [JR.get(EntryData.jm_getInstance(), :TIMECREATED)]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)]), :jm_append, [JR.get(EntryData.jm_getInstance(), :LASTMODIFIED)]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)]), :jm_append, [JR.get(JR.get(this, :sqlStrings), :PRIMARY_KEY)]), :jm_append, [JR.get(JR.get(this, :basicItemData), :ID)]), :jm_append, [JR.get(JR.get(this, :sqlStrings), :END)])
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
        JR.scall(AbSqlBean, :jm_updateWhere, [this, JR.get(JR.get(this, :basicItemData), :ID), JR.call(p_updatedValues, :jm_get, [JR.get(JR.get(this, :basicItemData), :ID)]), p_updatedValues])
    end)
  end


  def jm_dropTable(this) do
    _ = this
    JR.scall(AbSqlBean, :jm_dropTable, [this])
  end
end


