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
# package org.allbinary.logic.communication.http.request

defmodule AbResponseHandler do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_sendJspTagRedirect, 2), do: true
  def jstatic_method?(:jm_sendServletRedirect, 2), do: true
  def jstatic_method?(:jm_sendJspTagLicensingRedirect, 2), do: true
  def jstatic_method?(:jm_sendServletLicensingRedirect, 2), do: true
  def jstatic_method?(:jm_sendRedirect, 2), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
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
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_sendJspTagRedirect(p_pageContext, p_e) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        l_logUtil = LogUtil.jm_getInstance()
        try do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAGERROR)]) do
                JR.call(l_logUtil, :jm_put, ["Jsp Tag Exception", "AbResponseHandler", "sendJspRedirect()", p_e])
            end
            AbResponseHandler.jm_sendRedirect(p_pageContext, JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance(), :ERRORPAGE))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e2, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :LICENSINGERROR)]) do
                JR.call(l_logUtil, :jm_put, ["Exception in Redirect Handling", "AbResponseHandler", "sendJspRedirect", p_e])
            end
            throw({:jexception, JspTagException.jnew()})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_sendServletRedirect(p_pageContext, p_e) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        l_logUtil = LogUtil.jm_getInstance()
        try do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAGERROR)]) do
                JR.call(l_logUtil, :jm_put, ["Jsp Tag Exception", "AbResponseHandler", "sendJspRedirect()", p_e])
            end
            AbResponseHandler.jm_sendRedirect(p_pageContext, JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance(), :ERRORPAGE))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e2, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :LICENSINGERROR)]) do
                JR.call(l_logUtil, :jm_put, ["Exception in Redirect Handling", "AbResponseHandler", "sendJspRedirect", p_e])
            end
            throw({:jexception, ServletException.jnew()})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_sendJspTagLicensingRedirect(p_pageContext, p_e) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        l_logUtil = LogUtil.jm_getInstance()
        try do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAGERROR)]) do
                JR.call(l_logUtil, :jm_put, ["Licensing Exception", "AbResponseHandler", "sendJspTagLicensingRedirect()", p_e])
            end
            AbResponseHandler.jm_sendRedirect(p_pageContext, JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance(), :LICENSEERRORPAGE))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e2, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :LICENSINGERROR)]) do
                JR.call(l_logUtil, :jm_put, ["Exception in Redirect Handling", "AbResponseHandler", "sendJspTagLicensingRedirect", p_e])
            end
            throw({:jexception, JspTagException.jnew()})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_sendServletLicensingRedirect(p_pageContext, p_e) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        l_logUtil = LogUtil.jm_getInstance()
        try do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAGERROR)]) do
                JR.call(l_logUtil, :jm_put, ["Licensing Exception", "AbResponseHandler", "sendServletLicensingRedirect()", p_e])
            end
            AbResponseHandler.jm_sendRedirect(p_pageContext, JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance(), :LICENSEERRORPAGE))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e2, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :LICENSINGERROR)]) do
                JR.call(l_logUtil, :jm_put, ["Exception in Redirect Handling", "AbResponseHandler", "sendServletLicensingRedirect", p_e])
            end
            throw({:jexception, ServletException.jnew()})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_sendRedirect(p_pageContext, p_page) when (is_binary(p_page) or is_nil(p_page)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        l_request = JR.call(p_pageContext, :jm_getRequest, [])
        l_response = JR.call(p_pageContext, :jm_getResponse, [])
        l_requestDispatcher = JR.call(l_request, :jm_getRequestDispatcher, [p_page])
        if JR.call(l_response, :jm_isCommitted, []) do
            JR.call(l_response, :jm_sendRedirect, [p_page])
        else
            try do
                JR.call(l_requestDispatcher, :jm_forward, [l_request, l_response])
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "Exception", J.Exception) ->
                            JR.lset(f, :e, jexception)
                JR.call(JR.call(p_pageContext, :jm_getOut, []), :jm_print, ["Error: " <> JR.str(p_page)])
                        true -> throw({:jexception, jexception})
                    end
            end
        end
    end)
  end
end


