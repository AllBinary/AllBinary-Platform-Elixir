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
# package org.allbinary.servlet.file

defmodule DownloadFileServlet do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: HttpServlet
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :DOWNLOAD, nil)
    JR.put(this, :DEFAULT_BUFFER_SIZE, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :DOWNLOAD, "download")
        JR.put(this, :DEFAULT_BUFFER_SIZE, 16384)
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
            l_requestPath = JR.call(p_request, :jm_getRequestURI, [])
            if (l_requestPath == nil) do
                JR.call(p_response, :jm_sendError, [HttpServletResponse.jstatic_SC_NOT_FOUND()])
                throw({:jreturn, nil})
            end
            l_beginIndex = JR.index_of(l_requestPath, JR.get(this, :DOWNLOAD))
            JR.lset(f, :filePath, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
            if (l_beginIndex >= 0) do
                JR.lset(f, :filePath, JR.substring(l_requestPath, JR.int32(l_beginIndex + JR.string_length(JR.get(this, :DOWNLOAD)))))
            else
                JR.call(p_response, :jm_sendError, [HttpServletResponse.jstatic_SC_NOT_FOUND()])
            end
            l_file = AbFile.jm_createAbFile(JR.str(URLGLOBALS.jm_getWebappPath()) <> JR.str(JR.lget(f, :filePath)))
            if !JR.call(l_file, :jm_exists, []) do
                JR.call(p_response, :jm_sendError, [HttpServletResponse.jstatic_SC_NOT_FOUND()])
                throw({:jreturn, nil})
            end
            l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
            l_authenticationHelper = JR.call(AuthenticationHelperFactory.jnew(), :jm_getInstance, [l_hashMap, p_request])
            if JR.call(l_authenticationHelper, :jm_isAuthenticated, []) do
                if JR.call(AuthenticationHelperUtil.jm_getInstance(), :jm_isAuthorized, [l_authenticationHelper, JR.lget(f, :filePath)]) do
                    JR.lset(f, :inputStream, JR.call(CloudStreamUtil.jm_getInstance(), :jm_getFile, [l_file]))
                    JR.lset(f, :contentType, JR.call(JR.implicit(this, __MODULE__, :jm_getServletContext, []), :jm_getMimeType, [JR.call(l_file, :jm_getName, [])]))
                    if (JR.lget(f, :contentType) == nil) do
                        JR.lset(f, :contentType, "application/octet-stream")
                    end
                    JR.call(p_response, :jm_reset, [])
                    JR.call(p_response, :jm_setBufferSize, [JR.get(this, :DEFAULT_BUFFER_SIZE)])
                    JR.call(p_response, :jm_setContentType, [JR.lget(f, :contentType)])
                    JR.call(p_response, :jm_setHeader, ["Content-Length", JR.str(JR.call(l_file, :jm_length, []))])
                    l_stringBuffer = StringMaker.jnew()
                    JR.call(l_stringBuffer, :jm_append, ["attachment; filename=\""])
                    JR.call(l_stringBuffer, :jm_append, [JR.call(l_file, :jm_getName, [])])
                    JR.call(l_stringBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :QUOTE)])
                    JR.call(p_response, :jm_setHeader, ["Content-Disposition", JR.call(l_stringBuffer, :jm_toString, [])])
                    JR.call(StreamUtil.jm_getInstance(), :jm_get, [JR.lget(f, :inputStream), JR.call(p_response, :jm_getOutputStream, []), JR.anew(16348, 0, "B")])
                else
                    JR.call(p_response, :jm_sendError, [HttpServletResponse.jstatic_SC_UNAUTHORIZED(), "You are not Authorized"])
                end
            else
                JR.call(p_response, :jm_sendError, [HttpServletResponse.jstatic_SC_UNAUTHORIZED(), "Please Login"])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEWERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "processRequest()", JR.lget(f, :e)])
            end
            JR.call(p_response, :jm_sendError, [HttpServletResponse.jstatic_SC_NOT_FOUND()])
                    true -> throw({:jexception, jexception})
                end
        after
            JR.call(StreamUtil.jm_getInstance(), :jm_close, [JR.call(p_response, :jm_getOutputStream, [])])
            if !JR.call(StreamUtil.jm_getInstance(), :jm_close, [JR.lget(f, :inputStream)]) do
                nil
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
        throw({:jreturn, "Serves Up Cloud Files"})
    end)
  end
end


