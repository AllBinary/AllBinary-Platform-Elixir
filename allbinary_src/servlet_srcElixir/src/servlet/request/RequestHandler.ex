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
# package servlet.request

defmodule RequestHandler do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: HttpServlet
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_init), do: ServletConfig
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

  def jinit(this) do
    HttpServlet.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_init(this, p_config) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(HttpServlet, :jm_init, [this, p_config])
    end)
  end


  def jm_destroy(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_processRequest(this, p_request, p_response) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(p_response, :jm_setContentType, ["text/html"])
            l_out = JR.call(p_response, :jm_getWriter, [])
            l_workflowInterface = RequestWorkFlowFactory.jm_getInstance(p_request, p_response, JR.call(this, :jm_getServletConfig, []), JR.call(this, :jm_getServletContext, []))
            if (l_workflowInterface != nil) do
                JR.call(l_out, :jm_print, [JR.call(l_workflowInterface, :jm_process, [])])
            end
            JR.call(l_out, :jm_flush, [])
            JR.call(l_out, :jm_close, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "LicensingException", LicensingException) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SERVLETERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Servlet LicensingException", this, "processRequest()", JR.lget(f, :e)])
            end
            JR.call(p_response, :jm_sendRedirect, [URLGLOBALS.jstatic_LICENSEERRORPAGE()])
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SERVLETERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Servlet Exception", this, "processRequest()", JR.lget(f, :e)])
            end
            JR.call(p_response, :jm_sendRedirect, [URLGLOBALS.jstatic_ERRORPAGE()])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_doGet(this, p_request, p_response) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_processRequest, [p_request, p_response])
    end)
  end


  def jm_doPost(this, p_request, p_response) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_processRequest, [p_request, p_response])
    end)
  end


  def jm_getServletInfo(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, "WorkFlow Request Handler"})
    end)
  end
end


