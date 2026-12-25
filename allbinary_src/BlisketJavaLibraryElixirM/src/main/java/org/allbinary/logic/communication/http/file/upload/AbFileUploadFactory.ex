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
# package org.allbinary.logic.communication.http.file.upload

defmodule AbFileUploadFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getFileItemStreamList), do: HttpServletRequest
  def jparam_type(:jm_getFileItemList), do: HttpServletRequest
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(AbFileUploadFactory.jnew()) end)
    end)
    nil
  end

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


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    AbFileUploadFactory.jstatic_instance()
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


  def jm_getFileItemStreamList(this, p_httpServletRequest) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_fileUpload = AbFileUpload.jnew(AbFileItemFactory.jnew())
            l_iterator = JR.call(l_fileUpload, :jm_getItemIterator, [p_httpServletRequest])
            l_items = J.ArrayList.jnew()
            JR.jwhile(fn -> JR.call(l_iterator, :jm_hasNext, []) end, fn ->
                l_fileItemStream = JR.call(l_iterator, :jm_next, [])
                HttpFileUploadUtil.jm_log(l_fileItemStream)
                l_fileItem = AbFileItem.jnew(JR.call(l_fileItemStream, :jm_getName, []), JR.call(l_fileItemStream, :jm_getFieldName, []), JR.call(FileItemUtil.jm_getInstance(), :jm_getBytes, [l_fileItemStream]))
                JR.call(l_items, :jm_add, [l_fileItem])
            end)
            throw({:jreturn, l_items})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPERROR)]) do
                l_commonStrings = CommonStrings.jm_getInstance()
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, "get()", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getFileItemList(this, p_httpServletRequest) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_abFileUpload = AbFileUpload.jnew(AbFileItemFactory.jnew())
            throw({:jreturn, JR.call(l_abFileUpload, :jm_parseRequest, [p_httpServletRequest])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, "get()", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


