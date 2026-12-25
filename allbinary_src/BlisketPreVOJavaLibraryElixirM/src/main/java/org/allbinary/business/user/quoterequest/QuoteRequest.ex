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
# package org.allbinary.business.user.quoterequest

defmodule QuoteRequest do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setUserName), do: String
  def jparam_type(:jm_setProjectInfo), do: String
  def jparam_type(:jm_setUserComments), do: String
  def jparam_type(:jm_setBudget), do: String
  def jparam_type(:jm_setTimeFrame), do: String
  def jparam_type(:jm_setComments), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :id, nil)
    JR.put(this, :userName, nil)
    JR.put(this, :projectInfo, nil)
    JR.put(this, :userComments, nil)
    JR.put(this, :budget, nil)
    JR.put(this, :timeFrame, nil)
    JR.put(this, :comments, nil)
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


  def jnew(p_userName, p_request) when (is_binary(p_userName) or is_nil(p_userName)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_userName, p_request)
    this
  end

  def jinit(this, p_userName, p_request) when (is_binary(p_userName) or is_nil(p_userName)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        l_quoteRequestData = QuoteRequestData.jm_getInstance()
        JR.rput(this, :id, JR.call(QuoteRequestIdGenerator.jnew(), :jm_getNext, []))
        JR.call(this, :jm_setUserName, [p_userName])
        JR.call(this, :jm_setProjectInfo, [JR.call(p_request, :jm_getParameter, [JR.get(l_quoteRequestData, :PROJECT_INFO)])])
        JR.call(this, :jm_setUserComments, [JR.call(p_request, :jm_getParameter, [JR.get(l_quoteRequestData, :CUSTOMER_COMMENTS)])])
        JR.call(this, :jm_setBudget, [JR.call(p_request, :jm_getParameter, [JR.get(l_quoteRequestData, :BUDGET)])])
        JR.call(this, :jm_setTimeFrame, [JR.call(p_request, :jm_getParameter, [JR.get(l_quoteRequestData, :TIMEFRAME)])])
        JR.call(this, :jm_setComments, [JR.call(p_request, :jm_getParameter, [JR.get(l_quoteRequestData, :COMMENTS)])])
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPER)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Created with: " <> JR.str(JR.call(this, :jm_toHashMap, [])), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        end
    end)
  end


  def jnew(p_hashMap) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_hashMap)
    this
  end

  def jinit(this, p_hashMap) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        l_quoteRequestData = QuoteRequestData.jm_getInstance()
        JR.rput(this, :id, JR.call(p_hashMap, :jm_get, [JR.get(l_quoteRequestData, :ID)]))
        JR.call(this, :jm_setUserName, [JR.call(p_hashMap, :jm_get, [UserData.jstatic_USERNAME()])])
        JR.call(this, :jm_setProjectInfo, [JR.call(p_hashMap, :jm_get, [JR.get(l_quoteRequestData, :PROJECT_INFO)])])
        JR.call(this, :jm_setUserComments, [JR.call(p_hashMap, :jm_get, [JR.get(l_quoteRequestData, :CUSTOMER_COMMENTS)])])
        JR.call(this, :jm_setBudget, [JR.call(p_hashMap, :jm_get, [JR.get(l_quoteRequestData, :BUDGET)])])
        JR.call(this, :jm_setTimeFrame, [JR.call(p_hashMap, :jm_get, [JR.get(l_quoteRequestData, :TIMEFRAME)])])
        JR.call(this, :jm_setComments, [JR.call(p_hashMap, :jm_get, [JR.get(l_quoteRequestData, :COMMENTS)])])
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPER)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Created with: " <> JR.str(JR.call(this, :jm_toHashMap, [])), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        end
    end)
  end


  def jm_isValid(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.lset(f, :valid, true)
            if (((JR.get(this, :userName) == nil) || (JR.string_length(JR.get(this, :userName)) < 4)) || (JR.string_length(JR.get(this, :userName)) > 250)) do
                JR.lset(f, :valid, false)
            end
            if (((JR.get(this, :projectInfo) == nil) || (JR.string_length(JR.get(this, :projectInfo)) < 0)) || (JR.string_length(JR.get(this, :projectInfo)) > AbSqlData.jstatic_MAXBLOB())) do
                JR.lset(f, :valid, false)
            end
            if (((JR.get(this, :userComments) == nil) || (JR.string_length(JR.get(this, :userComments)) < 0)) || (JR.string_length(JR.get(this, :userComments)) > AbSqlData.jstatic_MAXBLOB())) do
                JR.lset(f, :valid, false)
            end
            if (((JR.get(this, :budget) == nil) || (JR.string_length(JR.get(this, :budget)) < 0)) || (JR.string_length(JR.get(this, :budget)) > AbSqlData.jstatic_MAXBLOB())) do
                JR.lset(f, :valid, false)
            end
            if (((JR.get(this, :timeFrame) == nil) || (JR.string_length(JR.get(this, :timeFrame)) < 0)) || (JR.string_length(JR.get(this, :timeFrame)) > AbSqlData.jstatic_MAXBLOB())) do
                JR.lset(f, :valid, false)
            end
            if (((JR.get(this, :comments) == nil) || (JR.string_length(JR.get(this, :comments)) < 0)) || (JR.string_length(JR.get(this, :comments)) > AbSqlData.jstatic_MAXBLOB())) do
                JR.lset(f, :valid, false)
            end
            throw({:jreturn, JR.lget(f, :valid)})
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
            if (((JR.get(this, :userName) == nil) || (JR.string_length(JR.get(this, :userName)) < 4)) || (JR.string_length(JR.get(this, :userName)) > 250)) do
                JR.call(l_stringBuffer, :jm_append, ["Please enter a User Name with more than 4 characters.<br>"])
            end
            if (((JR.get(this, :projectInfo) == nil) || (JR.string_length(JR.get(this, :projectInfo)) < 0)) || (JR.string_length(JR.get(this, :projectInfo)) > AbSqlData.jstatic_MAXBLOB())) do
                JR.call(l_stringBuffer, :jm_append, ["Please enter Project Info with less than " <> JR.str(AbSqlData.jstatic_MAXBLOB()) <> " characters.<br>"])
            end
            if (((JR.get(this, :userComments) == nil) || (JR.string_length(JR.get(this, :userComments)) < 0)) || (JR.string_length(JR.get(this, :userComments)) > AbSqlData.jstatic_MAXBLOB())) do
                JR.call(l_stringBuffer, :jm_append, ["Please enter User Comments with less than " <> JR.str(AbSqlData.jstatic_MAXBLOB()) <> " characters.<br>"])
            end
            if (((JR.get(this, :budget) == nil) || (JR.string_length(JR.get(this, :budget)) < 0)) || (JR.string_length(JR.get(this, :budget)) > AbSqlData.jstatic_MAXBLOB())) do
                JR.call(l_stringBuffer, :jm_append, ["Please enter Budget with less than " <> JR.str(AbSqlData.jstatic_MAXBLOB()) <> " characters.<br>"])
            end
            if (((JR.get(this, :timeFrame) == nil) || (JR.string_length(JR.get(this, :timeFrame)) < 0)) || (JR.string_length(JR.get(this, :timeFrame)) > AbSqlData.jstatic_MAXBLOB())) do
                JR.call(l_stringBuffer, :jm_append, ["Please enter time frame with less than " <> JR.str(AbSqlData.jstatic_MAXBLOB()) <> " characters.<br>"])
            end
            if (((JR.get(this, :comments) == nil) || (JR.string_length(JR.get(this, :comments)) < 0)) || (JR.string_length(JR.get(this, :comments)) > AbSqlData.jstatic_MAXBLOB())) do
                JR.call(l_stringBuffer, :jm_append, ["Please enter comments with less than " <> JR.str(AbSqlData.jstatic_MAXBLOB()) <> " characters.<br>"])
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


  def jm_toVector(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_values = BasicArrayListD.jnew()
        JR.call(l_values, :jm_add, [JR.get(this, :id)])
        JR.call(l_values, :jm_add, [JR.get(this, :userName)])
        JR.call(l_values, :jm_add, [JR.get(this, :projectInfo)])
        JR.call(l_values, :jm_add, [JR.get(this, :userComments)])
        JR.call(l_values, :jm_add, [JR.get(this, :budget)])
        JR.call(l_values, :jm_add, [JR.get(this, :timeFrame)])
        JR.call(l_values, :jm_add, [JR.get(this, :comments)])
        l_calendar = J.Calendar.jm_getInstance()
        l_time = JR.new_string(JR.call(JR.call(l_calendar, :jm_getTimeInMillis, []), :jm_toString, []))
        JR.call(l_values, :jm_add, [l_time])
        JR.call(l_values, :jm_add, [l_time])
        throw({:jreturn, l_values})
    end)
  end


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_quoteRequestData = QuoteRequestData.jm_getInstance()
        l_values = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_values, :jm_put, [UserData.jstatic_USERNAME(), JR.get(this, :userName)])
        JR.call(l_values, :jm_put, [JR.get(l_quoteRequestData, :PROJECT_INFO), JR.get(this, :projectInfo)])
        JR.call(l_values, :jm_put, [JR.get(l_quoteRequestData, :CUSTOMER_COMMENTS), JR.get(this, :userComments)])
        JR.call(l_values, :jm_put, [JR.get(l_quoteRequestData, :BUDGET), JR.get(this, :budget)])
        JR.call(l_values, :jm_put, [JR.get(l_quoteRequestData, :TIMEFRAME), JR.get(this, :timeFrame)])
        JR.call(l_values, :jm_put, [JR.get(l_quoteRequestData, :COMMENTS), JR.get(this, :comments)])
        l_calendar = J.Calendar.jm_getInstance()
        l_time = JR.new_string(JR.call(JR.call(l_calendar, :jm_getTimeInMillis, []), :jm_toString, []))
        JR.call(l_values, :jm_put, [JR.get(EntryData.jm_getInstance(), :LASTMODIFIED), l_time])
        throw({:jreturn, l_values})
    end)
  end


  def jm_setUserName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :userName, p_value)
    end)
  end


  def jm_setProjectInfo(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :projectInfo, p_value)
    end)
  end


  def jm_setUserComments(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :userComments, p_value)
    end)
  end


  def jm_setBudget(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :budget, p_value)
    end)
  end


  def jm_setTimeFrame(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :timeFrame, p_value)
    end)
  end


  def jm_setComments(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :comments, p_value)
        l_stringUtil = StringUtil.jm_getInstance()
        if (JR.get(this, :comments) == nil) do
            JR.rput(this, :comments, JR.get(l_stringUtil, :EMPTY_STRING))
        end
    end)
  end


  def jm_getUserName(this) do
    _ = this
    JR.get(this, :userName)
  end


  def jm_getProjectInfo(this) do
    _ = this
    JR.get(this, :projectInfo)
  end


  def jm_getUserComments(this) do
    _ = this
    JR.get(this, :userComments)
  end


  def jm_getBudget(this) do
    _ = this
    JR.get(this, :budget)
  end


  def jm_getTimeFrame(this) do
    _ = this
    JR.get(this, :timeFrame)
  end


  def jm_getComments(this) do
    _ = this
    JR.get(this, :comments)
  end
end


