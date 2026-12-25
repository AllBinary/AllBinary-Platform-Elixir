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

defmodule UserHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Table
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :hashMap, nil)
    JR.put(this, :pageContext, nil)
    JR.put(this, :request, nil)
    JR.put(this, :path, nil)
    JR.put(this, :portion, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
        
        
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
      Table.jinit(this)
      jinitfields(this)
        JR.rput(this, :hashMap, p_hashMap)
        JR.rput(this, :pageContext, p_pageContext)
        JR.rput(this, :request, JR.call(p_pageContext, :jm_getRequest, []))
        JR.rput(this, :path, JR.str(URLGLOBALS.jm_getMainPath()) <> JR.str(JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance(), :XSLPATH)))
        JR.rput(this, :portion, Portion.jnew(p_hashMap))
    end)
  end


  def jm_delete(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_requestHashMap = JR.call(RequestParams.jnew(JR.get(this, :request)), :jm_toHashMap, [])
            l_userName = UserName.jnew(l_requestHashMap)
            JR.call(UserEntityFactory.jm_getInstance(), :jm_deleteWhere, [UserData.jstatic_USERNAME(), JR.call(l_userName, :jm_get, [])])
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, ["Successfully Removed the user with "])
            JR.call(l_stringBuffer, :jm_append, [UserData.jstatic_USERNAME()])
            JR.call(l_stringBuffer, :jm_append, ["="])
            JR.call(l_stringBuffer, :jm_append, [JR.call(l_userName, :jm_get, [])])
            JR.call(l_stringBuffer, :jm_append, [" from to the user table"])
            l_success = JR.call(l_stringBuffer, :jm_toString, [])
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
            l_error = "Failed to remove user with " <> JR.str(UserData.jstatic_USERNAME()) <> " from User table"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "delete()", JR.lget(f, :e)])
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
            l_userInterface = NewUserFactory.jm_getInstance(JR.get(this, :request), JR.get(this, :hashMap))
            l_enable = JR.call(JR.get(this, :hashMap), :jm_get, [JR.get(EntryData.jm_getInstance(), :ENABLE)])
            if !JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [l_enable]) do
                JR.call(l_userInterface, :jm_setEnable, [l_enable])
            end
            l_values = JR.call(l_userInterface, :jm_toVector, [])
            JR.call(UserEntityFactory.jm_getInstance(), :jm_insert, [l_values])
            l_success = "New User Successfully added to the Users Table"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [l_success, this, "add()"])
            end
            throw({:jreturn, l_success})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to add User"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "add()", JR.lget(f, :e)])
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
            l_user = NewUserFactory.jm_getInstance(JR.get(this, :request), JR.get(this, :hashMap))
            l_values = JR.call(l_user, :jm_toHashMap, [])
            JR.call(UserEntityFactory.jm_getInstance(), :jm_update, [JR.call(l_user, :jm_getUserName, []), l_values])
            l_success = "New User Successfully added to the Users Table"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [l_success, this, "update()"])
            end
            throw({:jreturn, l_success})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to add User"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "update()", JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_drop(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_success = JR.call(UserEntityFactory.jm_getInstance(), :jm_dropTable, [])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPER)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [l_success, this, JR.get(JR.get(this, :commonStrings), :DROP)])
            end
            throw({:jreturn, l_success})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to drop user table"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERERROR)]) do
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
            l_success = JR.call(UserEntityFactory.jm_getInstance(), :jm_createTable, [])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPER)]) do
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
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERERROR)]) do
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
            l_result = JR.call(AbSqlTableUtil.jm_getInstance(), :jm_restoreTable, [UserEntityFactory.jm_getInstance(), JR.get(this, :portion)])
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
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERERROR)]) do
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
            l_result = JR.call(AbSqlTableUtil.jm_getInstance(), :jm_backupTable, [UserEntityFactory.jm_getInstance()])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPER)]) do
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
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "backup()", JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


