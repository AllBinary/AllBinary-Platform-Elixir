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
# package org.allbinary.business.installer

#Warning you must have sql root access
defmodule InitDbCrypted do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AbDatabaseManagement
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :userDbInitInfo, nil)
    JR.put(this, :inventoryDbInitInfo, nil)
    JR.put(this, :historyDbInitInfo, nil)
    JR.put(this, :staticpagesDbInitInfo, nil)
    JR.put(this, :logDbInitInfo, nil)
    JR.put(this, :SQL_FILE, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
        
        
        JR.rput(this, :SQL_FILE, "initWeblisket.sql")
    nil
  end


  def jnew(p_databaseConnectionInfoInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_databaseConnectionInfoInterface)
    this
  end

  def jinit(this, p_databaseConnectionInfoInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AbDatabaseManagement.jinit(this, p_databaseConnectionInfoInterface)
        InitDbCrypted.jinitfields(this)
    end)
  end


  def jm_addUsers(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(this, :METHOD_ADD_USERS)])
            JR.rput(this, :userDbInitInfo, UserDbInitInfo.jnew())
            JR.rput(this, :inventoryDbInitInfo, InventoryDbInitInfo.jnew())
            JR.rput(this, :historyDbInitInfo, HistoryDbInitInfo.jnew())
            JR.rput(this, :staticpagesDbInitInfo, StaticPagesDbInitInfo.jnew())
            JR.rput(this, :logDbInitInfo, LogDbInitInfo.jnew())
            l_CUSTOMERDB = JR.call(JR.get(this, :userDbInitInfo), :jm_getName, [])
            l_CUSTOMERDBUSER = JR.call(JR.get(this, :userDbInitInfo), :jm_getUserName, [])
            l_CUSTOMERDBPASSWORD = JR.call(JR.get(this, :userDbInitInfo), :jm_getPassword, [])
            if !JR.call(this, :jm_addDbUser, [l_CUSTOMERDB, l_CUSTOMERDBUSER, l_CUSTOMERDBPASSWORD]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :UNABLE_TO_CREATE_USER)) <> JR.str(l_CUSTOMERDBUSER), this, JR.get(this, :METHOD_ADD_USERS)])
                throw({:jreturn, false})
            end
            l_INVENTORYDB = JR.call(JR.get(this, :inventoryDbInitInfo), :jm_getName, [])
            l_INVENTORYDBUSER = JR.call(JR.get(this, :inventoryDbInitInfo), :jm_getUserName, [])
            l_INVENTORYDBPASSWORD = JR.call(JR.get(this, :inventoryDbInitInfo), :jm_getPassword, [])
            if !JR.call(this, :jm_addDbUser, [l_INVENTORYDB, l_INVENTORYDBUSER, l_INVENTORYDBPASSWORD]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :UNABLE_TO_CREATE_USER)) <> JR.str(l_INVENTORYDBUSER), this, JR.get(this, :METHOD_ADD_USERS)])
                throw({:jreturn, false})
            end
            l_HISTORYDB = JR.call(JR.get(this, :historyDbInitInfo), :jm_getName, [])
            l_HISTORYDBUSER = JR.call(JR.get(this, :historyDbInitInfo), :jm_getUserName, [])
            l_HISTORYDBPASSWORD = JR.call(JR.get(this, :historyDbInitInfo), :jm_getPassword, [])
            if !JR.call(this, :jm_addDbUser, [l_HISTORYDB, l_HISTORYDBUSER, l_HISTORYDBPASSWORD]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :UNABLE_TO_CREATE_USER)) <> JR.str(l_HISTORYDBUSER), this, JR.get(this, :METHOD_ADD_USERS)])
                throw({:jreturn, false})
            end
            l_STATICPAGESDB = JR.call(JR.get(this, :staticpagesDbInitInfo), :jm_getName, [])
            l_STATICPAGESDBUSER = JR.call(JR.get(this, :staticpagesDbInitInfo), :jm_getUserName, [])
            l_STATICPAGESDBPASSWORD = JR.call(JR.get(this, :staticpagesDbInitInfo), :jm_getPassword, [])
            if !JR.call(this, :jm_addDbUser, [l_STATICPAGESDB, l_STATICPAGESDBUSER, l_STATICPAGESDBPASSWORD]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :UNABLE_TO_CREATE_USER)) <> JR.str(l_STATICPAGESDBUSER), this, JR.get(this, :METHOD_ADD_USERS)])
                throw({:jreturn, false})
            end
            l_LOGDB = JR.call(JR.get(this, :logDbInitInfo), :jm_getName, [])
            l_LOGDBUSER = JR.call(JR.get(this, :logDbInitInfo), :jm_getUserName, [])
            l_LOGDBPASSWORD = JR.call(JR.get(this, :logDbInitInfo), :jm_getPassword, [])
            if !JR.call(this, :jm_addDbUser, [l_LOGDB, l_LOGDBUSER, l_LOGDBPASSWORD]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :UNABLE_TO_CREATE_USER)) <> JR.str(l_LOGDBUSER), this, JR.get(this, :METHOD_ADD_USERS)])
                throw({:jreturn, false})
            end
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :END), this, JR.get(this, :METHOD_ADD_USERS)])
            throw({:jreturn, true})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(this, :METHOD_ADD_USERS), JR.lget(f, :e)])
            throw({:jreturn, true})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_addDatabases(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(this, :METHOD_ADD_DATABASES)])
            JR.rput(this, :userDbInitInfo, UserDbInitInfo.jnew())
            JR.rput(this, :inventoryDbInitInfo, InventoryDbInitInfo.jnew())
            JR.rput(this, :historyDbInitInfo, HistoryDbInitInfo.jnew())
            JR.rput(this, :staticpagesDbInitInfo, StaticPagesDbInitInfo.jnew())
            JR.rput(this, :logDbInitInfo, LogDbInitInfo.jnew())
            l_CUSTOMERDB = JR.call(JR.get(this, :userDbInitInfo), :jm_getName, [])
            if !JR.call(this, :jm_addDb, [l_CUSTOMERDB]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :UNABLE_TO_CREATE_DATABASE)) <> JR.str(l_CUSTOMERDB), this, JR.get(this, :METHOD_ADD_DATABASES)])
                throw({:jreturn, false})
            end
            l_INVENTORYDB = JR.call(JR.get(this, :inventoryDbInitInfo), :jm_getName, [])
            if !JR.call(this, :jm_addDb, [l_INVENTORYDB]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :UNABLE_TO_CREATE_DATABASE)) <> JR.str(l_INVENTORYDB), this, JR.get(this, :METHOD_ADD_DATABASES)])
                throw({:jreturn, false})
            end
            l_HISTORYDB = JR.call(JR.get(this, :historyDbInitInfo), :jm_getName, [])
            if !JR.call(this, :jm_addDb, [l_HISTORYDB]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :UNABLE_TO_CREATE_DATABASE)) <> JR.str(l_HISTORYDB), this, JR.get(this, :METHOD_ADD_DATABASES)])
                throw({:jreturn, false})
            end
            l_STATICPAGESDB = JR.call(JR.get(this, :staticpagesDbInitInfo), :jm_getName, [])
            if !JR.call(this, :jm_addDb, [l_STATICPAGESDB]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :UNABLE_TO_CREATE_DATABASE)) <> JR.str(l_STATICPAGESDB), this, JR.get(this, :METHOD_ADD_DATABASES)])
                throw({:jreturn, false})
            end
            l_LOGDB = JR.call(JR.get(this, :logDbInitInfo), :jm_getName, [])
            if !JR.call(this, :jm_addDb, [l_LOGDB]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :UNABLE_TO_CREATE_DATABASE)) <> JR.str(l_LOGDB), this, JR.get(this, :METHOD_ADD_DATABASES)])
                throw({:jreturn, false})
            end
            l_file = JR.call(FileFactory.jm_getInstance(), :jm_getInstance, [JR.get(this, :SQL_FILE)])
            JR.call(l_file, :jm_createNewFile, [])
            l_idOutData = JR.call(DataOutputStreamFactory.jm_getInstance(), :jm_getInstanceForAbFile, [l_file])
            JR.call(l_idOutData, :jm_writeBytes, [JR.call(JR.get(this, :sqlCommandLog), :jm_toString, [])])
            throw({:jreturn, true})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(this, :METHOD_ADD_DATABASES), JR.lget(f, :e)])
            throw({:jreturn, true})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_addTables(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_stringBuffer = StringMaker.jnew()
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(this, :METHOD_ADD_TABLES)])
            JR.call(l_stringBuffer, :jm_append, [JR.call(UserEntityFactory.jm_getInstance(), :jm_createTable, [])])
            JR.call(l_stringBuffer, :jm_append, [JR.call(JR.call(StoreFrontsEntityFactory.jm_getInstance(), :jm_getStoreFrontsEntityInstance, []), :jm_createTable, [])])
            JR.call(l_stringBuffer, :jm_append, [JR.call(JR.call(BillingAddressesEntityFactory.jm_getInstance(), :jm_getInstance, [JR.get(JR.get(this, :stringUtil), :EMPTY_STRING)]), :jm_createTable, [])])
            JR.call(l_stringBuffer, :jm_append, [JR.call(JR.call(ShippingAddressesEntityFactory.jm_getInstance(), :jm_getInstance, [JR.get(JR.get(this, :stringUtil), :EMPTY_STRING)]), :jm_createTable, [])])
            JR.call(l_stringBuffer, :jm_append, [JR.call(JR.call(PaymentEntityFactory.jm_getInstance(), :jm_getPaymentEntityInstance, []), :jm_createTable, [])])
            JR.call(l_stringBuffer, :jm_append, [JR.call(JR.call(QuoteRequestEntityFactory.jm_getInstance(), :jm_getQuoteRequestEntityInstance, []), :jm_createTable, [])])
            JR.call(l_stringBuffer, :jm_append, [JR.call(OrderHistoryEntityFactory.jm_getInstance(), :jm_createTable, [])])
            JR.call(l_stringBuffer, :jm_append, [JR.call(OrderItemsEntityFactory.jm_getInstance(), :jm_createTable, [])])
            JR.call(l_stringBuffer, :jm_append, [JR.call(JR.call(TransactionEntityFactory.jm_getInstance(), :jm_getTransactionEntityInstance, []), :jm_createTable, [])])
            JR.call(l_stringBuffer, :jm_append, [JR.call(JR.call(TransactionResultEntityFactory.jm_getInstance(), :jm_getTransactionResultEntityInstance, []), :jm_createTable, [])])
            JR.call(l_stringBuffer, :jm_append, [JR.call(PaymentGatewayEntityFactory.jm_getInstance(), :jm_createTable, [])])
            JR.call(l_stringBuffer, :jm_append, [JR.call(JR.call(InventoryEntityFactory.jm_getInstance(), :jm_getInventoryEntityInstance, []), :jm_createTable, [])])
            JR.call(l_stringBuffer, :jm_append, [JR.call(InitInfoEntity.jnew(), :jm_createTable, [])])
            JR.call(l_stringBuffer, :jm_append, [JR.call(JR.call(LogTableEntityFactory.jm_getInstance(), :jm_getLogTableEntityInstance, []), :jm_createTable, [])])
            JR.call(l_stringBuffer, :jm_append, [JR.call(JR.call(StaticPagesEntityFactory.jm_getInstance(), :jm_getStaticPagesEntityInstance, []), :jm_createTable, [])])
            JR.call(l_stringBuffer, :jm_append, [JR.call(TransformInfoEntityBuilder.jm_getInstance(), :jm_createTable, [])])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :ADD_TABLES_RESULTS_LABEL)) <> JR.str(JR.call(l_stringBuffer, :jm_toString, [])), this, JR.get(this, :METHOD_ADD_TABLES)])
            throw({:jreturn, true})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(this, :METHOD_ADD_TABLES), JR.lget(f, :e)])
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


