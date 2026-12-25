# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.logic.communication.log.config.type

defmodule LogConfigTypeFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(LogConfigTypeFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :NO_DESCRIPTION, nil)
    JR.put(this, :AUTHENTICATION, nil)
    JR.put(this, :AUTHENTICATIONERROR, nil)
    JR.put(this, :CATEGORY, nil)
    JR.put(this, :CATEGORYERROR, nil)
    JR.put(this, :CRYPT, nil)
    JR.put(this, :CRYPTERROR, nil)
    JR.put(this, :EMAILLOGGING, nil)
    JR.put(this, :EMAILLOGGINGERROR, nil)
    JR.put(this, :ENTITYFACTORYERROR, nil)
    JR.put(this, :NETBEANS_MODULE, nil)
    JR.put(this, :NETBEANS_MODULE_ERROR, nil)
    JR.put(this, :FACTORYERROR, nil)
    JR.put(this, :FILE, nil)
    JR.put(this, :FILEERROR, nil)
    JR.put(this, :HTTP, nil)
    JR.put(this, :HTTPERROR, nil)
    JR.put(this, :HTTPREQUEST, nil)
    JR.put(this, :HTTPREQUESTERROR, nil)
    JR.put(this, :IDLOGGING, nil)
    JR.put(this, :JSPEXTRAOUTPUT, nil)
    JR.put(this, :JSPTAGEXTRAOUTPUT, nil)
    JR.put(this, :JSPTAG, nil)
    JR.put(this, :JSPTAGERROR, nil)
    JR.put(this, :LICENSING, nil)
    JR.put(this, :LICENSINGERROR, nil)
    JR.put(this, :LOADER, nil)
    JR.put(this, :LOADERERROR, nil)
    JR.put(this, :OS, nil)
    JR.put(this, :OSERROR, nil)
    JR.put(this, :PAYMENT, nil)
    JR.put(this, :PAYMENTERROR, nil)
    JR.put(this, :PRELOADER, nil)
    JR.put(this, :PRELOADERERROR, nil)
    JR.put(this, :PRODUCTSEARCHLOGGING, nil)
    JR.put(this, :PRODUCTSEARCHLOGGINGERROR, nil)
    JR.put(this, :SERVLET, nil)
    JR.put(this, :SERVLETERROR, nil)
    JR.put(this, :SHIPPINGERROR, nil)
    JR.put(this, :SQLLOGGINGERROR, nil)
    JR.put(this, :SQLLOGGING, nil)
    JR.put(this, :SQLTAGS, nil)
    JR.put(this, :SQLTAGSERROR, nil)
    JR.put(this, :STYLE, nil)
    JR.put(this, :STYLEERROR, nil)
    JR.put(this, :TAGHELPER, nil)
    JR.put(this, :TAGHELPERERROR, nil)
    JR.put(this, :TAGHELPERFACTORY, nil)
    JR.put(this, :TAGHELPERFACTORYERROR, nil)
    JR.put(this, :TAX, nil)
    JR.put(this, :TAXERROR, nil)
    JR.put(this, :VALIDATION, nil)
    JR.put(this, :VALIDATIONERROR, nil)
    JR.put(this, :VIEW, nil)
    JR.put(this, :VIEWERROR, nil)
    JR.put(this, :VIEWFACTORYERROR, nil)
    JR.put(this, :WORKFLOW, nil)
    JR.put(this, :WORKFLOWERROR, nil)
    JR.put(this, :XMLLOGGING, nil)
    JR.put(this, :XMLLOGGINGERROR, nil)
    JR.put(this, :XSLLOGGING, nil)
    JR.put(this, :XSLLOGGINGERROR, nil)
    JR.put(this, :REPLACE, nil)
    JR.put(this, :REPLACE_INFO, nil)
    JR.put(this, :REPLACEERROR, nil)
    JR.put(this, :SQLLOGGINGPOOL, nil)
    JR.put(this, :SQLLOGGINGPOOLERROR, nil)
    JR.put(this, :STATICPAGEGENERATIONLOGGING, nil)
    JR.put(this, :STATICPAGEGENERATIONLOGGINGERROR, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :NO_DESCRIPTION, "No Description")
        JR.rput(this, :AUTHENTICATION, LogConfigType.jnew("Authentication", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :AUTHENTICATIONERROR, LogConfigType.jnew("Authentication Error", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :CATEGORY, LogConfigType.jnew("Category", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :CATEGORYERROR, LogConfigType.jnew("Category Error", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :CRYPT, LogConfigType.jnew("Crypt", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :CRYPTERROR, LogConfigType.jnew("Crypt Error", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :EMAILLOGGING, LogConfigType.jnew("Email", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :EMAILLOGGINGERROR, LogConfigType.jnew("Email Error", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :ENTITYFACTORYERROR, LogConfigType.jnew("Entity Factory Error", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :NETBEANS_MODULE, LogConfigType.jnew("NetBeans Module", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :NETBEANS_MODULE_ERROR, LogConfigType.jnew("NetBeans Module Error", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :FACTORYERROR, LogConfigType.jnew("General Factory Error", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :FILE, LogConfigType.jnew("File", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :FILEERROR, LogConfigType.jnew("File Error", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :HTTP, LogConfigType.jnew("HTTP", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :HTTPERROR, LogConfigType.jnew("HTTP Error", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :HTTPREQUEST, LogConfigType.jnew("Http Request", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :HTTPREQUESTERROR, LogConfigType.jnew("Http Request Error", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :IDLOGGING, LogConfigType.jnew("ID Logging", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :JSPEXTRAOUTPUT, LogConfigType.jnew("JSP Extra Output", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :JSPTAGEXTRAOUTPUT, LogConfigType.jnew("JSP Tag Extra Output", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :JSPTAG, LogConfigType.jnew("JSP Tag", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :JSPTAGERROR, LogConfigType.jnew("JSP Tag Error", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :LICENSING, LogConfigType.jnew("Licensing", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :LICENSINGERROR, LogConfigType.jnew("Licensing Error", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :LOADER, LogConfigType.jnew("Loader", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :LOADERERROR, LogConfigType.jnew("Loader Error", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :OS, LogConfigType.jnew("OS", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :OSERROR, LogConfigType.jnew("OS Error", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :PAYMENT, LogConfigType.jnew("Payment", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :PAYMENTERROR, LogConfigType.jnew("Payment Error", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :PRELOADER, LogConfigType.jnew("PreLoader", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :PRELOADERERROR, LogConfigType.jnew("PreLoader Error", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :PRODUCTSEARCHLOGGING, LogConfigType.jnew("Product Search Logging", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :PRODUCTSEARCHLOGGINGERROR, LogConfigType.jnew("Product Search Logging Error", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :SERVLET, LogConfigType.jnew("Servlet", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :SERVLETERROR, LogConfigType.jnew("Servlet Error", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :SHIPPINGERROR, LogConfigType.jnew("Shipping Error", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :SQLLOGGINGERROR, LogConfigType.jnew("SQL Error", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :SQLLOGGING, LogConfigType.jnew("SQL Logging", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :SQLTAGS, LogConfigType.jnew("SQL Tag Logging", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :SQLTAGSERROR, LogConfigType.jnew("SQL Tag Error", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :STYLE, LogConfigType.jnew("Style", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :STYLEERROR, LogConfigType.jnew("Style Error", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :TAGHELPER, LogConfigType.jnew("Tag Helper", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :TAGHELPERERROR, LogConfigType.jnew("Tag Helper Error", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :TAGHELPERFACTORY, LogConfigType.jnew("Tag Helper Factory", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :TAGHELPERFACTORYERROR, LogConfigType.jnew("Tag Helper Factory Error", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :TAX, LogConfigType.jnew("Tax", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :TAXERROR, LogConfigType.jnew("Tax Error", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :VALIDATION, LogConfigType.jnew("Validation", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :VALIDATIONERROR, LogConfigType.jnew("Validation Error", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :VIEW, LogConfigType.jnew("View", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :VIEWERROR, LogConfigType.jnew("View Error", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :VIEWFACTORYERROR, LogConfigType.jnew("View Factory Error", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :WORKFLOW, LogConfigType.jnew("Workflow", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :WORKFLOWERROR, LogConfigType.jnew("Workflow Error", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :XMLLOGGING, LogConfigType.jnew("XML Logging", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :XMLLOGGINGERROR, LogConfigType.jnew("XML Logging Error", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :XSLLOGGING, LogConfigType.jnew("XSL Logging", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :XSLLOGGINGERROR, LogConfigType.jnew("XSL Logging Error", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :REPLACE, LogConfigType.jnew("Replace", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :REPLACE_INFO, LogConfigType.jnew("Replace Info", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :REPLACEERROR, LogConfigType.jnew("Replace Error", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :SQLLOGGINGPOOL, LogConfigType.jnew("SQL Pool", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :SQLLOGGINGPOOLERROR, LogConfigType.jnew("SQL Pool Error", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :STATICPAGEGENERATIONLOGGING, LogConfigType.jnew("Static Page Generation Logging", JR.get(this, :NO_DESCRIPTION)))
        JR.rput(this, :STATICPAGEGENERATIONLOGGINGERROR, LogConfigType.jnew("Static Page Generation Logging Error", JR.get(this, :NO_DESCRIPTION)))
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    LogConfigTypeFactory.jstatic_instance()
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
      JObject.jinit(this)
      jinitfields(this)
        PreLogUtil.jm_put("FreeBlisket", this, JR.get(CommonStrings.jm_getInstance(), :CONSTRUCTOR))
    end)
  end
end


