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

defmodule BasicOptionItemsRequestHelper do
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
    JR.put(this, :optionOneTitle, nil)
    JR.put(this, :defaultOptionItem, nil)
    JR.put(this, :defaultOptionValue, nil)
    JR.put(this, :optionItem, nil)
    JR.put(this, :optionValue, nil)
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
        JR.rput(this, :optionItem, BasicArrayListD.jnew())
        JR.rput(this, :optionValue, BasicArrayListD.jnew())
        JR.rput(this, :id, JR.call(JR.get(this, :request), :jm_getParameter, [JR.get(JR.get(this, :basicItemData), :ID)]))
        JR.rput(this, :optionOneTitle, JR.call(JR.get(this, :request), :jm_getParameter, [BasicOptionItemData.jstatic_OPTION_ONE_TITLE()]))
        JR.rput(this, :defaultOptionItem, JR.call(JR.get(this, :request), :jm_getParameter, [BasicOptionItemData.jstatic_DEFAULT_OPTION_ITEM()]))
        JR.rput(this, :defaultOptionValue, JR.call(JR.get(this, :request), :jm_getParameter, [BasicOptionItemData.jstatic_DEFAULT_OPTION_VALUE()]))
        JR.call(JR.get(this, :optionItem), :jm_add, [JR.call(JR.get(this, :request), :jm_getParameter, [BasicOptionItemData.jstatic_OPTION_ONE_ONE_ITEM()])])
        JR.call(JR.get(this, :optionValue), :jm_add, [JR.call(JR.get(this, :request), :jm_getParameter, [BasicOptionItemData.jstatic_OPTION_ONE_ONE_VALUE()])])
        JR.call(JR.get(this, :optionItem), :jm_add, [JR.call(JR.get(this, :request), :jm_getParameter, [BasicOptionItemData.jstatic_OPTION_ONE_TWO_ITEM()])])
        JR.call(JR.get(this, :optionValue), :jm_add, [JR.call(JR.get(this, :request), :jm_getParameter, [BasicOptionItemData.jstatic_OPTION_ONE_TWO_VALUE()])])
        JR.call(JR.get(this, :optionItem), :jm_add, [JR.call(JR.get(this, :request), :jm_getParameter, [BasicOptionItemData.jstatic_OPTION_ONE_THREE_ITEM()])])
        JR.call(JR.get(this, :optionValue), :jm_add, [JR.call(JR.get(this, :request), :jm_getParameter, [BasicOptionItemData.jstatic_OPTION_ONE_THREE_VALUE()])])
        JR.call(JR.get(this, :optionItem), :jm_add, [JR.call(JR.get(this, :request), :jm_getParameter, [BasicOptionItemData.jstatic_OPTION_ONE_FOUR_ITEM()])])
        JR.call(JR.get(this, :optionValue), :jm_add, [JR.call(JR.get(this, :request), :jm_getParameter, [BasicOptionItemData.jstatic_OPTION_ONE_FOUR_VALUE()])])
        JR.call(JR.get(this, :optionItem), :jm_add, [JR.call(JR.get(this, :request), :jm_getParameter, [BasicOptionItemData.jstatic_OPTION_ONE_FIVE_ITEM()])])
        JR.call(JR.get(this, :optionValue), :jm_add, [JR.call(JR.get(this, :request), :jm_getParameter, [BasicOptionItemData.jstatic_OPTION_ONE_FIVE_VALUE()])])
        JR.call(JR.get(this, :optionItem), :jm_add, [JR.call(JR.get(this, :request), :jm_getParameter, [BasicOptionItemData.jstatic_OPTION_ONE_SIX_ITEM()])])
        JR.call(JR.get(this, :optionValue), :jm_add, [JR.call(JR.get(this, :request), :jm_getParameter, [BasicOptionItemData.jstatic_OPTION_ONE_SIX_VALUE()])])
        JR.call(JR.get(this, :optionItem), :jm_add, [JR.call(JR.get(this, :request), :jm_getParameter, [BasicOptionItemData.jstatic_OPTION_ONE_SEVEN_ITEM()])])
        JR.call(JR.get(this, :optionValue), :jm_add, [JR.call(JR.get(this, :request), :jm_getParameter, [BasicOptionItemData.jstatic_OPTION_ONE_SEVEN_VALUE()])])
        JR.call(JR.get(this, :optionItem), :jm_add, [JR.call(JR.get(this, :request), :jm_getParameter, [BasicOptionItemData.jstatic_OPTION_ONE_EIGHT_ITEM()])])
        JR.call(JR.get(this, :optionValue), :jm_add, [JR.call(JR.get(this, :request), :jm_getParameter, [BasicOptionItemData.jstatic_OPTION_ONE_EIGHT_VALUE()])])
        JR.call(JR.get(this, :optionItem), :jm_add, [JR.call(JR.get(this, :request), :jm_getParameter, [BasicOptionItemData.jstatic_OPTION_ONE_NINE_ITEM()])])
        JR.call(JR.get(this, :optionValue), :jm_add, [JR.call(JR.get(this, :request), :jm_getParameter, [BasicOptionItemData.jstatic_OPTION_ONE_NINE_VALUE()])])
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
        JR.call(l_values, :jm_put, [BasicOptionItemData.jstatic_OPTION_ONE_ONE_ITEM(), JR.call(JR.get(this, :optionItem), :jm_get, [0])])
        JR.call(l_values, :jm_put, [BasicOptionItemData.jstatic_OPTION_ONE_ONE_VALUE(), JR.call(JR.get(this, :optionValue), :jm_get, [0])])
        JR.call(l_values, :jm_put, [BasicOptionItemData.jstatic_OPTION_ONE_TWO_ITEM(), JR.call(JR.get(this, :optionItem), :jm_get, [1])])
        JR.call(l_values, :jm_put, [BasicOptionItemData.jstatic_OPTION_ONE_TWO_VALUE(), JR.call(JR.get(this, :optionValue), :jm_get, [1])])
        JR.call(l_values, :jm_put, [BasicOptionItemData.jstatic_OPTION_ONE_THREE_ITEM(), JR.call(JR.get(this, :optionItem), :jm_get, [2])])
        JR.call(l_values, :jm_put, [BasicOptionItemData.jstatic_OPTION_ONE_THREE_VALUE(), JR.call(JR.get(this, :optionValue), :jm_get, [2])])
        JR.call(l_values, :jm_put, [BasicOptionItemData.jstatic_OPTION_ONE_FOUR_ITEM(), JR.call(JR.get(this, :optionItem), :jm_get, [3])])
        JR.call(l_values, :jm_put, [BasicOptionItemData.jstatic_OPTION_ONE_FOUR_VALUE(), JR.call(JR.get(this, :optionValue), :jm_get, [3])])
        JR.call(l_values, :jm_put, [BasicOptionItemData.jstatic_OPTION_ONE_FIVE_ITEM(), JR.call(JR.get(this, :optionItem), :jm_get, [4])])
        JR.call(l_values, :jm_put, [BasicOptionItemData.jstatic_OPTION_ONE_FIVE_VALUE(), JR.call(JR.get(this, :optionValue), :jm_get, [4])])
        JR.call(l_values, :jm_put, [BasicOptionItemData.jstatic_OPTION_ONE_SIX_ITEM(), JR.call(JR.get(this, :optionItem), :jm_get, [5])])
        JR.call(l_values, :jm_put, [BasicOptionItemData.jstatic_OPTION_ONE_SIX_VALUE(), JR.call(JR.get(this, :optionValue), :jm_get, [5])])
        JR.call(l_values, :jm_put, [BasicOptionItemData.jstatic_OPTION_ONE_SEVEN_ITEM(), JR.call(JR.get(this, :optionItem), :jm_get, [6])])
        JR.call(l_values, :jm_put, [BasicOptionItemData.jstatic_OPTION_ONE_SEVEN_VALUE(), JR.call(JR.get(this, :optionValue), :jm_get, [6])])
        JR.call(l_values, :jm_put, [BasicOptionItemData.jstatic_OPTION_ONE_EIGHT_ITEM(), JR.call(JR.get(this, :optionItem), :jm_get, [7])])
        JR.call(l_values, :jm_put, [BasicOptionItemData.jstatic_OPTION_ONE_EIGHT_VALUE(), JR.call(JR.get(this, :optionValue), :jm_get, [7])])
        JR.call(l_values, :jm_put, [BasicOptionItemData.jstatic_OPTION_ONE_NINE_ITEM(), JR.call(JR.get(this, :optionItem), :jm_get, [8])])
        JR.call(l_values, :jm_put, [BasicOptionItemData.jstatic_OPTION_ONE_NINE_VALUE(), JR.call(JR.get(this, :optionValue), :jm_get, [8])])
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
            l_size = JR.call(JR.get(this, :optionValue), :jm_size, [])
            (jloop_n75256 = fn jloop_n75256, l_index ->
              if (l_index < l_size) do
                JR.call(l_values, :jm_add, [JR.call(JR.get(this, :optionValue), :jm_get, [l_index])])
                JR.call(l_values, :jm_add, [JR.call(JR.get(this, :optionItem), :jm_get, [l_index])])
                jloop_n75256.(jloop_n75256, JR.int32(l_index + 1))
              end
            end
            jloop_n75256.(jloop_n75256, 0))
            JR.call(l_values, :jm_add, [l_time])
            JR.call(l_values, :jm_add, [l_time])
            JR.call(JR.call(BasicOptionItemsEntityFactory.jm_getInstance(), :jm_getBasicOptionItemsEntityInstance, []), :jm_insert, [l_values])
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
            JR.call(JR.call(BasicOptionItemsEntityFactory.jm_getInstance(), :jm_getBasicOptionItemsEntityInstance, []), :jm_delete, [JR.get(this, :id)])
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
            JR.call(JR.call(BasicOptionItemsEntityFactory.jm_getInstance(), :jm_getBasicOptionItemsEntityInstance, []), :jm_update, [l_values])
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


