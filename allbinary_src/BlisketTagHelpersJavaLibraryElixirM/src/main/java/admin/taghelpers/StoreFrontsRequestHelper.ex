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

defmodule StoreFrontsRequestHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ModifyTable
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :abeClientInformation, nil)
    JR.put(this, :pageContext, nil)
    JR.put(this, :request, nil)
    JR.put(this, :weblisketSession, nil)
    JR.put(this, :storeName, nil)
    JR.put(this, :modifyingStoreFrontInterface, nil)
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
      ModifyTable.jinit(this)
      jinitfields(this)
        JR.rput(this, :pageContext, p_pageContext)
        JR.rput(this, :request, JR.call(p_pageContext, :jm_getRequest, []))
        JR.rput(this, :weblisketSession, WeblisketSession.jnew(p_hashMap, p_pageContext))
        JR.rput(this, :portion, Portion.jnew(p_hashMap))
        __MODULE__.jm_getFormData(this)
    end)
  end


  def jm_getFormData(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :storeName, JR.call(JR.get(this, :weblisketSession), :jm_getStoreName, []))
        JR.rput(this, :modifyingStoreFrontInterface, StoreFront.jnew(JR.get(this, :request)))
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_success = "Updated Successfully"
            l_hashMapData = JR.call(JR.get(this, :modifyingStoreFrontInterface), :jm_toHashMap, [])
            JR.call(JR.call(StoreFrontsEntityFactory.jm_getInstance(), :jm_getStoreFrontsEntityInstance, []), :jm_update, [l_hashMapData])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [l_success, this, "update()"])
            end
            throw({:jreturn, l_success})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to update storefronts table"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "update()", JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_sendStoreCreatedEmails(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_storeManagerEmailSubject = "Store Manager Nofification For Store: " <> JR.str(JR.call(JR.get(this, :modifyingStoreFrontInterface), :jm_getName, []))
        l_adminEmailSubject = "Admin Notification For Store: " <> JR.str(JR.call(JR.get(this, :modifyingStoreFrontInterface), :jm_getName, []))
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["Store Created: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :modifyingStoreFrontInterface), :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, ["\n\n"])
        JR.call(l_stringBuffer, :jm_append, ["Click here for the Admin Interface:\n"])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :modifyingStoreFrontInterface), :jm_getCurrentHomeHostName, [])])
        JR.call(l_stringBuffer, :jm_append, ["/admin/login.jsp\n\n"])
        JR.call(l_stringBuffer, :jm_append, ["Goto Your Store:\n"])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :modifyingStoreFrontInterface), :jm_getCurrentHomeHostName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :modifyingStoreFrontInterface), :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, ["/index.jsp"])
        JR.call(l_stringBuffer, :jm_append, ["\n\n"])
        JR.call(l_stringBuffer, :jm_append, ["UserName: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :weblisketSession), :jm_getUserName, [])])
        l_adminEmailTextBody = JR.call(l_stringBuffer, :jm_toString, [])
        l_adminBasicEmailInfo = AdminEmailInfo.jnew(l_adminEmailSubject, l_adminEmailTextBody)
        l_storeAdminBasicEmailInfo = StoreEmailInfo.jnew(JR.get(this, :modifyingStoreFrontInterface), l_storeManagerEmailSubject, l_adminEmailTextBody)
        l_storeAdminEmailInfo = EmailInfo.jnew(l_storeAdminBasicEmailInfo)
        l_adminEmailInfo = EmailInfo.jnew(l_adminBasicEmailInfo)
        l_adminUserEmailEventHandler = JR.call(AdminUserEmailEventHandlerSingletons.jm_getInstance(), :jm_getInstance, [JR.get(this, :abeClientInformation), UserEmailEventNameData.jstatic_STORECREATED()])
        l_storeAdminUserEmailEventHandler = JR.call(StoreAdminUserEmailEventHandlerSingletons.jm_getInstance(), :jm_getInstance, [UserEmailEventNameData.jstatic_STORECREATED(), JR.get(this, :abeClientInformation), JR.get(this, :modifyingStoreFrontInterface)])
        JR.call(l_storeAdminUserEmailEventHandler, :jm_receiveEmailInfo, [UserEmailEventNameData.jstatic_STORECREATED(), l_storeAdminEmailInfo])
        JR.call(l_adminUserEmailEventHandler, :jm_receiveEmailInfo, [UserEmailEventNameData.jstatic_STORECREATED(), l_adminEmailInfo])
    end)
  end


  def jm_install(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, ["Intall StoreFront Successfully: "])
            JR.call(l_stringBuffer, :jm_appendint, [JR.call(JR.call(JR.get(this, :portion), :jm_getCurrent, []), :jm_intValue, [])])
            JR.call(l_stringBuffer, :jm_append, [" of "])
            JR.call(l_stringBuffer, :jm_appendint, [JR.call(JR.call(JR.get(this, :portion), :jm_getTotal, []), :jm_intValue, [])])
            l_success = JR.call(l_stringBuffer, :jm_toString, [])
            JR.call(JR.get(this, :modifyingStoreFrontInterface), :jm_install, [JR.call(JR.call(JR.get(this, :portion), :jm_getCurrent, []), :jm_intValue, []), JR.call(JR.call(JR.get(this, :portion), :jm_getTotal, []), :jm_intValue, [])])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [l_success, this, "install()"])
            end
            throw({:jreturn, l_success})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to Install storefront"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "install()", JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_insert(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_success = "Added Successfully"
            l_values = JR.call(JR.get(this, :modifyingStoreFrontInterface), :jm_toVector, [])
            JR.call(JR.call(StoreFrontsEntityFactory.jm_getInstance(), :jm_getStoreFrontsEntityInstance, []), :jm_insert, [l_values])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [l_success, this, "insert()"])
            end
            throw({:jreturn, l_success})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to add storefront"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "insert()", JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_delete(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_success = "Delete Successfully"
            JR.call(JR.call(StoreFrontsEntityFactory.jm_getInstance(), :jm_getStoreFrontsEntityInstance, []), :jm_delete, [JR.get(this, :storeName)])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [l_success, this, "delete()"])
            end
            throw({:jreturn, l_success})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to delete storefronts table"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "delete()", JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


