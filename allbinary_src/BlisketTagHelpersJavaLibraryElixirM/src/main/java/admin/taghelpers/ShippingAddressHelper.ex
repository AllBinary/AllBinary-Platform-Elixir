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

defmodule ShippingAddressHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicTable
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :weblisketSession, nil)
    JR.put(this, :request, nil)
    JR.put(this, :userName, nil)
    JR.put(this, :streetAddress, nil)
    JR.put(this, :portion, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        
        
        
        
        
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
        JR.rput(this, :request, JR.call(p_pageContext, :jm_getRequest, []))
        JR.rput(this, :weblisketSession, WeblisketSession.jnew(p_hashMap, p_pageContext))
        JR.rput(this, :portion, Portion.jnew(p_hashMap))
        __MODULE__.jm_getAddressForm(this)
    end)
  end


  def jm_getAddressForm(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :userName, JR.call(JR.get(this, :request), :jm_getParameter, [UserData.jstatic_USERNAME()]))
        if (JR.get(this, :userName) == nil) do
            JR.rput(this, :userName, JR.call(JR.get(this, :request), :jm_getParameter, [WeblisketSessionData.jstatic_REMOVABLEUSERNAME()]))
        end
        JR.rput(this, :streetAddress, StreetAddress.jnew(JR.get(this, :request)))
    end)
  end


  def jm_drop(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_success = JR.call(ShippingAddressesEntity.jnew(JR.get(JR.get(this, :stringUtil), :EMPTY_STRING)), :jm_drop, [])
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
            l_error = "Failed to drop Admin table"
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
            l_success = JR.call(ShippingAddressesEntity.jnew(JR.get(JR.get(this, :stringUtil), :EMPTY_STRING)), :jm_createTable, [])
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
            l_error = "Failed to create user table"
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
            l_result = JR.call(AbSqlTableUtil.jm_getInstance(), :jm_restoreTable, [ShippingAddressesEntity.jnew(JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)), JR.get(this, :portion)])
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
            l_success = "Backup Successful"
            l_result = JR.call(AbSqlTableUtil.jm_getInstance(), :jm_backupTable, [ShippingAddressesEntity.jnew(JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))])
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


  def jm_insert(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_success = "Successfully Added Shipping Address"
            JR.call(JR.call(ShippingAddressesEntityFactory.jm_getInstance(), :jm_getInstance, [JR.call(JR.get(this, :weblisketSession), :jm_getUserName, [])]), :jm_add, [JR.get(this, :streetAddress)])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [l_success, this, "insert"])
            end
            throw({:jreturn, l_success})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to add Shipping streetAddress"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "insert", JR.lget(f, :e)])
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
            l_success = "Successfully Updated Shipping Address"
            JR.call(JR.call(ShippingAddressesEntityFactory.jm_getInstance(), :jm_getInstance, [JR.call(JR.get(this, :weblisketSession), :jm_getUserName, [])]), :jm_update, [JR.get(this, :streetAddress)])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Successfull update of a Users Shipping Address table", this, "update()"])
            end
            throw({:jreturn, l_success})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed update of a Users Shipping Address Table"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "update", JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_setToBillingAddress(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_streetAddress = JR.call(JR.call(BillingAddressesEntityFactory.jm_getInstance(), :jm_getInstance, [JR.call(JR.get(this, :weblisketSession), :jm_getUserName, [])]), :jm_getDefault, [])
            if (l_streetAddress != nil) do
                JR.call(JR.call(ShippingAddressesEntityFactory.jm_getInstance(), :jm_getInstance, [JR.call(JR.get(this, :weblisketSession), :jm_getUserName, [])]), :jm_add, [l_streetAddress])
            else
                throw({:jreturn, "No Billing Address"})
            end
            throw({:jreturn, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed Setting Shipping address to Billing Address"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "setToBillingAddress()", JR.lget(f, :e)])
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
            l_success = "Successfully Removed Shipping Address"
            JR.call(JR.call(ShippingAddressesEntityFactory.jm_getInstance(), :jm_getInstance, [JR.call(JR.get(this, :weblisketSession), :jm_getUserName, [])]), :jm_remove, [JR.call(JR.get(this, :streetAddress), :jm_getId, [])])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [l_success, this, "remove()"])
            end
            throw({:jreturn, l_success})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to remove Shipping Address"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "remove()", JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_set(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_success = "Successfully Set Shipping Address"
            JR.call(JR.call(ShippingAddressesEntityFactory.jm_getInstance(), :jm_getInstance, [JR.call(JR.get(this, :weblisketSession), :jm_getUserName, [])]), :jm_setDefault, [JR.call(JR.get(this, :streetAddress), :jm_getId, [])])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [l_success, this, "set()"])
            end
            throw({:jreturn, l_success})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to set Shipping Address"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "set()", JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


