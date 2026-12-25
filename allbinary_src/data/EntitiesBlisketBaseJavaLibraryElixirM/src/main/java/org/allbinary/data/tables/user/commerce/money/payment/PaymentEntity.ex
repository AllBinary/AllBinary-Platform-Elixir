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
# package org.allbinary.data.tables.user.commerce.money.payment

defmodule PaymentEntity do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AbSqlBean
  def jinterfaces(), do: [PaymentEntityInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getLastId), do: String
  def jparam_type(:jm_get), do: String
  def jparam_type(:jm_getDefault), do: String
  def jparam_type(:jm_insert), do: BasicArrayList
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
        JR.rput(this, :tableName, "payment")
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
        PaymentEntity.jinitfields(this)
        JR.call(this, :jm_setTableName, [JR.get(this, :tableName)])
    end)
  end


  def jm_getLastId(this, p_userName) when (is_binary(p_userName) or is_nil(p_userName)) do
    _ = this
    JR.scall(AbSqlBean, :jm_getLargestIntegerInColumnWhere, [this, PaymentData.jstatic_ID(), UserData.jstatic_USERNAME(), p_userName])
  end

  def jm_getLastId(this, a1), do: JR.scall(AbSqlBean, :jm_getLastId, [this, a1])


  def jm_setDefault(this, p_userName, p_index) when (is_binary(p_userName) or is_nil(p_userName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_updateKeyAndValue = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
            l_whereKeyAndValue = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
            JR.call(l_whereKeyAndValue, :jm_put, [UserData.jstatic_USERNAME(), p_userName])
            l_paymentInterface = JR.call(this, :jm_getDefault, [p_userName])
            if (l_paymentInterface != nil) do
                JR.call(l_updateKeyAndValue, :jm_put, [JR.get(EntryData.jm_getInstance(), :DEFAULT), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)])
                JR.call(l_whereKeyAndValue, :jm_put, [PaymentData.jstatic_ID(), JR.call(l_paymentInterface, :jm_getId, [])])
                JR.scall(AbSqlBean, :jm_updateWhere, [this, l_whereKeyAndValue, l_updateKeyAndValue])
            end
            JR.call(l_updateKeyAndValue, :jm_put, [JR.get(EntryData.jm_getInstance(), :DEFAULT), JR.get(EntryData.jm_getInstance(), :DEFAULT)])
            JR.call(l_whereKeyAndValue, :jm_put, [PaymentData.jstatic_ID(), JR.call(p_index, :jm_toString, [])])
            JR.scall(AbSqlBean, :jm_updateWhere, [this, l_whereKeyAndValue, l_updateKeyAndValue])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :SUCCESS), this, "setDefault"])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, "setDefault", JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_setDefault(this, a1, a2), do: JR.scall(AbSqlBean, :jm_setDefault, [this, a1, a2])


  def jm_get(this, p_userName) when (is_binary(p_userName) or is_nil(p_userName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_paymentVector = BasicArrayListD.jnew()
            l_keyAndValue = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
            JR.call(l_keyAndValue, :jm_put, [UserData.jstatic_USERNAME(), p_userName])
            l_paymentList = JR.scall(AbSqlBean, :jm_getRows, [this, l_keyAndValue])
            l_size = JR.call(l_paymentList, :jm_size, [])
            (jloop_n77126 = fn jloop_n77126, l_index ->
              if (l_index < l_size) do
                l_paymentHashMap = JR.call(l_paymentList, :jm_get, [l_index])
                l_payment = Payment.jnew(l_paymentHashMap)
                if (l_payment != nil) do
                    JR.call(l_paymentVector, :jm_add, [l_payment])
                end
                jloop_n77126.(jloop_n77126, JR.int32(l_index + 1))
              end
            end
            jloop_n77126.(jloop_n77126, 0))
            throw({:jreturn, l_paymentVector})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, JR.get(JR.get(this, :commonStrings), :GET), JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_get(this, a1), do: JR.scall(AbSqlBean, :jm_get, [this, a1])


  def jm_getDefault(this, p_userName) when (is_binary(p_userName) or is_nil(p_userName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.lset(f, :paymentHashMap, JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, []))
            l_updateKeyAndValue = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
            JR.call(l_updateKeyAndValue, :jm_put, [JR.get(EntryData.jm_getInstance(), :DEFAULT), JR.get(EntryData.jm_getInstance(), :DEFAULT)])
            JR.call(l_updateKeyAndValue, :jm_put, [UserData.jstatic_USERNAME(), p_userName])
            JR.lset(f, :paymentHashMap, JR.scall(AbSqlBean, :jm_getRow, [this, l_updateKeyAndValue]))
            if (JR.lget(f, :paymentHashMap) != nil) do
                l_payment = Payment.jnew(JR.lget(f, :paymentHashMap))
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :SUCCESS), this, "getDefault"])
                end
                throw({:jreturn, l_payment})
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
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, "getDefault", JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_getDefault(this, a1), do: JR.scall(AbSqlBean, :jm_getDefault, [this, a1])


  def jm_remove(this, p_userName, p_index) when (is_binary(p_userName) or is_nil(p_userName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_whereHashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
            JR.call(l_whereHashMap, :jm_put, [UserData.jstatic_USERNAME(), p_userName])
            JR.call(l_whereHashMap, :jm_put, [PaymentData.jstatic_ID(), JR.call(p_index, :jm_toString, [])])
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


  def jm_add(this, p_userName, p_paymentInterface) when (is_binary(p_userName) or is_nil(p_userName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_vector = BasicArrayListD.jnew()
            JR.call(l_vector, :jm_add, [JR.call(PaymentIdGenerator.jnew(), :jm_getNext, [])])
            JR.call(l_vector, :jm_add, [p_userName])
            JR.call(l_vector, :jm_add, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)])
            JR.call(l_vector, :jm_add, [JR.call(p_paymentInterface, :jm_getName, [])])
            JR.call(l_vector, :jm_add, [JR.call(p_paymentInterface, :jm_getType, [])])
            JR.call(l_vector, :jm_add, [JR.call(p_paymentInterface, :jm_getExpiration, [])])
            l_random = JR.call(J.Random.jnew(), :jm_nextInt, [SuperCrypt.jstatic_KEYMAX()])
            JR.call(l_vector, :jm_add, [JR.call(SuperCrypt.jnew(l_random), :jm_encrypt, [JR.call(p_paymentInterface, :jm_getNumber, [])])])
            JR.call(l_vector, :jm_add, [JR.call(l_random, :jm_toString, [])])
            l_calendar = J.Calendar.jm_getInstance()
            l_time = JR.new_string(JR.call(JR.call(l_calendar, :jm_getTimeInMillis, []), :jm_toString, []))
            JR.call(l_vector, :jm_add, [l_time])
            JR.scall(AbSqlBean, :jm_insert, [this, l_vector])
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

  def jm_add(this, a1, a2), do: JR.scall(AbSqlBean, :jm_add, [this, a1, a2])


  def jm_createTableStatement(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_entryData = EntryData.jm_getInstance()
        l_stringBuffer = StringMaker.jnew()
        JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :CREATE_TABLE)]), :jm_append, [JR.get(this, :tableName)]), :jm_append, [JR.get(JR.get(this, :sqlStrings), :START)]), :jm_append, [PaymentData.jstatic_ID()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL)]), :jm_append, [UserData.jstatic_USERNAME()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [JR.get(l_entryData, :DEFAULT)]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [PaymentData.jstatic_NAME()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [PaymentData.jstatic_TYPE()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [PaymentData.jstatic_EXPIRATION()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [PaymentData.jstatic_NUMBER()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [JR.get(l_entryData, :ENCRYPTION)]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)]), :jm_append, [JR.get(l_entryData, :TIMECREATED)]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)]), :jm_append, [JR.get(JR.get(this, :sqlStrings), :PRIMARY_KEY)]), :jm_append, [PaymentData.jstatic_ID()]), :jm_append, [JR.get(JR.get(this, :sqlStrings), :END)])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_createTable(this) do
    _ = this
    JR.scall(AbSqlBean, :jm_createTable, [this, __MODULE__.jm_createTableStatement(this)])
  end


  def jm_drop(this) do
    _ = this
    JR.scall(AbSqlBean, :jm_dropTable, [this])
  end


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


