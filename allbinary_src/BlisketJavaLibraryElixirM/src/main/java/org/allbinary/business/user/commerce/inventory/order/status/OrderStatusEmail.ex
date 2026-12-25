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
# package org.allbinary.business.user.commerce.inventory.order.status

defmodule OrderStatusEmail do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :abeClientInformation, nil)
    JR.put(this, :orderHistory, nil)
    JR.put(this, :storeFrontInterface, nil)
    JR.put(this, :user, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        
        
        
        
    nil
  end


  def jnew(p_abeClientInformation, p_orderHistory) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_abeClientInformation, p_orderHistory)
    this
  end

  def jinit(this, p_abeClientInformation, p_orderHistory) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :abeClientInformation, p_abeClientInformation)
        JR.rput(this, :orderHistory, p_orderHistory)
        l_storeName = JR.call(p_orderHistory, :jm_getStoreName, [])
        JR.rput(this, :storeFrontInterface, StoreFrontFactory.jm_getInstance(l_storeName))
        JR.rput(this, :user, JR.call(UserEntityFactory.jm_getInstance(), :jm_getUser, [JR.call(p_orderHistory, :jm_getUserName, [])]))
    end)
  end


  def jm_process(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_notifyStoreAdmin(this)
        __MODULE__.jm_notifyUser(this)
    end)
  end


  def jm_notifyStoreAdmin(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :EMAILLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Order Email", this, "emailStoreAdmin"])
            end
            l_adminEmailSubject = "Order " <> JR.str(JR.call(JR.get(this, :orderHistory), :jm_getStatus, [])) <> " Attempt"
            l_adminEmailTextBody = "Order attempt: " <> JR.str(JR.call(JR.get(this, :orderHistory), :jm_getId, [])) <> " Preprocessing by: " <> JR.str(JR.call(JR.get(this, :user), :jm_getUserName, []))
            l_adminBasicEmailInfo = AdminEmailInfo.jnew(l_adminEmailSubject, l_adminEmailTextBody)
            l_storeAdminBasicEmailInfo = StoreEmailInfo.jnew(JR.get(this, :storeFrontInterface), l_adminEmailSubject, l_adminEmailTextBody)
            l_storeAdminEmailInfo = EmailInfo.jnew(l_storeAdminBasicEmailInfo)
            l_adminEmailInfo = EmailInfo.jnew(l_adminBasicEmailInfo)
            l_userEmailEventNameData = UserEmailEventNameData.jm_getInstance(JR.call(JR.get(this, :orderHistory), :jm_getStatus, []))
            l_adminUserEmailEventHandler = JR.call(AdminUserEmailEventHandlerSingletons.jm_getInstance(), :jm_getInstance, [JR.get(this, :abeClientInformation), l_userEmailEventNameData])
            l_storeAdminUserEmailEventHandler = JR.call(StoreAdminUserEmailEventHandlerSingletons.jm_getInstance(), :jm_getInstance, [l_userEmailEventNameData, JR.get(this, :abeClientInformation), JR.get(this, :storeFrontInterface)])
            JR.call(l_storeAdminUserEmailEventHandler, :jm_receiveEmailInfo, [l_userEmailEventNameData, l_storeAdminEmailInfo])
            JR.call(l_adminUserEmailEventHandler, :jm_receiveEmailInfo, [l_userEmailEventNameData, l_adminEmailInfo])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :EMAILLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "emailAdmin", JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_notifyUser(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :EMAILLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Email User", this, "notifyUser()"])
            end
            l_subject = "Order " <> JR.str(JR.call(JR.get(this, :orderHistory), :jm_getStatus, [])) <> " Attempt"
            l_textBody = "Order attempt: " <> JR.str(JR.call(JR.get(this, :orderHistory), :jm_getId, [])) <> " Preprocessing by: " <> JR.str(JR.call(JR.get(this, :user), :jm_getUserName, []))
            l_basicEmailInfo = StoreEmailInfo.jnew(JR.get(this, :storeFrontInterface), l_subject, l_textBody)
            l_emailInfo = EmailInfo.jnew(l_basicEmailInfo)
            l_userEmailEventNameData = UserEmailEventNameData.jm_getInstance(JR.call(JR.get(this, :orderHistory), :jm_getStatus, []))
            l_userEmailEventHandler = JR.call(UserEmailEventHandlerSingletons.jm_getInstance(), :jm_getInstance, [JR.get(this, :abeClientInformation), l_userEmailEventNameData, JR.get(this, :user)])
            JR.call(l_userEmailEventHandler, :jm_receiveEmailInfo, [l_userEmailEventNameData, l_emailInfo])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :EMAILLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "notifyUser", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


