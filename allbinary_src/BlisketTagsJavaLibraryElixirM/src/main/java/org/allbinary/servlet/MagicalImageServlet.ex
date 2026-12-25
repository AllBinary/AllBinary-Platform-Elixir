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
# package org.allbinary.servlet

defmodule MagicalImageServlet do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: HttpServlet
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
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

  def jinit(this) do
    HttpServlet.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_processRequest(this, p_request, p_response) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :inputStream, nil)
        try do
            JR.call(BlisketServletUtil.jm_getInstance(), :jm_init, [p_request])
            l_requestURI = JR.call(p_request, :jm_getRequestURI, [])
            l_file = AbFile.jm_createAbFile(JR.str(URLGLOBALS.jm_getWebappPath()) <> JR.str(l_requestURI))
            JR.lset(f, :inputStream, JR.call(CloudStreamUtil.jm_getInstance(), :jm_getFileAnyWhere, [l_file]))
            l_outputStream = J.ByteArrayOutputStream.jnew(8000)
            l_byteArray = JR.call(StreamUtil.jm_getInstance(), :jm_getByteArray, [JR.lget(f, :inputStream), l_outputStream, JR.anew(16384, 0, "B")])
            JR.call(p_response, :jm_setContentType, ["image/jpeg;charset=utf-8"])
            JR.call(JR.call(p_response, :jm_getOutputStream, []), :jm_write, [l_byteArray])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEWERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "processRequest()", JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        after
            JR.call(StreamUtil.jm_getInstance(), :jm_close, [JR.call(p_response, :jm_getOutputStream, [])])
            if !JR.call(StreamUtil.jm_getInstance(), :jm_close, [JR.lget(f, :inputStream)]) do
                JR.call(p_response, :jm_sendError, [HttpServletResponse.jstatic_SC_NOT_FOUND()])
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
        throw({:jreturn, "Serves Up Image From Local or Cloud"})
    end)
  end
end


