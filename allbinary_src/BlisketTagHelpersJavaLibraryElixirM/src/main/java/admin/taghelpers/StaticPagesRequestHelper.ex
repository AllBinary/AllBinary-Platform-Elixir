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

defmodule StaticPagesRequestHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AbContext
  def jinterfaces(), do: [TagHelperInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :abeClientInformation, nil)
    JR.put(this, :request, nil)
    JR.put(this, :storeName, nil)
    JR.put(this, :searchParams, nil)
    JR.put(this, :xslFile, nil)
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


  def jnew(p_propertiesHashMap, p_pageContext) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_propertiesHashMap, p_pageContext)
    this
  end

  def jinit(this, p_propertiesHashMap, p_pageContext) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AbContext.jinit(this, p_propertiesHashMap, p_pageContext)
        StaticPagesRequestHelper.jinitfields(this)
        JR.rput(this, :request, JR.call(p_pageContext, :jm_getRequest, []))
        JR.rput(this, :xslFile, JR.call(p_propertiesHashMap, :jm_get, [JR.get(TransformInfoData.jm_getInstance(), :TEMPLATEFILENAME)]))
        __MODULE__.jm_getFormData(this)
    end)
  end


  def jm_getFormData(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :storeName, JR.call(JR.get(this, :request), :jm_getParameter, [JR.get(StoreFrontData.jm_getInstance(), :NAME)]))
        JR.rput(this, :searchParams, SearchParams.jnew(JR.get(this, :request)))
    end)
  end


  def jm_email(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :EMAILLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Generated Static Pages Notification Email", this, "email"])
            end
            l_storeFrontInterface = StoreFrontFactory.jm_getInstance(JR.get(this, :storeName))
            l_adminEmailSubject = "Generated Static Pages Email Notification"
            l_adminEmailTextBody = "Generated static pages for store: " <> JR.str(JR.get(this, :storeName))
            l_adminBasicEmailInfo = AdminEmailInfo.jnew(l_adminEmailSubject, l_adminEmailTextBody)
            l_storeAdminBasicEmailInfo = StoreEmailInfo.jnew(l_storeFrontInterface, l_adminEmailSubject, l_adminEmailTextBody)
            l_storeAdminEmailInfo = EmailInfo.jnew(l_storeAdminBasicEmailInfo)
            l_adminEmailInfo = EmailInfo.jnew(l_adminBasicEmailInfo)
            l_adminUserEmailEventHandler = JR.call(AdminUserEmailEventHandlerSingletons.jm_getInstance(), :jm_getInstance, [JR.get(this, :abeClientInformation), UserEmailEventNameData.jstatic_STOREGENERATINGSTATICPAGES()])
            l_storeAdminUserEmailEventHandler = JR.call(StoreAdminUserEmailEventHandlerSingletons.jm_getInstance(), :jm_getInstance, [UserEmailEventNameData.jstatic_STOREGENERATINGSTATICPAGES(), JR.get(this, :abeClientInformation), l_storeFrontInterface])
            JR.call(l_storeAdminUserEmailEventHandler, :jm_receiveEmailInfo, [UserEmailEventNameData.jstatic_STOREGENERATINGSTATICPAGES(), l_storeAdminEmailInfo])
            JR.call(l_adminUserEmailEventHandler, :jm_receiveEmailInfo, [UserEmailEventNameData.jstatic_STOREGENERATINGSTATICPAGES(), l_adminEmailInfo])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :EMAILLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, "email", JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_generateStaticPages(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_contentType = JR.call(AcceptableResponseGenerator.jm_getInstance(), :jm_get, [JR.get(this, :request)])
            l_searchRequest = SearchRequest.jnew(nil, JR.get(this, :searchParams), JR.get(this, :xslFile), l_contentType, JR.call(this, :jm_getPropertiesHashMap, []), JR.call(this, :jm_getPageContext, []))
            l_success = JR.call(ProductListingFactory.jm_getInstance(l_searchRequest), :jm_generateAll, [JR.get(this, :storeName)])
            __MODULE__.jm_email(this)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [l_success, this, "generateStaticPages()"])
            end
            throw({:jreturn, l_success})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to generate staticpages table"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "generateStaticPages()", JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_makePublic(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_storeFrontInterface = StoreFrontFactory.jm_getInstance(JR.get(this, :storeName))
            l_fromAbPath = AbPath.jnew(JR.str(JR.call(l_storeFrontInterface, :jm_getTestHtmlPath, [])) <> JR.str(JR.call(l_storeFrontInterface, :jm_getStaticPath, [])), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
            l_toAbPath = AbPath.jnew(JR.str(URLGLOBALS.jm_getWebappPath()) <> JR.str(JR.call(l_storeFrontInterface, :jm_getName, [])) <> JR.str(JR.get(AbPathData.jm_getInstance(), :SEPARATOR)) <> JR.str(JR.call(l_storeFrontInterface, :jm_getStaticPath, [])), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
            JR.call(FileUtil.jm_getInstance(), :jm_copy, [l_fromAbPath, l_toAbPath])
            l_success = "Made Public"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [l_success, this, "makePublic()"])
            end
            throw({:jreturn, l_success})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to makePublic"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "makePublic()", JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


