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

defmodule UploadFileServlet do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: HttpServlet
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_saveFile), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :requestHashMap, nil)
    JR.put(this, :fileName, nil)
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
        JR.lset(f, :isError, false)
        l_inputStream = nil
        try do
            JR.call(BlisketServletUtil.jm_getInstance(), :jm_init, [p_request])
            JR.rput(this, :requestHashMap, JR.call(MultipartRequestParams.jnew(p_request), :jm_toHashMap, []))
            l_filePath = JR.call(JR.get(this, :requestHashMap), :jm_get, [JR.get(FileUploadData.jm_getInstance(), :UPLOAD_TO_FILE_PATH)])
            if (l_filePath == nil) do
                JR.lset(f, :isError, true)
                JR.call(p_response, :jm_sendError, [HttpServletResponse.jstatic_SC_NOT_FOUND()])
                throw({:jreturn, nil})
            end
            l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
            l_authenticationHelper = JR.call(AuthenticationHelperFactory.jnew(), :jm_getInstance, [l_hashMap, p_request])
            if JR.call(l_authenticationHelper, :jm_isAuthenticated, []) do
                if JR.call(AuthenticationHelperUtil.jm_getInstance(), :jm_isAuthorized, [l_authenticationHelper, l_filePath]) do
                    __MODULE__.jm_saveFile(this, l_filePath)
                    JR.call(p_response, :jm_setContentType, ["text/plain"])
                    JR.call(JR.call(p_response, :jm_getOutputStream, []), :jm_write, [JR.call("OK!", :jm_getBytes, [])])
                else
                    JR.lset(f, :isError, true)
                    JR.call(p_response, :jm_sendError, [HttpServletResponse.jstatic_SC_UNAUTHORIZED(), "You are not Authorized"])
                end
            else
                JR.lset(f, :isError, true)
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
            JR.lset(f, :isError, true)
            JR.call(p_response, :jm_sendError, [HttpServletResponse.jstatic_SC_NOT_FOUND()])
                    true -> throw({:jexception, jexception})
                end
        after
            if !JR.lget(f, :isError) do
                JR.call(StreamUtil.jm_getInstance(), :jm_close, [JR.call(p_response, :jm_getOutputStream, [])])
            end
            if !JR.call(StreamUtil.jm_getInstance(), :jm_close, [l_inputStream]) do
                nil
            end
        end
    end)
  end


  def jm_saveFile(this, p_filePath) when (is_binary(p_filePath) or is_nil(p_filePath)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :filePath, p_filePath)
        JR.lset(f, :fileOutputStream, nil)
        try do
            l_fileItem = JR.call(JR.get(this, :requestHashMap), :jm_get, [JR.get(FileUploadData.jm_getInstance(), :FILE_DATA)])
            if ((l_fileItem != nil) && (JR.call(l_fileItem, :jm_getSize, []) > 1)) do
                JR.rput(this, :fileName, JR.call(HttpRequestUtil.jm_getInstance(), :jm_generateFileName, [JR.call(l_fileItem, :jm_getName, [])]))
                if (String.ends_with?(JR.lget(f, :filePath), "/") || String.ends_with?(JR.lget(f, :filePath), "\\")) do
                    JR.lset(f, :filePath, JR.str(JR.lget(f, :filePath)) <> JR.str(JR.get(this, :fileName)))
                end
                l_file = AbFile.jm_createAbFile(JR.str(URLGLOBALS.jm_getWebappPath()) <> JR.str(JR.lget(f, :filePath)))
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPREQUEST)]) do
                    l_stringBuffer = StringMaker.jnew()
                    JR.call(l_stringBuffer, :jm_append, ["Uploaded File: "])
                    JR.call(l_stringBuffer, :jm_append, [JR.get(this, :fileName)])
                    JR.call(l_stringBuffer, :jm_append, [" New File: "])
                    JR.call(l_stringBuffer, :jm_append, [JR.call(l_file, :jm_getPath, [])])
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "saveFile()"])
                end
                HttpFileUploadUtil.jm_log(l_fileItem)
                l_byteArray = JR.call(l_fileItem, :jm_get, [])
                if JR.call(l_file, :jm_isFile, []) do
                    JR.call(l_file, :jm_delete, [])
                    JR.call(l_file, :jm_createNewFile, [])
                end
                JR.lset(f, :fileOutputStream, AbFileOutputStream.jm_createFromAbFile(l_file))
                JR.call(JR.lget(f, :fileOutputStream), :jm_write, [l_byteArray])
            end
        after
            if (JR.lget(f, :fileOutputStream) != nil) do
                JR.call(JR.lget(f, :fileOutputStream), :jm_close, [])
            end
        end
    end)
  end

  def jm_saveFile(this, a1), do: JR.scall(HttpServlet, :jm_saveFile, [this, a1])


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
        throw({:jreturn, "Upload Cloud Files"})
    end)
  end
end


