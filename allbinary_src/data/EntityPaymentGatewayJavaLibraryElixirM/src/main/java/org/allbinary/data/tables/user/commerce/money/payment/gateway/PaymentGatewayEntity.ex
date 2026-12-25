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
# package org.allbinary.data.tables.user.commerce.money.payment.gateway

defmodule PaymentGatewayEntity do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AbSqlBean
  def jinterfaces(), do: [PaymentGatewayEntityInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_add), do: PaymentGatewayInterface
  def jparam_type(:jm_update), do: PaymentGatewayInterface
  def jparam_type(:jm_findPaymentTypeVectorByStore), do: String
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
        JR.rput(this, :tableName, "paymentgateways")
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
        PaymentGatewayEntity.jinitfields(this)
        JR.call(this, :jm_setTableName, [JR.get(this, :tableName)])
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        end
    end)
  end


  def jm_add(this, p_paymentGatewayInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "add"])
            end
            l_vector = BasicArrayListD.jnew()
            JR.call(l_vector, :jm_add, [JR.call(PaymentGatewayIdGenerator.jnew(), :jm_getNext, [])])
            JR.call(l_vector, :jm_addAllList, [JR.call(PaymentGatewayEncryptedMapping.jnew(p_paymentGatewayInterface), :jm_toVector, [])])
            l_calendar = J.Calendar.jm_getInstance()
            l_time = JR.new_string(JR.call(JR.call(l_calendar, :jm_getTimeInMillis, []), :jm_toString, []))
            JR.call(l_vector, :jm_add, [l_time])
            JR.call(l_vector, :jm_add, [l_time])
            JR.scall(AbSqlBean, :jm_insert, [this, l_vector])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :END), this, "add"])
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


  def jm_update(this, p_paymentGatewayInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_calendar = J.Calendar.jm_getInstance()
            l_time = JR.new_string(JR.call(JR.call(l_calendar, :jm_getTimeInMillis, []), :jm_toString, []))
            JR.call(p_paymentGatewayInterface, :jm_setLastModified, [l_time])
            l_whereKeyValuePairs = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
            JR.call(l_whereKeyValuePairs, :jm_put, [JR.call(JR.get(StoreFrontData.jm_getInstance(), :NAME), :jm_toString, []), JR.call(p_paymentGatewayInterface, :jm_getStoreName, [])])
            JR.call(l_whereKeyValuePairs, :jm_put, [JR.call(PaymentGatewayData.jstatic_NAME(), :jm_toString, []), JR.call(p_paymentGatewayInterface, :jm_getName, [])])
            if (JR.call(l_whereKeyValuePairs, :jm_get, [JR.get(EntryData.jm_getInstance(), :TIMECREATED)]) != nil) do
                throw({:jexception, JR.exception("Exception", "Don't update TimeCreated for update")})
            end
            l_updateHashMap = JR.call(PaymentGatewayEncryptedMapping.jnew(p_paymentGatewayInterface), :jm_toHashMap, [])
            JR.scall(AbSqlBean, :jm_updateWhere, [this, l_whereKeyValuePairs, l_updateHashMap])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :SUCCESS), this, "update"])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, "update", JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getPaymentGatewayInterface(this, p_storeName, p_paymentType) when (is_binary(p_storeName) or is_nil(p_storeName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.lset(f, :paymentGatewayHashMap, JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, []))
            l_whereKeyAndValue = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
            JR.call(l_whereKeyAndValue, :jm_put, [JR.call(JR.get(StoreFrontData.jm_getInstance(), :NAME), :jm_toString, []), p_storeName])
            JR.call(l_whereKeyAndValue, :jm_put, [JR.call(PaymentGatewayData.jstatic_NAME(), :jm_toString, []), JR.call(p_paymentType, :jm_getName, [])])
            JR.lset(f, :paymentGatewayHashMap, JR.scall(AbSqlBean, :jm_getRow, [this, l_whereKeyAndValue]))
            if (JR.lget(f, :paymentGatewayHashMap) != nil) do
                l_userName = JR.call(JR.lget(f, :paymentGatewayHashMap), :jm_get, [JR.call(UserData.jstatic_USERNAME(), :jm_toString, [])])
                l_password = JR.call(JR.lget(f, :paymentGatewayHashMap), :jm_get, [JR.call(UserData.jstatic_PASSWORD(), :jm_toString, [])])
                l_special1 = JR.call(JR.lget(f, :paymentGatewayHashMap), :jm_get, [JR.call(PaymentGatewayData.jstatic_SPECIAL1(), :jm_toString, [])])
                l_special2 = JR.call(JR.lget(f, :paymentGatewayHashMap), :jm_get, [JR.call(PaymentGatewayData.jstatic_SPECIAL2(), :jm_toString, [])])
                l_special3 = JR.call(JR.lget(f, :paymentGatewayHashMap), :jm_get, [JR.call(PaymentGatewayData.jstatic_SPECIAL3(), :jm_toString, [])])
                l_special4 = JR.call(JR.lget(f, :paymentGatewayHashMap), :jm_get, [JR.call(PaymentGatewayData.jstatic_SPECIAL4(), :jm_toString, [])])
                l_special5 = JR.call(JR.lget(f, :paymentGatewayHashMap), :jm_get, [JR.call(PaymentGatewayData.jstatic_SPECIAL5(), :jm_toString, [])])
                l_special6 = JR.call(JR.lget(f, :paymentGatewayHashMap), :jm_get, [JR.call(PaymentGatewayData.jstatic_SPECIAL6(), :jm_toString, [])])
                l_special7 = JR.call(JR.lget(f, :paymentGatewayHashMap), :jm_get, [JR.call(PaymentGatewayData.jstatic_SPECIAL7(), :jm_toString, [])])
                l_special8 = JR.call(JR.lget(f, :paymentGatewayHashMap), :jm_get, [JR.call(PaymentGatewayData.jstatic_SPECIAL8(), :jm_toString, [])])
                l_special9 = JR.call(JR.lget(f, :paymentGatewayHashMap), :jm_get, [JR.call(PaymentGatewayData.jstatic_SPECIAL9(), :jm_toString, [])])
                l_superCrypt = SuperCrypt.jnew(PaymentGatewayData.jstatic_CRYPTNUM())
                JR.call(JR.lget(f, :paymentGatewayHashMap), :jm_put, [JR.call(UserData.jstatic_USERNAME(), :jm_toString, []), JR.call(l_superCrypt, :jm_decrypt, [l_userName])])
                JR.call(JR.lget(f, :paymentGatewayHashMap), :jm_put, [JR.call(UserData.jstatic_PASSWORD(), :jm_toString, []), JR.call(l_superCrypt, :jm_decrypt, [l_password])])
                JR.call(JR.lget(f, :paymentGatewayHashMap), :jm_put, [JR.call(PaymentGatewayData.jstatic_SPECIAL1(), :jm_toString, []), JR.call(l_superCrypt, :jm_decrypt, [l_special1])])
                JR.call(JR.lget(f, :paymentGatewayHashMap), :jm_put, [JR.call(PaymentGatewayData.jstatic_SPECIAL2(), :jm_toString, []), JR.call(l_superCrypt, :jm_decrypt, [l_special2])])
                JR.call(JR.lget(f, :paymentGatewayHashMap), :jm_put, [JR.call(PaymentGatewayData.jstatic_SPECIAL3(), :jm_toString, []), JR.call(l_superCrypt, :jm_decrypt, [l_special3])])
                JR.call(JR.lget(f, :paymentGatewayHashMap), :jm_put, [JR.call(PaymentGatewayData.jstatic_SPECIAL4(), :jm_toString, []), JR.call(l_superCrypt, :jm_decrypt, [l_special4])])
                JR.call(JR.lget(f, :paymentGatewayHashMap), :jm_put, [JR.call(PaymentGatewayData.jstatic_SPECIAL5(), :jm_toString, []), JR.call(l_superCrypt, :jm_decrypt, [l_special5])])
                JR.call(JR.lget(f, :paymentGatewayHashMap), :jm_put, [JR.call(PaymentGatewayData.jstatic_SPECIAL6(), :jm_toString, []), JR.call(l_superCrypt, :jm_decrypt, [l_special6])])
                JR.call(JR.lget(f, :paymentGatewayHashMap), :jm_put, [JR.call(PaymentGatewayData.jstatic_SPECIAL7(), :jm_toString, []), JR.call(l_superCrypt, :jm_decrypt, [l_special7])])
                JR.call(JR.lget(f, :paymentGatewayHashMap), :jm_put, [JR.call(PaymentGatewayData.jstatic_SPECIAL8(), :jm_toString, []), JR.call(l_superCrypt, :jm_decrypt, [l_special8])])
                JR.call(JR.lget(f, :paymentGatewayHashMap), :jm_put, [JR.call(PaymentGatewayData.jstatic_SPECIAL9(), :jm_toString, []), JR.call(l_superCrypt, :jm_decrypt, [l_special9])])
                l_paymentGatewayInterface = JR.call(PaymentGatewayInterfaceFactory.jnew(), :jm_getInstance, [JR.lget(f, :paymentGatewayHashMap)])
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :SUCCESS), this, "getPaymentGatewayInterface()"])
                end
                throw({:jreturn, l_paymentGatewayInterface})
            else
                throw({:jreturn, JR.call(PaymentGatewayInterfaceFactory.jnew(), :jm_getInstance, [p_paymentType])})
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Command Failed for paymentType: " <> JR.str(JR.call(p_paymentType, :jm_getName, [])), this, "getPaymentGatewayInterface", JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_getPaymentGatewayInterface(this, a1, a2), do: JR.scall(AbSqlBean, :jm_getPaymentGatewayInterface, [this, a1, a2])


  def jm_findPaymentTypeVectorByStore(this, p_storeName) when (is_binary(p_storeName) or is_nil(p_storeName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.lset(f, :paymentGatewayNameVector, BasicArrayListD.jnew())
            JR.lset(f, :paymentGatewayNameVector, JR.scall(AbSqlBean, :jm_getColumnWhere, [this, JR.call(PaymentGatewayData.jstatic_NAME(), :jm_toString, []), JR.call(JR.get(StoreFrontData.jm_getInstance(), :NAME), :jm_toString, []), p_storeName]))
            if (JR.lget(f, :paymentGatewayNameVector) != nil) do
                l_paymentGatewayVector = BasicArrayListD.jnew()
                l_size = JR.call(JR.lget(f, :paymentGatewayNameVector), :jm_size, [])
                (jloop_n80783 = fn jloop_n80783, l_i ->
                  if (l_i < l_size) do
                    l_paymentTypeString = JR.call(JR.lget(f, :paymentGatewayNameVector), :jm_get, [l_i])
                    l_paymentType = JR.call(BasicPaymentTypeUtil.jm_getInstance(), :jm_get, [l_paymentTypeString])
                    JR.call(l_paymentGatewayVector, :jm_add, [l_paymentType])
                    jloop_n80783.(jloop_n80783, JR.int32(l_i + 1))
                  end
                end
                jloop_n80783.(jloop_n80783, 0))
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :SUCCESS), this, "findPaymentTypeVectorByStore()"])
                end
                throw({:jreturn, l_paymentGatewayVector})
            else
                throw({:jreturn, BasicArrayListD.jnew()})
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, "findPaymentTypeVectorByStore", JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_findPaymentTypeVectorByStore(this, a1), do: JR.scall(AbSqlBean, :jm_findPaymentTypeVectorByStore, [this, a1])


  def jm_remove(this, p_storeName, p_paymentType) when (is_binary(p_storeName) or is_nil(p_storeName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_whereHashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
            JR.call(l_whereHashMap, :jm_put, [JR.call(JR.get(StoreFrontData.jm_getInstance(), :NAME), :jm_toString, []), p_storeName])
            JR.call(l_whereHashMap, :jm_put, [JR.call(PaymentGatewayData.jstatic_NAME(), :jm_toString, []), JR.call(p_paymentType, :jm_getName, [])])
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


  def jm_createTableStatement(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :CREATE_TABLE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :tableName)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :START)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(PaymentGatewayData.jstatic_ID(), :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(EntryData.jm_getInstance(), :ENABLE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(StoreFrontData.jm_getInstance(), :NAME)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(PaymentGatewayData.jstatic_NAME(), :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [PaymentData.jstatic_METHOD()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(PaymentGatewayData.jstatic_MODE(), :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(PaymentGatewayData.jstatic_TESTPROTOCOL(), :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(PaymentGatewayData.jstatic_TESTSERVER(), :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(PaymentGatewayData.jstatic_TESTPORT(), :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(PaymentGatewayData.jstatic_TESTPATH(), :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(PaymentGatewayData.jstatic_SERVERPROTOCOL(), :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(PaymentGatewayData.jstatic_SERVER(), :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(PaymentGatewayData.jstatic_SERVERPORT(), :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(PaymentGatewayData.jstatic_SERVERPATH(), :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [UserData.jstatic_USERNAME()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [UserData.jstatic_PASSWORD()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(PaymentGatewayData.jstatic_TIMEOUT(), :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(PaymentGatewayData.jstatic_PROXYPROTOCOL(), :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(PaymentGatewayData.jstatic_PROXYSERVER(), :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(PaymentGatewayData.jstatic_PROXYPORT(), :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(PaymentGatewayData.jstatic_PROXYPATH(), :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(PaymentGatewayData.jstatic_PROXYUSERNAME(), :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(PaymentGatewayData.jstatic_PROXYPASSWORD(), :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(PaymentGatewayData.jstatic_PROXYTIMEOUT(), :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(PaymentGatewayData.jstatic_SPECIAL1(), :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(PaymentGatewayData.jstatic_SPECIAL2(), :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(PaymentGatewayData.jstatic_SPECIAL3(), :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(PaymentGatewayData.jstatic_SPECIAL4(), :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(PaymentGatewayData.jstatic_SPECIAL5(), :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(PaymentGatewayData.jstatic_SPECIAL6(), :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(PaymentGatewayData.jstatic_SPECIAL7(), :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(PaymentGatewayData.jstatic_SPECIAL8(), :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(PaymentGatewayData.jstatic_SPECIAL9(), :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(EntryData.jm_getInstance(), :LASTMODIFIED)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(EntryData.jm_getInstance(), :TIMECREATED)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :PRIMARY_KEY)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(PaymentGatewayData.jstatic_ID(), :jm_toString, [])])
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


