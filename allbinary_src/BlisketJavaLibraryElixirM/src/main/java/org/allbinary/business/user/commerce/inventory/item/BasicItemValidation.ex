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
# package org.allbinary.business.user.commerce.inventory.item

defmodule BasicItemValidation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Validation
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toValidationInfoNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :MAXWEIGHT, 0)
    JR.put(this, :MAXPRICE, 0)
    JR.put(this, :itemInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :MAXWEIGHT, 14)
        JR.put(this, :MAXPRICE, 14)
        
    nil
  end


  def jnew(p_itemInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_itemInterface)
    this
  end

  def jinit(this, p_itemInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      Validation.jinit(this)
      jinitfields(this)
        JR.rput(this, :itemInterface, p_itemInterface)
    end)
  end


  def jm_isValid(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if (((JR.call(JR.get(this, :itemInterface), :jm_getId, []) == nil) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getId, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getId, []), :jm_length, []) > AbSqlData.jstatic_MAXNUM())) do
                throw({:jreturn, false})
            end
            l_stringValidationUtil = StringValidationUtil.jm_getInstance()
            if ((JR.call(JR.get(this, :itemInterface), :jm_getId, []) != nil) && !JR.call(l_stringValidationUtil, :jm_isNumber, [JR.call(JR.get(this, :itemInterface), :jm_getId, [])])) do
                throw({:jreturn, false})
            end
            if (((JR.call(JR.get(this, :itemInterface), :jm_getNumber, []) == nil) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getNumber, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getNumber, []), :jm_length, []) > AbSqlData.jstatic_MAXNUM())) do
                throw({:jreturn, false})
            end
            if ((JR.call(JR.get(this, :itemInterface), :jm_getNumber, []) != nil) && !JR.call(l_stringValidationUtil, :jm_isNumber, [JR.call(JR.get(this, :itemInterface), :jm_getNumber, [])])) do
                throw({:jreturn, false})
            end
            if (((JR.call(JR.get(this, :itemInterface), :jm_getInBaskets, []) == nil) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getInBaskets, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getInBaskets, []), :jm_length, []) > AbSqlData.jstatic_MAXNUM())) do
                throw({:jreturn, false})
            end
            if ((JR.call(JR.get(this, :itemInterface), :jm_getInBaskets, []) != nil) && !JR.call(l_stringValidationUtil, :jm_isNumber, [JR.call(JR.get(this, :itemInterface), :jm_getInBaskets, [])])) do
                throw({:jreturn, false})
            end
            if (((JR.call(JR.get(this, :itemInterface), :jm_getWeight, []) == nil) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getWeight, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getWeight, []), :jm_length, []) > JR.get(this, :MAXWEIGHT))) do
                throw({:jreturn, false})
            end
            if ((JR.call(JR.get(this, :itemInterface), :jm_getWeight, []) != nil) && !JR.call(l_stringValidationUtil, :jm_isNumber, [JR.call(JR.get(this, :itemInterface), :jm_getWeight, [])])) do
                throw({:jreturn, false})
            end
            if (((JR.call(JR.get(this, :itemInterface), :jm_getEnabled, []) == nil) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getEnabled, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getEnabled, []), :jm_length, []) > AbSqlData.jstatic_MAXSTRING())) do
                throw({:jreturn, false})
            end
            if (((JR.call(JR.get(this, :itemInterface), :jm_getNewOrUsed, []) == nil) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getNewOrUsed, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getNewOrUsed, []), :jm_length, []) > AbSqlData.jstatic_MAXSTRING())) do
                throw({:jreturn, false})
            end
            if (((JR.call(JR.get(this, :itemInterface), :jm_getSummary, []) == nil) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getSummary, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getSummary, []), :jm_length, []) > AbSqlData.jstatic_MAXSTRING())) do
                throw({:jreturn, false})
            end
            if (((JR.call(JR.get(this, :itemInterface), :jm_getDescription, []) == nil) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getDescription, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getDescription, []), :jm_length, []) > AbSqlData.jstatic_MAXBLOB())) do
                throw({:jreturn, false})
            end
            if (((JR.call(JR.get(this, :itemInterface), :jm_getKeywords, []) == nil) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getKeywords, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getKeywords, []), :jm_length, []) > AbSqlData.jstatic_MAXSTRING())) do
                throw({:jreturn, false})
            end
            if (((JR.call(JR.get(this, :itemInterface), :jm_getCategory, []) == nil) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getCategory, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getCategory, []), :jm_length, []) > AbSqlData.jstatic_MAXSTRING())) do
                throw({:jreturn, false})
            end
            if (((JR.call(JR.get(this, :itemInterface), :jm_getType, []) == nil) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getType, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getType, []), :jm_length, []) > AbSqlData.jstatic_MAXSTRING())) do
                throw({:jreturn, false})
            end
            if ((JR.call(JR.get(this, :itemInterface), :jm_getPrice, []) == nil) || !JR.call(JR.call(JR.get(this, :itemInterface), :jm_getPrice, []), :jm_isValid, [])) do
                throw({:jreturn, false})
            end
            if (((JR.call(JR.get(this, :itemInterface), :jm_getCustoms, []) == nil) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getCustoms, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getCustoms, []), :jm_length, []) > AbSqlData.jstatic_MAXNUM())) do
                throw({:jreturn, false})
            end
            if (((JR.call(JR.get(this, :itemInterface), :jm_getDownloads, []) == nil) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getDownloads, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getDownloads, []), :jm_length, []) > AbSqlData.jstatic_MAXNUM())) do
                throw({:jreturn, false})
            end
            if (((JR.call(JR.get(this, :itemInterface), :jm_getGroups, []) == nil) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getGroups, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getGroups, []), :jm_length, []) > AbSqlData.jstatic_MAXNUM())) do
                throw({:jreturn, false})
            end
            if (((JR.call(JR.get(this, :itemInterface), :jm_getOptions, []) == nil) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getOptions, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getOptions, []), :jm_length, []) > AbSqlData.jstatic_MAXNUM())) do
                throw({:jreturn, false})
            end
            if (((JR.call(JR.get(this, :itemInterface), :jm_getPermissions, []) == nil) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getPermissions, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getPermissions, []), :jm_length, []) > AbSqlData.jstatic_MAXNUM())) do
                throw({:jreturn, false})
            end
            if (((JR.call(JR.get(this, :itemInterface), :jm_getSpecials, []) == nil) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getSpecials, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getSpecials, []), :jm_length, []) > AbSqlData.jstatic_MAXNUM())) do
                throw({:jreturn, false})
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
            if (((JR.call(JR.get(this, :itemInterface), :jm_getId, []) == nil) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getId, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getId, []), :jm_length, []) > AbSqlData.jstatic_MAXNUM())) do
                JR.call(l_stringBuffer, :jm_append, ["Id is invalid. Must be number < " <> JR.str(AbSqlData.jstatic_MAXNUM()) <> " and > 0 digits.<br />"])
            end
            l_stringValidationUtil = StringValidationUtil.jm_getInstance()
            if ((JR.call(JR.get(this, :itemInterface), :jm_getId, []) != nil) && !JR.call(l_stringValidationUtil, :jm_isNumber, [JR.call(JR.get(this, :itemInterface), :jm_getId, [])])) do
                JR.call(l_stringBuffer, :jm_append, ["Id is invalid. Must be > 0.<br />"])
            end
            if (((JR.call(JR.get(this, :itemInterface), :jm_getNumber, []) == nil) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getNumber, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getNumber, []), :jm_length, []) > AbSqlData.jstatic_MAXNUM())) do
                JR.call(l_stringBuffer, :jm_append, ["Number of items is invalid. Must be number < " <> JR.str(AbSqlData.jstatic_MAXNUM()) <> " and > 0 digits.<br />"])
            end
            if ((JR.call(JR.get(this, :itemInterface), :jm_getNumber, []) != nil) && !JR.call(l_stringValidationUtil, :jm_isNumber, [JR.call(JR.get(this, :itemInterface), :jm_getNumber, [])])) do
                JR.call(l_stringBuffer, :jm_append, ["Number of items value is not a valid number.<br />"])
            end
            if (((JR.call(JR.get(this, :itemInterface), :jm_getInBaskets, []) == nil) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getInBaskets, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getInBaskets, []), :jm_length, []) > AbSqlData.jstatic_MAXNUM())) do
                JR.call(l_stringBuffer, :jm_append, ["Number in baskets is invalid. Must be < " <> JR.str(AbSqlData.jstatic_MAXNUM()) <> " and > 0 digits.<br />"])
            end
            if ((JR.call(JR.get(this, :itemInterface), :jm_getInBaskets, []) != nil) && !JR.call(l_stringValidationUtil, :jm_isNumber, [JR.call(JR.get(this, :itemInterface), :jm_getInBaskets, [])])) do
                JR.call(l_stringBuffer, :jm_append, ["In Baskets value is not a valid number.<br />"])
            end
            if (((JR.call(JR.get(this, :itemInterface), :jm_getWeight, []) == nil) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getWeight, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getWeight, []), :jm_length, []) > JR.get(this, :MAXWEIGHT))) do
                JR.call(l_stringBuffer, :jm_append, ["Weight value is invalid. Must be < " <> JR.str(JR.get(this, :MAXWEIGHT)) <> " and > 0 digits.<br />"])
            end
            if ((JR.call(JR.get(this, :itemInterface), :jm_getWeight, []) != nil) && !JR.call(l_stringValidationUtil, :jm_isNumber, [JR.call(JR.get(this, :itemInterface), :jm_getWeight, [])])) do
                JR.call(l_stringBuffer, :jm_append, ["Weight value is not a valid number.<br />"])
            end
            if (((JR.call(JR.get(this, :itemInterface), :jm_getEnabled, []) == nil) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getEnabled, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getEnabled, []), :jm_length, []) > AbSqlData.jstatic_MAXSTRING())) do
                JR.call(l_stringBuffer, :jm_append, ["For Sale value is invalid. Must be < " <> JR.str(AbSqlData.jstatic_MAXSTRING()) <> " and > 0 characters long.<br />"])
            end
            if (((JR.call(JR.get(this, :itemInterface), :jm_getNewOrUsed, []) == nil) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getNewOrUsed, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getNewOrUsed, []), :jm_length, []) > AbSqlData.jstatic_MAXSTRING())) do
                JR.call(l_stringBuffer, :jm_append, ["New Or Used value is invalid. Must be < " <> JR.str(AbSqlData.jstatic_MAXSTRING()) <> " and > 0 characters long.<br />"])
            end
            if (((JR.call(JR.get(this, :itemInterface), :jm_getSummary, []) == nil) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getSummary, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getSummary, []), :jm_length, []) > AbSqlData.jstatic_MAXSTRING())) do
                JR.call(l_stringBuffer, :jm_append, ["Summary value is invalid. Must be < " <> JR.str(AbSqlData.jstatic_MAXSTRING()) <> " and > 0 characters long.<br />"])
            end
            if (((JR.call(JR.get(this, :itemInterface), :jm_getDescription, []) == nil) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getDescription, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getDescription, []), :jm_length, []) > AbSqlData.jstatic_MAXBLOB())) do
                JR.call(l_stringBuffer, :jm_append, ["Description value is invalid. Must be < " <> JR.str(AbSqlData.jstatic_MAXBLOB()) <> " and > 0 characters long.<br />"])
            end
            if (((JR.call(JR.get(this, :itemInterface), :jm_getKeywords, []) == nil) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getKeywords, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getKeywords, []), :jm_length, []) > AbSqlData.jstatic_MAXSTRING())) do
                JR.call(l_stringBuffer, :jm_append, ["Keywords value is invalid. Must be < " <> JR.str(AbSqlData.jstatic_MAXSTRING()) <> " and > 0 characters long.<br />"])
            end
            if (((JR.call(JR.get(this, :itemInterface), :jm_getCategory, []) == nil) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getCategory, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getCategory, []), :jm_length, []) > AbSqlData.jstatic_MAXSTRING())) do
                JR.call(l_stringBuffer, :jm_append, ["Category value is invalid. Must be < " <> JR.str(AbSqlData.jstatic_MAXSTRING()) <> " and > 0 characters long.<br />"])
            end
            if (((JR.call(JR.get(this, :itemInterface), :jm_getType, []) == nil) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getType, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getType, []), :jm_length, []) > AbSqlData.jstatic_MAXSTRING())) do
                JR.call(l_stringBuffer, :jm_append, ["Type value is invalid. Must be < " <> JR.str(AbSqlData.jstatic_MAXSTRING()) <> " and > 0 characters long.<br />"])
            end
            if ((JR.call(JR.get(this, :itemInterface), :jm_getPrice, []) == nil) || !JR.call(JR.call(JR.get(this, :itemInterface), :jm_getPrice, []), :jm_isValid, [])) do
                JR.call(l_stringBuffer, :jm_append, ["Price value is invalid. Must be < " <> JR.str(JR.get(this, :MAXPRICE)) <> " and > 0 in length.<br />"])
            end
            if (((JR.call(JR.get(this, :itemInterface), :jm_getCustoms, []) == nil) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getCustoms, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getCustoms, []), :jm_length, []) > AbSqlData.jstatic_MAXNUM())) do
                JR.call(l_stringBuffer, :jm_append, ["Custom items value is invalid. Must be number < " <> JR.str(AbSqlData.jstatic_MAXNUM()) <> " and > 0 digits.<br />"])
            end
            if (((JR.call(JR.get(this, :itemInterface), :jm_getDownloads, []) == nil) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getDownloads, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getDownloads, []), :jm_length, []) > AbSqlData.jstatic_MAXNUM())) do
                JR.call(l_stringBuffer, :jm_append, ["Downloadable item value is invalid. Must be number < " <> JR.str(AbSqlData.jstatic_MAXNUM()) <> " and > 0 digits.<br />"])
            end
            if (((JR.call(JR.get(this, :itemInterface), :jm_getGroups, []) == nil) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getGroups, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getGroups, []), :jm_length, []) > AbSqlData.jstatic_MAXNUM())) do
                JR.call(l_stringBuffer, :jm_append, ["Group item value is invalid. Must be number < " <> JR.str(AbSqlData.jstatic_MAXNUM()) <> " and > 0 digits.<br />"])
            end
            if (((JR.call(JR.get(this, :itemInterface), :jm_getOptions, []) == nil) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getOptions, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getOptions, []), :jm_length, []) > AbSqlData.jstatic_MAXNUM())) do
                JR.call(l_stringBuffer, :jm_append, ["Option item value is invalid. Must be number < " <> JR.str(AbSqlData.jstatic_MAXNUM()) <> " and > 0 digits.<br />"])
            end
            if (((JR.call(JR.get(this, :itemInterface), :jm_getPermissions, []) == nil) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getPermissions, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getPermissions, []), :jm_length, []) > AbSqlData.jstatic_MAXNUM())) do
                JR.call(l_stringBuffer, :jm_append, ["Permission item value is invalid. Must be number < " <> JR.str(AbSqlData.jstatic_MAXNUM()) <> " and > 0 digits.<br />"])
            end
            if (((JR.call(JR.get(this, :itemInterface), :jm_getSpecials, []) == nil) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getSpecials, []), :jm_length, []) < 1)) || (JR.call(JR.call(JR.get(this, :itemInterface), :jm_getSpecials, []), :jm_length, []) > AbSqlData.jstatic_MAXNUM())) do
                JR.call(l_stringBuffer, :jm_append, ["Special item value is invalid. Must be number < " <> JR.str(AbSqlData.jstatic_MAXNUM()) <> " and > 0 digits.<br />"])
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


