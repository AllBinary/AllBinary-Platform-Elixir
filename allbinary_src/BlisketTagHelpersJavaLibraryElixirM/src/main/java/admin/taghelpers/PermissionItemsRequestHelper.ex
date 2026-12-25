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
# package admin.taghelpers

defmodule PermissionItemsRequestHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ModifyTable
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :basicItemData, nil)
    JR.put(this, :request, nil)
    JR.put(this, :id, nil)
    JR.put(this, :enabled, nil)
    JR.put(this, :number, nil)
    JR.put(this, :who, nil)
    JR.put(this, :what, nil)
    JR.put(this, :type, nil)
    JR.put(this, :remoteAddr, nil)
    JR.put(this, :startTime, nil)
    JR.put(this, :endTime, nil)
    JR.put(this, :price, nil)
    JR.put(this, :timeEntered, nil)
    JR.put(this, :lastModified, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :basicItemData, BasicItemData.jm_getInstance())
        
        
        
        
        
        
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_hashMap, p_pageContext) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_hashMap, p_pageContext)
    this
  end

  def jinit(this, p_hashMap, p_pageContext) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      ModifyTable.jinit(this)
      jinitfields(this)
        JR.rput(this, :request, JR.call(p_pageContext, :jm_getRequest, []))
        JR.call(this, :jm_getFormData, [])
    end)
  end


  def jm_getFormData(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :id, JR.call(JR.get(this, :request), :jm_getParameter, [JR.get(JR.get(this, :basicItemData), :ID)]))
        JR.rput(this, :number, JR.call(JR.get(this, :request), :jm_getParameter, [JR.get(JR.get(this, :basicItemData), :NUMBER)]))
        JR.rput(this, :enabled, JR.call(JR.get(this, :request), :jm_getParameter, [JR.get(EntryData.jm_getInstance(), :ENABLE)]))
        JR.rput(this, :who, JR.call(JR.get(this, :request), :jm_getParameter, [PermissionItemData.jstatic_WHO()]))
        JR.rput(this, :what, JR.call(JR.get(this, :request), :jm_getParameter, [PermissionItemData.jstatic_WHAT()]))
        JR.rput(this, :type, JR.call(JR.get(this, :request), :jm_getParameter, [PermissionItemData.jstatic_TYPE()]))
        JR.rput(this, :remoteAddr, JR.call(JR.get(this, :request), :jm_getParameter, [PermissionItemData.jstatic_REMOTE_ADDR()]))
        JR.rput(this, :startTime, JR.call(JR.get(this, :request), :jm_getParameter, [PermissionItemData.jstatic_START_TIME()]))
        JR.rput(this, :endTime, JR.call(JR.get(this, :request), :jm_getParameter, [PermissionItemData.jstatic_END_TIME()]))
        JR.rput(this, :price, JR.call(JR.get(this, :request), :jm_getParameter, [JR.get(JR.get(this, :basicItemData), :PRICE)]))
        JR.rput(this, :timeEntered, JR.call(JR.get(this, :request), :jm_getParameter, [JR.get(EntryData.jm_getInstance(), :TIMECREATED)]))
        JR.rput(this, :lastModified, JR.call(JR.get(this, :request), :jm_getParameter, [JR.get(EntryData.jm_getInstance(), :LASTMODIFIED)]))
    end)
  end


  def jm_getHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_values = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_values, :jm_put, [JR.get(JR.get(this, :basicItemData), :ID), JR.get(this, :id)])
        JR.call(l_values, :jm_put, [JR.get(JR.get(this, :basicItemData), :NUMBER), JR.get(this, :number)])
        JR.call(l_values, :jm_put, [JR.get(EntryData.jm_getInstance(), :ENABLE), JR.get(this, :enabled)])
        JR.call(l_values, :jm_put, [PermissionItemData.jstatic_WHO(), JR.get(this, :who)])
        JR.call(l_values, :jm_put, [PermissionItemData.jstatic_WHAT(), JR.get(this, :what)])
        JR.call(l_values, :jm_put, [PermissionItemData.jstatic_TYPE(), JR.get(this, :type)])
        JR.call(l_values, :jm_put, [PermissionItemData.jstatic_REMOTE_ADDR(), JR.get(this, :remoteAddr)])
        JR.call(l_values, :jm_put, [PermissionItemData.jstatic_START_TIME(), JR.get(this, :startTime)])
        JR.call(l_values, :jm_put, [PermissionItemData.jstatic_END_TIME(), JR.get(this, :endTime)])
        JR.call(l_values, :jm_put, [JR.get(JR.get(this, :basicItemData), :PRICE), JR.get(this, :price)])
        l_calendar = J.Calendar.jm_getInstance()
        l_time = JR.new_string(JR.call(JR.call(l_calendar, :jm_getTimeInMillis, []), :jm_toString, []))
        JR.call(l_values, :jm_put, [JR.get(EntryData.jm_getInstance(), :LASTMODIFIED), l_time])
        throw({:jreturn, l_values})
    end)
  end


  def jm_insert(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_calendar = J.Calendar.jm_getInstance()
            l_time = JR.new_string(JR.call(JR.call(l_calendar, :jm_getTimeInMillis, []), :jm_toString, []))
            l_values = BasicArrayListD.jnew()
            JR.call(l_values, :jm_add, [JR.get(this, :id)])
            JR.call(l_values, :jm_add, [JR.get(this, :number)])
            JR.call(l_values, :jm_add, [JR.get(this, :enabled)])
            JR.call(l_values, :jm_add, [JR.get(this, :who)])
            JR.call(l_values, :jm_add, [JR.get(this, :what)])
            JR.call(l_values, :jm_add, [JR.get(this, :type)])
            JR.call(l_values, :jm_add, [JR.get(this, :remoteAddr)])
            JR.call(l_values, :jm_add, [JR.get(this, :startTime)])
            JR.call(l_values, :jm_add, [JR.get(this, :endTime)])
            JR.call(l_values, :jm_add, [JR.get(this, :price)])
            JR.call(l_values, :jm_add, [l_time])
            JR.call(l_values, :jm_add, [l_time])
            JR.call(JR.call(PermissionItemsEntityFactory.jm_getInstance(), :jm_getPermissionItemsEntityInstance, []), :jm_insert, [l_values])
            l_success = "Successfully inserted " <> JR.str(JR.get(this, :id)) <> " into items table"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [l_success, this, "insert()"])
            end
            throw({:jreturn, l_success})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to insert " <> JR.str(JR.get(this, :id)) <> " into items table"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "inserts()", JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_delete(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.call(PermissionItemsEntityFactory.jm_getInstance(), :jm_getPermissionItemsEntityInstance, []), :jm_delete, [JR.get(this, :id)])
            l_success = "Successfully deleted"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [l_success, this, "delete()"])
            end
            throw({:jreturn, l_success})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to delete"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "delete()", JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_success = "Update Pricing Successful"
            l_values = __MODULE__.jm_getHashMap(this)
            JR.call(JR.call(PermissionItemsEntityFactory.jm_getInstance(), :jm_getPermissionItemsEntityInstance, []), :jm_update, [l_values])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :id)]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)]), :jm_append, [l_success]), :jm_toString, []), this, "update()"])
            end
            throw({:jreturn, l_success})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to update: " <> JR.str(JR.get(this, :id))
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "update()", JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


