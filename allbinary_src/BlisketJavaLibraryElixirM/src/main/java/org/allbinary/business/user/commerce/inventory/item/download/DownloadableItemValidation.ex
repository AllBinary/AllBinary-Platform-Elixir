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
# package org.allbinary.business.user.commerce.inventory.item.download

defmodule DownloadableItemValidation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Validation
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toValidationInfoNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :downloadableItem, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
    nil
  end


  def jnew(p_downloadableItem) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_downloadableItem)
    this
  end

  def jinit(this, p_downloadableItem) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      Validation.jinit(this)
      jinitfields(this)
        JR.rput(this, :downloadableItem, p_downloadableItem)
    end)
  end


  def jm_isValid(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if (((JR.call(JR.get(this, :downloadableItem), :jm_getId, []) == nil) || (JR.call(JR.call(JR.get(this, :downloadableItem), :jm_getId, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :downloadableItem), :jm_getId, []), :jm_length, []) > AbSqlData.jstatic_MAXNUM())) do
                throw({:jreturn, false})
            end
            if ((JR.call(JR.get(this, :downloadableItem), :jm_getId, []) != nil) && !JR.call(StringValidationUtil.jm_getInstance(), :jm_isNumber, [JR.call(JR.get(this, :downloadableItem), :jm_getId, [])])) do
                throw({:jreturn, false})
            end
            if (((JR.call(JR.get(this, :downloadableItem), :jm_getSystem, []) == nil) || (JR.call(JR.call(JR.get(this, :downloadableItem), :jm_getSystem, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :downloadableItem), :jm_getSystem, []), :jm_length, []) > AbSqlData.jstatic_MAXSTRING())) do
                throw({:jreturn, false})
            end
            if (((JR.call(JR.get(this, :downloadableItem), :jm_getPlatform, []) == nil) || (JR.call(JR.call(JR.get(this, :downloadableItem), :jm_getPlatform, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :downloadableItem), :jm_getPlatform, []), :jm_length, []) > AbSqlData.jstatic_MAXSTRING())) do
                throw({:jreturn, false})
            end
            if (((JR.call(JR.get(this, :downloadableItem), :jm_getSpecialName, []) == nil) || (JR.call(JR.call(JR.get(this, :downloadableItem), :jm_getSpecialName, []), :jm_length, []) < 0)) || (JR.call(JR.call(JR.get(this, :downloadableItem), :jm_getSpecialName, []), :jm_length, []) > AbSqlData.jstatic_MAXSTRING())) do
                throw({:jreturn, false})
            end
            if (((JR.call(JR.get(this, :downloadableItem), :jm_getVersion, []) == nil) || (JR.call(JR.call(JR.get(this, :downloadableItem), :jm_getVersion, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :downloadableItem), :jm_getVersion, []), :jm_length, []) > AbSqlData.jstatic_MAXSTRING())) do
                throw({:jreturn, false})
            end
            if (((JR.call(JR.get(this, :downloadableItem), :jm_getChanges, []) == nil) || (JR.call(JR.call(JR.get(this, :downloadableItem), :jm_getChanges, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :downloadableItem), :jm_getChanges, []), :jm_length, []) > AbSqlData.jstatic_MAXBLOB())) do
                throw({:jreturn, false})
            end
            if (JR.call(JR.get(this, :downloadableItem), :jm_getSize, []) == nil) do
                throw({:jreturn, false})
            else
                JR.lset(f, :size, JR.call(JR.call(JR.get(this, :downloadableItem), :jm_getSize, []), :jm_toString, []))
                if ((JR.string_length(JR.lget(f, :size)) < 1) || (JR.string_length(JR.lget(f, :size)) > AbSqlData.jstatic_MAXNUM())) do
                    throw({:jreturn, false})
                end
            end
            if (JR.call(JR.get(this, :downloadableItem), :jm_getValidTime, []) == nil) do
                throw({:jreturn, false})
            else
                JR.lset(f, :size, JR.call(JR.call(JR.get(this, :downloadableItem), :jm_getValidTime, []), :jm_toString, []))
                if ((JR.string_length(JR.lget(f, :size)) < 1) || (JR.string_length(JR.lget(f, :size)) > AbSqlData.jstatic_MAXNUM())) do
                    throw({:jreturn, false})
                end
            end
            if (JR.call(JR.get(this, :downloadableItem), :jm_getRetries, []) == nil) do
                throw({:jreturn, false})
            else
                JR.lset(f, :size, JR.call(JR.call(JR.get(this, :downloadableItem), :jm_getRetries, []), :jm_toString, []))
                if ((JR.string_length(JR.lget(f, :size)) < 1) || (JR.string_length(JR.lget(f, :size)) > AbSqlData.jstatic_MAXNUM())) do
                    throw({:jreturn, false})
                end
            end
            throw({:jreturn, true})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Failed to validate form", this, JR.get(JR.get(this, :commonStrings), :IS_VALID), JR.lget(f, :e)])
            end
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_validationInfo(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_stringBuffer = StringMaker.jnew()
            if (((JR.call(JR.get(this, :downloadableItem), :jm_getId, []) == nil) || (JR.call(JR.call(JR.get(this, :downloadableItem), :jm_getId, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :downloadableItem), :jm_getId, []), :jm_length, []) > AbSqlData.jstatic_MAXNUM())) do
                JR.call(l_stringBuffer, :jm_append, ["Id is invalid. Must be number < "])
                JR.call(l_stringBuffer, :jm_appendint, [AbSqlData.jstatic_MAXNUM()])
                JR.call(l_stringBuffer, :jm_append, [" and > 0 digits.<br/>"])
            end
            if ((JR.call(JR.get(this, :downloadableItem), :jm_getId, []) != nil) && !JR.call(StringValidationUtil.jm_getInstance(), :jm_isNumber, [JR.call(JR.get(this, :downloadableItem), :jm_getId, [])])) do
                JR.call(l_stringBuffer, :jm_append, ["Id is invalid. Must be > 0.<br/>"])
            end
            if (((JR.call(JR.get(this, :downloadableItem), :jm_getSystem, []) == nil) || (JR.call(JR.call(JR.get(this, :downloadableItem), :jm_getSystem, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :downloadableItem), :jm_getSystem, []), :jm_length, []) > AbSqlData.jstatic_MAXSTRING())) do
                JR.call(l_stringBuffer, :jm_append, ["System value is invalid. Must be < "])
                JR.call(l_stringBuffer, :jm_appendint, [AbSqlData.jstatic_MAXSTRING()])
                JR.call(l_stringBuffer, :jm_append, [" and > 0 characters long.<br/>"])
            end
            if (((JR.call(JR.get(this, :downloadableItem), :jm_getPlatform, []) == nil) || (JR.call(JR.call(JR.get(this, :downloadableItem), :jm_getPlatform, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :downloadableItem), :jm_getPlatform, []), :jm_length, []) > AbSqlData.jstatic_MAXSTRING())) do
                JR.call(l_stringBuffer, :jm_append, ["Platform value is invalid. Must be < "])
                JR.call(l_stringBuffer, :jm_appendint, [AbSqlData.jstatic_MAXSTRING()])
                JR.call(l_stringBuffer, :jm_append, [" and > 0 characters long.<br/>"])
            end
            if (((JR.call(JR.get(this, :downloadableItem), :jm_getSpecialName, []) == nil) || (JR.call(JR.call(JR.get(this, :downloadableItem), :jm_getSpecialName, []), :jm_length, []) < 0)) || (JR.call(JR.call(JR.get(this, :downloadableItem), :jm_getSpecialName, []), :jm_length, []) > AbSqlData.jstatic_MAXSTRING())) do
                JR.call(l_stringBuffer, :jm_append, ["Special Name value is invalid. Must be < "])
                JR.call(l_stringBuffer, :jm_appendint, [AbSqlData.jstatic_MAXSTRING()])
                JR.call(l_stringBuffer, :jm_append, [" and > 0 characters long.<br/>"])
            end
            if (((JR.call(JR.get(this, :downloadableItem), :jm_getVersion, []) == nil) || (JR.call(JR.call(JR.get(this, :downloadableItem), :jm_getVersion, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :downloadableItem), :jm_getVersion, []), :jm_length, []) > AbSqlData.jstatic_MAXSTRING())) do
                JR.call(l_stringBuffer, :jm_append, ["Version value is invalid. Must be < "])
                JR.call(l_stringBuffer, :jm_appendint, [AbSqlData.jstatic_MAXSTRING()])
                JR.call(l_stringBuffer, :jm_append, [" and > 0 characters long.<br/>"])
            end
            if (((JR.call(JR.get(this, :downloadableItem), :jm_getChanges, []) == nil) || (JR.call(JR.call(JR.get(this, :downloadableItem), :jm_getChanges, []), :jm_length, []) < 0)) || (JR.call(JR.call(JR.get(this, :downloadableItem), :jm_getChanges, []), :jm_length, []) > AbSqlData.jstatic_MAXBLOB())) do
                JR.call(l_stringBuffer, :jm_append, ["Changes value is invalid. Must be < "])
                JR.call(l_stringBuffer, :jm_appendint, [AbSqlData.jstatic_MAXBLOB()])
                JR.call(l_stringBuffer, :jm_append, [" and >= 0 characters long.<br/>"])
            end
            if (JR.call(JR.get(this, :downloadableItem), :jm_getSize, []) == nil) do
                JR.call(l_stringBuffer, :jm_append, ["File Size is null"])
            else
                JR.lset(f, :size, JR.call(JR.call(JR.get(this, :downloadableItem), :jm_getSize, []), :jm_toString, []))
                if ((JR.string_length(JR.lget(f, :size)) < 1) || (JR.string_length(JR.lget(f, :size)) > AbSqlData.jstatic_MAXNUM())) do
                    JR.call(l_stringBuffer, :jm_append, ["File Size is invalid. Must be number < "])
                    JR.call(l_stringBuffer, :jm_appendint, [AbSqlData.jstatic_MAXNUM()])
                    JR.call(l_stringBuffer, :jm_append, [" and > 0 digits.<br/>"])
                end
            end
            if (JR.call(JR.get(this, :downloadableItem), :jm_getValidTime, []) == nil) do
                JR.call(l_stringBuffer, :jm_append, ["Valid Time is null"])
            else
                JR.lset(f, :size, JR.call(JR.call(JR.get(this, :downloadableItem), :jm_getValidTime, []), :jm_toString, []))
                if ((JR.string_length(JR.lget(f, :size)) < 1) || (JR.string_length(JR.lget(f, :size)) > AbSqlData.jstatic_MAXNUM())) do
                    JR.call(l_stringBuffer, :jm_append, ["Valid Time is invalid. Must be number < "])
                    JR.call(l_stringBuffer, :jm_appendint, [AbSqlData.jstatic_MAXNUM()])
                    JR.call(l_stringBuffer, :jm_append, [" and > 0 digits.<br/>"])
                end
            end
            if (JR.call(JR.get(this, :downloadableItem), :jm_getRetries, []) == nil) do
                JR.call(l_stringBuffer, :jm_append, ["Retries is null"])
            else
                JR.lset(f, :size, JR.call(JR.call(JR.get(this, :downloadableItem), :jm_getRetries, []), :jm_toString, []))
                if ((JR.string_length(JR.lget(f, :size)) < 1) || (JR.string_length(JR.lget(f, :size)) > AbSqlData.jstatic_MAXNUM())) do
                    JR.call(l_stringBuffer, :jm_append, ["Retries is invalid. Must be number < "])
                    JR.call(l_stringBuffer, :jm_appendint, [AbSqlData.jstatic_MAXNUM()])
                    JR.call(l_stringBuffer, :jm_append, [" and > 0 digits.<br/>"])
                end
            end
            throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Failed to generate validation error info", this, "validationInfo()", JR.lget(f, :e)])
            end
            throw({:jreturn, "Error Validating Form"})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_toValidationInfoDoc(this) do
    _ = this
    nil
  end


  def jm_toValidationInfoNode(this, p_document) do
    _ = this
    nil
  end
end


