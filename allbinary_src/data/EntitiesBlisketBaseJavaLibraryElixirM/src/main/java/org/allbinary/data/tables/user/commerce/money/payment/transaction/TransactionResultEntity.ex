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
# package org.allbinary.data.tables.user.commerce.money.payment.transaction

defmodule TransactionResultEntity do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AbSqlBean
  def jinterfaces(), do: [TransactionResultEntityInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getTransactionResultInterface), do: String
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
        JR.rput(this, :tableName, "vresults")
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
        TransactionResultEntity.jinitfields(this)
        JR.call(this, :jm_setTableName, [JR.get(this, :tableName)])
    end)
  end


  def jm_remove(this, p_userName, p_orderNumber) when (is_binary(p_userName) or is_nil(p_userName)) and (is_binary(p_orderNumber) or is_nil(p_orderNumber)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_whereHashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
            JR.call(l_whereHashMap, :jm_put, [OrderData.jstatic_ID(), p_orderNumber])
            JR.call(l_whereHashMap, :jm_put, [UserData.jstatic_USERNAME(), p_userName])
            JR.scall(AbSqlBean, :jm_deleteWhere, [this, l_whereHashMap])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :SUCCESS), this, "remove"])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, "remove", JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_remove(this, a1, a2), do: JR.scall(AbSqlBean, :jm_remove, [this, a1, a2])


  def jm_add(this, p_userName, p_orderNumber, p_transactionResultInterface) when (is_binary(p_userName) or is_nil(p_userName)) and (is_binary(p_orderNumber) or is_nil(p_orderNumber)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_values = BasicArrayListD.jnew()
            JR.call(l_values, :jm_add, [p_orderNumber])
            JR.call(l_values, :jm_add, [p_userName])
            JR.call(l_values, :jm_addAllList, [JR.call(p_transactionResultInterface, :jm_getValues, [])])
            l_calendar = J.Calendar.jm_getInstance()
            l_time = JR.call(JR.call(l_calendar, :jm_getTimeInMillis, []), :jm_toString, [])
            JR.call(l_values, :jm_add, [l_time])
            JR.call(l_values, :jm_add, [l_time])
            JR.scall(AbSqlBean, :jm_insert, [this, l_values])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :SUCCESS), this, "add"])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, "add", JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_add(this, a1, a2, a3), do: JR.scall(AbSqlBean, :jm_add, [this, a1, a2, a3])


  def jm_getTransactionResultInterface(this, p_orderNumber) when (is_binary(p_orderNumber) or is_nil(p_orderNumber)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.lset(f, :resultHashMap, JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, []))
            l_updateKeyAndValue = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
            JR.call(l_updateKeyAndValue, :jm_put, [OrderData.jstatic_ID(), p_orderNumber])
            JR.lset(f, :resultHashMap, JR.scall(AbSqlBean, :jm_getRow, [this, l_updateKeyAndValue]))
            if (JR.lget(f, :resultHashMap) != nil) do
                l_transactionResult = TransactionResult.jnew(JR.lget(f, :resultHashMap))
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :SUCCESS), this, "getTransactionResultInterface"])
                end
                throw({:jreturn, l_transactionResult})
            else
                throw({:jreturn, nil})
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, "getTransactionResultInterface", JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_getTransactionResultInterface(this, a1), do: JR.scall(AbSqlBean, :jm_getTransactionResultInterface, [this, a1])


  def jm_createTableStatement(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_paymentTransactionKeysFactory = PaymentTransactionKeysFactory.jm_getInstance()
        l_stringBuffer = StringMaker.jnew()
        JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :CREATE_TABLE)]), :jm_append, [JR.get(this, :tableName)]), :jm_append, [JR.get(JR.get(this, :sqlStrings), :START)]), :jm_append, [OrderData.jstatic_ID()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [UserData.jstatic_USERNAME()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(JR.call(JR.call(JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(l_paymentTransactionKeysFactory, :RESULT), :jm_toString, [])]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_INT_NOT_NULL)]), :jm_append, [JR.call(JR.get(l_paymentTransactionKeysFactory, :PNREF), :jm_toString, [])]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :TWELVE_CHAR_COLUMN_NOT_NULL)])
        JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(l_paymentTransactionKeysFactory, :RESPMSG), :jm_toString, [])]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :BLOB_NOT_NULL)]), :jm_append, [JR.call(JR.get(l_paymentTransactionKeysFactory, :AUTHCODE), :jm_toString, [])]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :SIX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [JR.call(JR.get(l_paymentTransactionKeysFactory, :AVSADDR), :jm_toString, [])]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :ONE_CHAR_COLUMN_NOT_NULL)])
        JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(l_paymentTransactionKeysFactory, :AVSZIP), :jm_toString, [])]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :ONE_CHAR_COLUMN_NOT_NULL)]), :jm_append, [JR.call(JR.get(l_paymentTransactionKeysFactory, :ORIGRESULT), :jm_toString, [])]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [JR.call(JR.get(l_paymentTransactionKeysFactory, :STATUS), :jm_toString, [])]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(l_paymentTransactionKeysFactory, :FRAUDCODE), :jm_toString, [])]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :TWO_INT_NOT_NULL)])
        JR.call(JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(l_paymentTransactionKeysFactory, :FRAUDMSG), :jm_toString, [])]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_INT_NOT_NULL)])
        JR.call(JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(l_paymentTransactionKeysFactory, :ERRCODE), :jm_toString, [])]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_INT_NOT_NULL)])
        JR.call(JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(l_paymentTransactionKeysFactory, :SCORE), :jm_toString, [])]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :THREE_INT_NOT_NULL)])
        JR.call(JR.call(JR.call(JR.call(JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(l_paymentTransactionKeysFactory, :REASON1), :jm_toString, [])]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :FOUR_INT_NOT_NULL)]), :jm_append, [JR.call(JR.get(l_paymentTransactionKeysFactory, :REASON2), :jm_toString, [])]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :FOUR_INT_NOT_NULL)]), :jm_append, [JR.call(JR.get(l_paymentTransactionKeysFactory, :REASON3), :jm_toString, [])])
        JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :FOUR_INT_NOT_NULL)]), :jm_append, [JR.call(JR.get(l_paymentTransactionKeysFactory, :EXCEPTION1), :jm_toString, [])]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :FOUR_INT_NOT_NULL)]), :jm_append, [JR.call(JR.get(l_paymentTransactionKeysFactory, :EXCEPTION2), :jm_toString, [])]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :FOUR_INT_NOT_NULL)]), :jm_append, [JR.call(JR.get(l_paymentTransactionKeysFactory, :EXCEPTION3), :jm_toString, [])]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :FOUR_INT_NOT_NULL)]), :jm_append, [JR.call(JR.get(l_paymentTransactionKeysFactory, :EXCEPTION4), :jm_toString, [])]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :FOUR_INT_NOT_NULL)]), :jm_append, [JR.call(JR.get(l_paymentTransactionKeysFactory, :EXCEPTION5), :jm_toString, [])]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :FOUR_INT_NOT_NULL)]), :jm_append, [JR.call(JR.get(l_paymentTransactionKeysFactory, :EXCEPTION6), :jm_toString, [])]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :FOUR_INT_NOT_NULL)]), :jm_append, [JR.call(JR.get(l_paymentTransactionKeysFactory, :EXCEPTION7), :jm_toString, [])]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :FOUR_INT_NOT_NULL)]), :jm_append, [JR.get(EntryData.jm_getInstance(), :LASTMODIFIED)]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)]), :jm_append, [JR.get(EntryData.jm_getInstance(), :TIMECREATED)]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)]), :jm_append, [JR.get(JR.get(this, :sqlStrings), :PRIMARY_KEY)]), :jm_append, [OrderData.jstatic_ID()]), :jm_append, [JR.get(JR.get(this, :sqlStrings), :END)])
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


