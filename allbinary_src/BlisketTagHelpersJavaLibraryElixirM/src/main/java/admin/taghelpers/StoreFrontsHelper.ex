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

defmodule StoreFrontsHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicTable
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_CLASS(), do: "class"
  def jstatic_set_CLASS(value), do: JR.static_put(__MODULE__, :CLASS, value)
def jstatic_TEXT(), do: "text"
  def jstatic_set_TEXT(value), do: JR.static_put(__MODULE__, :TEXT, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :portion, nil)
    JR.put(this, :commonPhoneStrings, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        JR.rput(this, :commonPhoneStrings, CommonPhoneStrings.jm_getInstance())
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
      BasicTable.jinit(this)
      jinitfields(this)
        JR.rput(this, :portion, Portion.jnew(p_hashMap))
    end)
  end


  def jm_drop(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_success = JR.call(JR.call(StoreFrontsEntityFactory.jm_getInstance(), :jm_getStoreFrontsEntityInstance, []), :jm_dropTable, [])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [l_success, this, JR.get(JR.get(this, :commonStrings), :DROP)])
            end
            throw({:jreturn, l_success})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to drop storefronts table"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :DROP), JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_create(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_success = JR.call(JR.call(StoreFrontsEntityFactory.jm_getInstance(), :jm_getStoreFrontsEntityInstance, []), :jm_createTable, [])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [l_success, this, "create()"])
            end
            throw({:jreturn, l_success})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to create new storefronts table"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "create()", JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_restore(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_success = "Restore Successful"
            l_result = JR.call(AbSqlTableUtil.jm_getInstance(), :jm_restoreTable, [JR.call(StoreFrontsEntityFactory.jm_getInstance(), :jm_getStoreFrontsEntityInstance, []), JR.get(this, :portion)])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [l_success, this, "restore()"])
            end
            throw({:jreturn, l_result})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to restore backup"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "restore()", JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_backup(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_success = "Restore Successful"
            l_result = JR.call(AbSqlTableUtil.jm_getInstance(), :jm_backupTable, [JR.call(StoreFrontsEntityFactory.jm_getInstance(), :jm_getStoreFrontsEntityInstance, [])])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [l_success, this, "backup()"])
            end
            throw({:jreturn, l_result})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to make backup"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "backup()", JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_generateSelect(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.lset(f, :success, JR.get(CommonSeps.jm_getInstance(), :SPACE))
            l_storeNamesVector = JR.call(JR.call(StoreFrontsEntityFactory.jm_getInstance(), :jm_getStoreFrontsEntityInstance, []), :jm_getStoreFrontNames, [])
            l_storeSelect = HtmlSelect.jnew(JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), JR.get(JR.get(this, :commonPhoneStrings), :ONE), JR.get(StoreFrontData.jm_getInstance(), :SELECTSTORENAME), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
            JR.call(l_storeSelect, :jm_addAttribute, [StoreFrontsHelper.jstatic_CLASS(), StoreFrontsHelper.jstatic_TEXT()])
            l_size = JR.call(l_storeNamesVector, :jm_size, [])
            (jloop_n73093 = fn jloop_n73093, l_index ->
              if (l_index < l_size) do
                l_storeName = JR.call(l_storeNamesVector, :jm_get, [l_index])
                JR.call(l_storeSelect, :jm_addOption, [l_storeName])
                jloop_n73093.(jloop_n73093, JR.int32(l_index + 1))
              end
            end
            jloop_n73093.(jloop_n73093, 0))
            JR.lset(f, :success, JR.str(JR.lget(f, :success)) <> JR.str(l_storeSelect))
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.lget(f, :success), this, "generateSelect()"])
            end
            throw({:jreturn, JR.lget(f, :success)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to generate storefronts select"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "generateSelect()", JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


