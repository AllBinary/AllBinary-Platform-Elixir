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

defmodule HttpFileUploadUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(:jm_log, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isValid), do: JObject
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(HttpFileUploadUtil.jnew()) end)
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
    HttpFileUploadUtil.jstatic_instance()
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


  def jm_isValid(this, p_anyType) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((p_anyType != nil) && !(JR.instance_of(p_anyType, String))) do
            if JR.instance_of(p_anyType, FileItem) do
                throw({:jreturn, true})
            else
                throw({:jexception, JR.exception("Exception", "Object Not Instance Of FileItem but is: " <> JR.str(ClassUtil.jm_viewAll(p_anyType, JR.get(CommonSeps.jm_getInstance(), :NEW_LINE))))})
            end
        end
        throw({:jreturn, false})
    end)
  end


  def jm_log(p_fileItem) do
    cond do
      JR.instance_of(p_fileItem, FileItemStream) -> jm_log__LFileItemStream_2(p_fileItem)
      true -> jm_log__LFileItem_2(p_fileItem)
    end
  end

  # Java overload log(FileItem fileItem) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_log__LFileItemStream_2(p_fileItem) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        l_logUtil = LogUtil.jm_getInstance()
        l_stringBuffer = StringMaker.jnew()
        l_commonSeps = CommonSeps.jm_getInstance()
        JR.call(l_stringBuffer, :jm_append, ["FileItem Log:"])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :NEW_LINE)])
        JR.call(l_stringBuffer, :jm_append, ["Content Type:"])
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_fileItem, :jm_getContentType, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :NEW_LINE)])
        JR.call(l_stringBuffer, :jm_append, ["Field Name:"])
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_fileItem, :jm_getFieldName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :NEW_LINE)])
        JR.call(l_stringBuffer, :jm_append, ["Name:"])
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_fileItem, :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :NEW_LINE)])
        JR.call(l_stringBuffer, :jm_append, ["Size:"])
        JR.call(l_stringBuffer, :jm_append, [" Not Calculated Yet"])
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTP)]) do
            JR.call(l_logUtil, :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), HttpFileUploadUtil.jm_getInstance(), "log()"])
        end
    end)
  end

  def jm_log__LFileItem_2(p_fileItem) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        l_logUtil = LogUtil.jm_getInstance()
        l_stringBuffer = StringMaker.jnew()
        l_commonSeps = CommonSeps.jm_getInstance()
        JR.call(l_stringBuffer, :jm_append, ["FileItem Log:"])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :NEW_LINE)])
        JR.call(l_stringBuffer, :jm_append, ["Content Type:"])
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_fileItem, :jm_getContentType, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :NEW_LINE)])
        JR.call(l_stringBuffer, :jm_append, ["Field Name:"])
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_fileItem, :jm_getFieldName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :NEW_LINE)])
        JR.call(l_stringBuffer, :jm_append, ["Name:"])
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_fileItem, :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :NEW_LINE)])
        JR.call(l_stringBuffer, :jm_append, ["Size:"])
        JR.call(l_stringBuffer, :jm_appendlong, [JR.call(p_fileItem, :jm_getSize, [])])
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPREQUEST)]) do
            JR.call(l_logUtil, :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), HttpFileUploadUtil.jm_getInstance(), "log()"])
        end
    end)
  end

end


