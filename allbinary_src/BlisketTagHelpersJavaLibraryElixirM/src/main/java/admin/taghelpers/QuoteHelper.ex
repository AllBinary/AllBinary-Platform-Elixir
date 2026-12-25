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
# package admin.taghelpers

defmodule QuoteHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicTable
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_emailUser), do: QuoteRequest
  def jparam_type(:jm_emailAdmins), do: QuoteRequest
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :abeClientInformation, nil)
    JR.put(this, :weblisketSession, nil)
    JR.put(this, :storeFrontInterface, nil)
    JR.put(this, :portion, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :abeClientInformation, ServiceClientInformationInterfaceFactory.jm_getInstance())
        
        
        
    nil
  end


  def jnew(p_hashMap, p_pageContext) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_hashMap, p_pageContext)
    this
  end

  def jinit(this, p_hashMap, p_pageContext) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      BasicTable.jinit(this)
      jinitfields(this)
        l_storeName = JR.call(p_hashMap, :jm_get, [JR.get(StoreFrontData.jm_getInstance(), :NAME)])
        if (l_storeName != nil) do
            JR.rput(this, :storeFrontInterface, StoreFrontFactory.jm_getInstance(l_storeName))
        else
            JR.rput(this, :storeFrontInterface, StoreFront.jnew())
        end
        JR.rput(this, :weblisketSession, WeblisketSession.jnew(p_hashMap, p_pageContext))
        JR.rput(this, :portion, Portion.jnew(p_hashMap))
    end)
  end


  def jm_emailUser(this, p_quoteRequest) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_user = JR.call(UserEntityFactory.jm_getInstance(), :jm_getUser, [JR.call(p_quoteRequest, :jm_getUserName, [])])
        l_userEmailSubject = "Quote Request Receipt"
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["This is just a verification email. "])
        JR.call(l_stringBuffer, :jm_append, ["We usually respond to quote request within 24 hours."])
        JR.call(l_stringBuffer, :jm_append, ["\n\nThank You For Your Business."])
        l_userEmailTextBody = JR.call(l_stringBuffer, :jm_toString, [])
        l_basicEmailInfo = StoreEmailInfo.jnew(JR.get(this, :storeFrontInterface), l_userEmailSubject, l_userEmailTextBody)
        l_emailInfo = EmailInfo.jnew(l_basicEmailInfo)
        l_userEmailEventHandler = JR.call(UserEmailEventHandlerSingletons.jm_getInstance(), :jm_getInstance, [JR.get(this, :abeClientInformation), UserEmailEventNameData.jstatic_QUOTEREQUEST(), l_user])
        JR.call(l_userEmailEventHandler, :jm_receiveEmailInfo, [UserEmailEventNameData.jstatic_QUOTEREQUEST(), l_emailInfo])
    end)
  end


  def jm_emailAdmins(this, p_quoteRequest) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_adminEmailSubject = "Quote Request"
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["\nUserName: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_quoteRequest, :jm_getUserName, [])])
        JR.call(l_stringBuffer, :jm_append, ["\nProject Info: \n"])
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_quoteRequest, :jm_getProjectInfo, [])])
        JR.call(l_stringBuffer, :jm_append, ["\nUser Comments: \n"])
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_quoteRequest, :jm_getUserComments, [])])
        JR.call(l_stringBuffer, :jm_append, ["\nBudget: \n"])
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_quoteRequest, :jm_getBudget, [])])
        JR.call(l_stringBuffer, :jm_append, ["\nTime Frame: \n"])
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_quoteRequest, :jm_getTimeFrame, [])])
        JR.call(l_stringBuffer, :jm_append, ["\nComments: \n"])
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_quoteRequest, :jm_getComments, [])])
        l_adminEmailTextBody = JR.call(l_stringBuffer, :jm_toString, [])
        l_basicEmailInfo = StoreEmailInfo.jnew(JR.get(this, :storeFrontInterface), l_adminEmailSubject, l_adminEmailTextBody)
        l_emailInfo = EmailInfo.jnew(l_basicEmailInfo)
        l_storeAdminUserEmailEventHandler = JR.call(AdminUserEmailEventHandlerSingletons.jm_getInstance(), :jm_getInstance, [JR.get(this, :abeClientInformation), UserEmailEventNameData.jstatic_QUOTEREQUEST()])
        l_adminUserEmailEventHandler = JR.call(StoreAdminUserEmailEventHandlerSingletons.jm_getInstance(), :jm_getInstance, [UserEmailEventNameData.jstatic_QUOTEREQUEST(), JR.get(this, :abeClientInformation), JR.get(this, :storeFrontInterface)])
        JR.call(l_storeAdminUserEmailEventHandler, :jm_receiveEmailInfo, [UserEmailEventNameData.jstatic_QUOTEREQUEST(), l_emailInfo])
        JR.call(l_adminUserEmailEventHandler, :jm_receiveEmailInfo, [UserEmailEventNameData.jstatic_QUOTEREQUEST(), l_emailInfo])
    end)
  end


  def jm_email(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_quoteRequestEntity = JR.call(QuoteRequestEntityFactory.jm_getInstance(), :jm_getQuoteRequestEntityInstance, [])
            l_userName = JR.call(JR.get(this, :weblisketSession), :jm_getUserName, [])
            l_vector = JR.call(l_quoteRequestEntity, :jm_getIds, [l_userName])
            JR.lset(f, :id, 0)
            l_size = JR.call(l_vector, :jm_size, [])
            (jloop_n79703 = fn jloop_n79703, l_index ->
              if (l_index < l_size) do
                l_nextId = JR.call((JR.call(l_vector, :jm_get, [l_index])), :jm_intValue, [])
                if (JR.lget(f, :id) < l_nextId) do
                    JR.lset(f, :id, l_nextId)
                end
                jloop_n79703.(jloop_n79703, JR.int32(l_index + 1))
              end
            end
            jloop_n79703.(jloop_n79703, 0))
            l_quoteRequest = JR.call(l_quoteRequestEntity, :jm_get, [l_userName, JR.lget(f, :id)])
            if (l_quoteRequest != nil) do
                __MODULE__.jm_emailUser(this, l_quoteRequest)
                __MODULE__.jm_emailAdmins(this, l_quoteRequest)
                throw({:jreturn, "Thank You For Your Business.<p/>"})
            else
                throw({:jexception, JR.exception("Exception", "No Quote Request")})
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :EMAILLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, "email", JR.lget(f, :e)])
            end
            throw({:jreturn, "Thank You For Your Business.<p>"})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_drop(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_success = JR.call(JR.call(QuoteRequestEntityFactory.jm_getInstance(), :jm_getQuoteRequestEntityInstance, []), :jm_dropTable, [])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [l_success, this, JR.get(JR.get(this, :commonStrings), :DROP)])
            end
            throw({:jreturn, l_success})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to drop QuoteRequest table"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :DROP), JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_create(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_success = JR.call(JR.call(QuoteRequestEntityFactory.jm_getInstance(), :jm_getQuoteRequestEntityInstance, []), :jm_createTable, [])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [l_success, this, "create()"])
            end
            throw({:jreturn, l_success})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to create new QuoteRequest table"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "create()", JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_restore(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_success = "Restore Successful"
            l_result = JR.call(AbSqlTableUtil.jm_getInstance(), :jm_restoreTable, [JR.call(QuoteRequestEntityFactory.jm_getInstance(), :jm_getQuoteRequestEntityInstance, []), JR.get(this, :portion)])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [l_success, this, "restore()"])
            end
            throw({:jreturn, l_result})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to restore backup"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "restore()", JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_backup(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_success = "Restore Successful"
            l_result = JR.call(AbSqlTableUtil.jm_getInstance(), :jm_backupTable, [JR.call(QuoteRequestEntityFactory.jm_getInstance(), :jm_getQuoteRequestEntityInstance, [])])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [l_success, this, "backup()"])
            end
            throw({:jreturn, l_result})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to make backup"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "backup()", JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


