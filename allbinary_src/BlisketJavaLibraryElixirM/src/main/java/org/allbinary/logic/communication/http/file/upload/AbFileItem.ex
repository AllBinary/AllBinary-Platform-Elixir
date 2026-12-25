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

defmodule AbFileItem do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [FileItem]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getString), do: String
  def jparam_type(:jm_setFieldName), do: String
  def jparam_type(:jm_setHeaders), do: FileItemHeaders
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :name, nil)
    JR.put(this, :fieldName, nil)
    JR.put(this, :byteArray, nil)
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


  def jnew(p_name, p_fieldName, p_byteArray) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_fieldName) or is_nil(p_fieldName)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_fieldName, p_byteArray)
    this
  end

  def jinit(this, p_name, p_fieldName, p_byteArray) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_fieldName) or is_nil(p_fieldName)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :name, p_name)
        JR.rput(this, :fieldName, p_fieldName)
        JR.rput(this, :byteArray, p_byteArray)
    end)
  end


  def jm_getInputStream(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("IOException", JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED))})
    end)
  end


  def jm_getContentType(this) do
    _ = this
    nil
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end


  def jm_isInMemory(this) do
    _ = this
    true
  end


  def jm_getSize(this) do
    _ = this
    JR.alength(JR.get(this, :byteArray))
  end


  def jm_get(this) do
    _ = this
    JR.get(this, :byteArray)
  end


  def jm_getString(this, p_encoding) when (is_binary(p_encoding) or is_nil(p_encoding)) do
    _ = this
    JR.from_chars(JR.get(this, :byteArray), p_encoding)
  end


  def jm_getString(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            throw({:jreturn, JR.call(FileItemUtil.jm_getInstance(), :jm_getString, [JR.get(this, :byteArray)])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "getString", JR.lget(f, :e)])
            end
            throw({:jreturn, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_write(this, p_file) do
    cond do
      JR.instance_of(p_file, J.File) -> jm_write__LFile_2(this, p_file)
      true -> jm_write__LAbFile_2(this, p_file)
    end
  end

  # Java overload write(AbFile file) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_write__LFile_2(this, p_file) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED))})
    end)
  end

  def jm_write__LAbFile_2(this, p_file) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED))})
    end)
  end



  def jm_delete(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        ForcedLogUtil.jm_log(JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED), "delete()")
    end)
  end


  def jm_getFieldName(this) do
    _ = this
    JR.get(this, :fieldName)
  end


  def jm_setFieldName(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :fieldName, p_name)
    end)
  end


  def jm_isFormField(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [JR.get(this, :fieldName)]) do
            throw({:jreturn, false})
        else
            throw({:jreturn, true})
        end
    end)
  end


  def jm_setFormField(this, p_state) when is_boolean(p_state) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getOutputStream(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("IOException", JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED))})
    end)
  end


  def jm_getHeaders(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED))})
    end)
  end


  def jm_setHeaders(this, p_fih) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED))})
    end)
  end
end


