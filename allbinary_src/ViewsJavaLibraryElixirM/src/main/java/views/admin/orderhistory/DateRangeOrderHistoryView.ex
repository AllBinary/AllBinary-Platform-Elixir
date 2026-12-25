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
# package views.admin.orderhistory

defmodule DateRangeOrderHistoryView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: HttpStoreComponentView
  def jinterfaces(), do: [ValidationComponentInterface, DomNodeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(:jm_toValidationInfoNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :VIEWALLORDERS, nil)
    JR.put(this, :VIEWORDERSINLASTHOUR, nil)
    JR.put(this, :VIEWORDERSINLASTDAY, nil)
    JR.put(this, :VIEWORDERSINLASTWEEK, nil)
    JR.put(this, :VIEWORDERSINLAST30DAYS, nil)
    JR.put(this, :request, nil)
    JR.put(this, :shipped, nil)
    JR.put(this, :partiallyShipped, nil)
    JR.put(this, :processing, nil)
    JR.put(this, :preprocessing, nil)
    JR.put(this, :cancelled, nil)
    JR.put(this, :dateType, nil)
    JR.put(this, :toDate, nil)
    JR.put(this, :fromDate, nil)
    JR.put(this, :fromYear, nil)
    JR.put(this, :fromMonth, nil)
    JR.put(this, :fromDay, nil)
    JR.put(this, :fromHour, nil)
    JR.put(this, :toYear, nil)
    JR.put(this, :toMonth, nil)
    JR.put(this, :toDay, nil)
    JR.put(this, :toHour, nil)
    JR.put(this, :command, nil)
    JR.put(this, :ON, nil)
    JR.put(this, :MAXLEN, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :VIEWALLORDERS, "View All")
        JR.rput(this, :VIEWORDERSINLASTHOUR, "Last Hour")
        JR.rput(this, :VIEWORDERSINLASTDAY, "Last Day")
        JR.rput(this, :VIEWORDERSINLASTWEEK, "Last Week")
        JR.rput(this, :VIEWORDERSINLAST30DAYS, "30 Days")
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        JR.rput(this, :ON, "on")
        JR.put(this, :MAXLEN, 15)
    nil
  end


  def jnew(p_transformInfoInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_transformInfoInterface)
    this
  end

  def jinit(this, p_transformInfoInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        HttpStoreComponentView.jinit(this, p_transformInfoInterface)
        DateRangeOrderHistoryView.jinitfields(this)
        JR.rput(this, :request, JR.call(JR.call(this, :jm_getPageContext, []), :jm_getRequest, []))
        __MODULE__.jm_getFormData(this)
    end)
  end


  def jm_getFormData(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :dateType, JR.call(JR.get(this, :request), :jm_getParameter, [OrderHistoryData.jstatic_DATETYPE()]))
        JR.rput(this, :preprocessing, JR.call(JR.get(this, :request), :jm_getParameter, [OrderHistoryData.jstatic_PREPROCESSINGNAME()]))
        JR.rput(this, :shipped, JR.call(JR.get(this, :request), :jm_getParameter, [OrderHistoryData.jstatic_SHIPPEDNAME()]))
        JR.rput(this, :partiallyShipped, JR.call(JR.get(this, :request), :jm_getParameter, [OrderHistoryData.jstatic_PARTIALLYSHIPPEDNAME()]))
        JR.rput(this, :processing, JR.call(JR.get(this, :request), :jm_getParameter, [OrderHistoryData.jstatic_PROCESSINGNAME()]))
        JR.rput(this, :cancelled, JR.call(JR.get(this, :request), :jm_getParameter, [OrderHistoryData.jstatic_CANCELLEDNAME()]))
        JR.rput(this, :fromYear, JR.call(JR.get(this, :request), :jm_getParameter, [OrderHistoryData.jstatic_FROMYEAR()]))
        JR.rput(this, :fromMonth, JR.call(JR.get(this, :request), :jm_getParameter, [OrderHistoryData.jstatic_FROMMONTH()]))
        JR.rput(this, :fromDay, JR.call(JR.get(this, :request), :jm_getParameter, [OrderHistoryData.jstatic_FROMDAY()]))
        JR.rput(this, :fromHour, JR.call(JR.get(this, :request), :jm_getParameter, [OrderHistoryData.jstatic_FROMHOUR()]))
        JR.rput(this, :toYear, JR.call(JR.get(this, :request), :jm_getParameter, [OrderHistoryData.jstatic_TOYEAR()]))
        JR.rput(this, :toMonth, JR.call(JR.get(this, :request), :jm_getParameter, [OrderHistoryData.jstatic_TOMONTH()]))
        JR.rput(this, :toDay, JR.call(JR.get(this, :request), :jm_getParameter, [OrderHistoryData.jstatic_TODAY()]))
        JR.rput(this, :toHour, JR.call(JR.get(this, :request), :jm_getParameter, [OrderHistoryData.jstatic_TOHOUR()]))
        JR.rput(this, :command, JR.call(JR.get(this, :request), :jm_getParameter, [GLOBALS2.jstatic_ADMINCOMMAND()]))
    end)
  end


  def jm_addDomNodeInterfaces(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_addDomNodeInterface, [this])
    end)
  end


  def jm_view(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(this, :jm_addDomNodeInterfaces, [])
            throw({:jreturn, JR.scall(HttpStoreComponentView, :jm_view, [this])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "view()", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                l_stringBuffer = StringMaker.jnew()
                JR.call(l_stringBuffer, :jm_append, ["Attempt to View orders in (fromDate="])
                JR.call(l_stringBuffer, :jm_append, [JR.get(this, :fromDate)])
                JR.call(l_stringBuffer, :jm_append, [",toDate="])
                JR.call(l_stringBuffer, :jm_append, [JR.get(this, :toDate)])
                JR.call(l_stringBuffer, :jm_append, [") and status"])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "view"])
            end
            l_node = JR.call(p_document, :jm_createElement, [OrderData.jstatic_ORDERS()])
            if ((JR.get(this, :preprocessing) != nil) && (JR.call(JR.get(this, :preprocessing), :jm_compareTo, [JR.get(this, :ON)]) == 0)) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Adding Preprocessing Orders", this, "toXmlNode"])
                end
                JR.lset(f, :orderHistoryVector, JR.call(OrderHistoryEntityFactory.jm_getInstance(), :jm_getOrders, [OrderHistoryData.jstatic_PREPROCESSING(), JR.get(this, :fromDate), JR.get(this, :toDate)]))
                JR.lset(f, :size, JR.call(JR.lget(f, :orderHistoryVector), :jm_size, []))
                (jloop_n78606 = fn jloop_n78606, l_index ->
                  if (l_index < JR.lget(f, :size)) do
                    JR.lset(f, :orderHistory, JR.call(JR.lget(f, :orderHistoryVector), :jm_get, [l_index]))
                    JR.call(l_node, :jm_appendChild, [JR.call(JR.lget(f, :orderHistory), :jm_toXmlNode, [p_document])])
                    jloop_n78606.(jloop_n78606, JR.int32(l_index + 1))
                  end
                end
                jloop_n78606.(jloop_n78606, 0))
            end
            if ((JR.get(this, :shipped) != nil) && (JR.call(JR.get(this, :shipped), :jm_compareTo, [JR.get(this, :ON)]) == 0)) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Adding Shipped Orders", this, "toXmlNode"])
                end
                JR.lset(f, :orderHistoryVector, JR.call(OrderHistoryEntityFactory.jm_getInstance(), :jm_getOrders, [OrderHistoryData.jstatic_SHIPPED(), JR.get(this, :fromDate), JR.get(this, :toDate)]))
                JR.lset(f, :size, JR.call(JR.lget(f, :orderHistoryVector), :jm_size, []))
                (jloop_n79108 = fn jloop_n79108, l_index ->
                  if (l_index < JR.lget(f, :size)) do
                    JR.lset(f, :orderHistory, JR.call(JR.lget(f, :orderHistoryVector), :jm_get, [l_index]))
                    JR.call(l_node, :jm_appendChild, [JR.call(JR.lget(f, :orderHistory), :jm_toXmlNode, [p_document])])
                    jloop_n79108.(jloop_n79108, JR.int32(l_index + 1))
                  end
                end
                jloop_n79108.(jloop_n79108, 0))
            end
            if ((JR.get(this, :partiallyShipped) != nil) && (JR.call(JR.get(this, :partiallyShipped), :jm_compareTo, [JR.get(this, :ON)]) == 0)) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Adding Partially Shipped Orders", this, "toDomNode"])
                end
                JR.lset(f, :orderHistoryVector, JR.call(OrderHistoryEntityFactory.jm_getInstance(), :jm_getOrders, [OrderHistoryData.jstatic_PARTIALLYSHIPPED(), JR.get(this, :fromDate), JR.get(this, :toDate)]))
                JR.lset(f, :size, JR.call(JR.lget(f, :orderHistoryVector), :jm_size, []))
                (jloop_n79606 = fn jloop_n79606, l_index ->
                  if (l_index < JR.lget(f, :size)) do
                    JR.lset(f, :orderHistory, JR.call(JR.lget(f, :orderHistoryVector), :jm_get, [l_index]))
                    JR.call(l_node, :jm_appendChild, [JR.call(JR.lget(f, :orderHistory), :jm_toXmlNode, [p_document])])
                    jloop_n79606.(jloop_n79606, JR.int32(l_index + 1))
                  end
                end
                jloop_n79606.(jloop_n79606, 0))
            end
            if ((JR.get(this, :processing) != nil) && (JR.call(JR.get(this, :processing), :jm_compareTo, [JR.get(this, :ON)]) == 0)) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Adding Processing Orders", this, "toXmlNode"])
                end
                JR.lset(f, :orderHistoryVector, JR.call(OrderHistoryEntityFactory.jm_getInstance(), :jm_getOrders, [OrderHistoryData.jstatic_PROCESSING(), JR.get(this, :fromDate), JR.get(this, :toDate)]))
                JR.lset(f, :size, JR.call(JR.lget(f, :orderHistoryVector), :jm_size, []))
                (jloop_n80104 = fn jloop_n80104, l_index ->
                  if (l_index < JR.lget(f, :size)) do
                    JR.lset(f, :orderHistory, JR.call(JR.lget(f, :orderHistoryVector), :jm_get, [l_index]))
                    JR.call(l_node, :jm_appendChild, [JR.call(JR.lget(f, :orderHistory), :jm_toXmlNode, [p_document])])
                    jloop_n80104.(jloop_n80104, JR.int32(l_index + 1))
                  end
                end
                jloop_n80104.(jloop_n80104, 0))
            end
            if ((JR.get(this, :cancelled) != nil) && (JR.call(JR.get(this, :cancelled), :jm_compareTo, [JR.get(this, :ON)]) == 0)) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Adding Cancelled Orders", this, "view"])
                end
                JR.lset(f, :orderHistoryVector, JR.call(OrderHistoryEntityFactory.jm_getInstance(), :jm_getOrders, [OrderHistoryData.jstatic_CANCELLED(), JR.get(this, :fromDate), JR.get(this, :toDate)]))
                JR.lset(f, :size, JR.call(JR.lget(f, :orderHistoryVector), :jm_size, []))
                (jloop_n80602 = fn jloop_n80602, l_index ->
                  if (l_index < JR.lget(f, :size)) do
                    JR.lset(f, :orderHistory, JR.call(JR.lget(f, :orderHistoryVector), :jm_get, [l_index]))
                    JR.call(l_node, :jm_appendChild, [JR.call(JR.lget(f, :orderHistory), :jm_toXmlNode, [p_document])])
                    jloop_n80602.(jloop_n80602, JR.int32(l_index + 1))
                  end
                end
                jloop_n80602.(jloop_n80602, 0))
            end
            JR.call(l_node, :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(p_document, OrderHistoryData.jstatic_PREPROCESSINGNAME(), OrderHistoryData.jstatic_PREPROCESSING())])
            JR.call(l_node, :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(p_document, OrderHistoryData.jstatic_PROCESSINGNAME(), OrderHistoryData.jstatic_PROCESSING())])
            JR.call(l_node, :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(p_document, OrderHistoryData.jstatic_CANCELLEDNAME(), OrderHistoryData.jstatic_CANCELLED())])
            JR.call(l_node, :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(p_document, OrderHistoryData.jstatic_PARTIALLYSHIPPEDNAME(), OrderHistoryData.jstatic_PARTIALLYSHIPPED())])
            JR.call(l_node, :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(p_document, OrderHistoryData.jstatic_SHIPPEDNAME(), OrderHistoryData.jstatic_SHIPPED())])
            JR.call(l_node, :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(p_document, GLOBALS2.jstatic_VIEWNAME(), GLOBALS2.jstatic_VIEW())])
            throw({:jreturn, l_node})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :XSLLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, "toXmlNode", JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_isValid(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.lset(f, :isValid, true)
            if ((JR.get(this, :dateType) == nil) || (((JR.call(JR.get(this, :dateType), :jm_compareTo, [OrderHistoryData.jstatic_TYPELONG()]) != 0) && (JR.call(JR.get(this, :dateType), :jm_compareTo, [OrderHistoryData.jstatic_TYPECAESAR()]) != 0)))) do
                JR.lset(f, :isValid, false)
            end
            if (JR.get(this, :dateType) != nil) do
                if (JR.call(JR.get(this, :dateType), :jm_compareTo, [OrderHistoryData.jstatic_TYPELONG()]) == 0) do
                    JR.lset(f, :calendar, J.Calendar.jm_getInstance())
                    l_currentTime = JR.call(JR.lget(f, :calendar), :jm_getTimeInMillis, [])
                    JR.lset(f, :rangeDate, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
                    if (JR.call(JR.get(this, :command), :jm_compareTo, [JR.get(this, :VIEWORDERSINLASTHOUR)]) == 0) do
                        l_oneHour = JR.int64(JR.int64(60 * 60) * 1000)
                        JR.lset(f, :rangeDate, JR.call(l_oneHour, :jm_toString, []))
                    else
                        if (JR.call(JR.get(this, :command), :jm_compareTo, [JR.get(this, :VIEWORDERSINLASTDAY)]) == 0) do
                        l_oneDay = JR.int64(JR.int64(JR.int64(24 * 60) * 60) * 1000)
                        JR.lset(f, :rangeDate, JR.call(l_oneDay, :jm_toString, []))
                    else
                        if (JR.call(JR.get(this, :command), :jm_compareTo, [JR.get(this, :VIEWORDERSINLASTWEEK)]) == 0) do
                        l_oneWeek = JR.int64(JR.int64(JR.int64(JR.int64(7 * 24) * 60) * 60) * 1000)
                        JR.lset(f, :rangeDate, JR.call(l_oneWeek, :jm_toString, []))
                    else
                        if (JR.call(JR.get(this, :command), :jm_compareTo, [JR.get(this, :VIEWORDERSINLAST30DAYS)]) == 0) do
                        l_thirtyDays = JR.int64(JR.int64(JR.int64(JR.int64(30 * 24) * 60) * 60) * 1000)
                        JR.lset(f, :rangeDate, JR.call(l_thirtyDays, :jm_toString, []))
                    else
                        if (JR.call(JR.get(this, :command), :jm_compareTo, [JR.get(this, :VIEWALLORDERS)]) == 0) do
                        JR.lset(f, :rangeDate, JR.call(l_currentTime, :jm_toString, []))
                    end
                    end
                    end
                    end
                    end
                    l_rangeDateLong = JR.call(JR.lget(f, :rangeDate), :jm_longValue, [])
                    JR.rput(this, :fromDate, JR.call(JR.int64(l_currentTime - l_rangeDateLong), :jm_toString, []))
                    l_time = JR.new_string(JR.call(l_currentTime, :jm_toString, []))
                    JR.rput(this, :toDate, l_time)
                else
                    if (JR.call(JR.get(this, :dateType), :jm_compareTo, [OrderHistoryData.jstatic_TYPECAESAR()]) == 0) do
                    JR.lset(f, :calendar, J.Calendar.jm_getInstance())
                    JR.call(TimeUtil.jm_getInstance(), :jm_setCalendar, [JR.lget(f, :calendar), JR.get(this, :fromYear), JR.get(this, :fromMonth), JR.get(this, :fromDay), JR.get(this, :fromHour)])
                    JR.rput(this, :fromDate, JR.call(JR.call(JR.lget(f, :calendar), :jm_getTimeInMillis, []), :jm_toString, []))
                    JR.call(TimeUtil.jm_getInstance(), :jm_setCalendar, [JR.lget(f, :calendar), JR.get(this, :toYear), JR.get(this, :toMonth), JR.get(this, :toDay), JR.get(this, :toHour)])
                    JR.rput(this, :toDate, JR.call(JR.call(JR.lget(f, :calendar), :jm_getTimeInMillis, []), :jm_toString, []))
                end
                end
                if (JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [JR.get(this, :toDate)]) || (JR.string_length(JR.get(this, :toDate)) > JR.get(this, :MAXLEN))) do
                    JR.lset(f, :isValid, false)
                end
                if (JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [JR.get(this, :fromDate)]) || (JR.string_length(JR.get(this, :fromDate)) > JR.get(this, :MAXLEN))) do
                    JR.lset(f, :isValid, false)
                end
            end
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                l_stringBuffer = StringMaker.jnew()
                JR.call(l_stringBuffer, :jm_append, ["Attempt to View orders in (fromDate="])
                JR.call(l_stringBuffer, :jm_append, [JR.get(this, :fromDate)])
                JR.call(l_stringBuffer, :jm_append, [",toDate="])
                JR.call(l_stringBuffer, :jm_append, [JR.get(this, :toDate)])
                JR.call(l_stringBuffer, :jm_append, [")"])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
            end
            throw({:jreturn, JR.lget(f, :isValid)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Exception in validation", this, JR.get(JR.get(this, :commonStrings), :IS_VALID), JR.lget(f, :e)])
            end
            throw({:jreturn, false})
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


  def jm_validationInfo(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_result = StringMaker.jnew()
            if ((JR.get(this, :dateType) == nil) || (((JR.call(JR.get(this, :dateType), :jm_compareTo, [OrderHistoryData.jstatic_TYPELONG()]) != 0) && (JR.call(JR.get(this, :dateType), :jm_compareTo, [OrderHistoryData.jstatic_TYPECAESAR()]) != 0)))) do
                JR.call(l_result, :jm_append, ["DATETYPE not recognized"])
            end
            if (JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [JR.get(this, :toDate)]) || (JR.string_length(JR.get(this, :toDate)) > JR.get(this, :MAXLEN))) do
                JR.call(l_result, :jm_append, ["Invalid To Date"])
            end
            if (JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [JR.get(this, :fromDate)]) || (JR.string_length(JR.get(this, :fromDate)) > JR.get(this, :MAXLEN))) do
                JR.call(l_result, :jm_append, ["Invalid From Date"])
            end
            throw({:jreturn, JR.call(l_result, :jm_toString, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEWERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Failed to generate validation error info", this, "validationInfo()", JR.lget(f, :e)])
            end
            throw({:jreturn, "Error Getting Validation Info"})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getTransformInfoInterface(this) do
    _ = this
    JR.scall(HttpStoreComponentView, :jm_getTransformInfoInterface, [this])
  end
end


