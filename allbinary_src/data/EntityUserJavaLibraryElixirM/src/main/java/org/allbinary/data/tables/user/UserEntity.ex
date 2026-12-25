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
# package org.allbinary.data.tables.user

defmodule UserEntity do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AbSqlBean
  def jinterfaces(), do: [UserEntityInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_insert), do: BasicArrayList
  def jparam_type(:jm_getStoreManagers), do: StoreFrontInterface
  def jparam_type(:jm_getUsersWithRole), do: UserRole
  def jparam_type(:jm_getUsers), do: StoreFrontInterface
  def jparam_type(:jm_getUser), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :tableName, nil)
    JR.put(this, :COMMAND_SUCCESS_FOR_USER, nil)
    JR.put(this, :PASSWORD_LABEL, nil)
    JR.put(this, :EQUALS, nil)
    JR.put(this, :COMMAND_SUCCESS_BUT_LOGIN_FAILED, nil)
    JR.put(this, :INVALID_PASSWORD_LABEL, nil)
    JR.put(this, :NOT_EQUAL, nil)
    JR.put(this, :END_QUOTES, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :tableName, "user")
        JR.rput(this, :COMMAND_SUCCESS_FOR_USER, "Command Success for user: ")
        JR.rput(this, :PASSWORD_LABEL, " Password: ")
        JR.rput(this, :EQUALS, "==")
        JR.rput(this, :COMMAND_SUCCESS_BUT_LOGIN_FAILED, "Command Success but login failed for user: ")
        JR.rput(this, :INVALID_PASSWORD_LABEL, " Password: \n\"")
        JR.rput(this, :NOT_EQUAL, "\"!=\"")
        JR.rput(this, :END_QUOTES, JR.get(CommonSeps.jm_getInstance(), :QUOTE))
    nil
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AbSqlBean.jinit(this, UserDbInitInfo.jnew())
        UserEntity.jinitfields(this)
        JR.call(this, :jm_setTableName, [JR.get(this, :tableName)])
    end)
  end


  def jm_insert(this, p_values) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.scall(AbSqlBean, :jm_insert, [this, p_values])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :SUCCESS), this, JR.get(this, :INSERT)])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, JR.get(this, :INSERT), JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getAdministrators(this) do
    _ = this
    JR.call(this, :jm_getUsersWithRole, [JR.get(UserRoleFactory.jm_getInstance(), :ADMINISTRATOR)])
  end


  def jm_getStoreManagers(this, p_storeFrontInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_keysAndValues = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        l_usersVector = BasicArrayListD.jnew()
        JR.call(l_keysAndValues, :jm_put, [JR.call(UserRoleData.jstatic_NAME(), :jm_toString, []), JR.call(JR.get(UserRoleFactory.jm_getInstance(), :STOREMANAGER), :jm_toString, [])])
        JR.call(l_keysAndValues, :jm_put, [UserData.jstatic_PERMISSIONS(), JR.call(p_storeFrontInterface, :jm_getName, [])])
        l_usersHashMapVector = JR.scall(AbSqlBean, :jm_getRows, [this, l_keysAndValues])
        l_size = JR.call(l_usersHashMapVector, :jm_size, [])
        (jloop_n79441 = fn jloop_n79441, l_i ->
          if (l_i < l_size) do
            l_userHashMap = JR.call(l_usersHashMapVector, :jm_get, [l_i])
            if (l_userHashMap != nil) do
                JR.call(l_usersVector, :jm_add, [User.jnew(l_userHashMap)])
            end
            jloop_n79441.(jloop_n79441, JR.int32(l_i + 1))
          end
        end
        jloop_n79441.(jloop_n79441, 0))
        throw({:jreturn, l_usersVector})
    end)
  end


  def jm_getCustomers(this) do
    _ = this
    JR.call(this, :jm_getUsersWithRole, [JR.get(UserRoleFactory.jm_getInstance(), :CUSTOMER)])
  end


  def jm_getUsersWithRole(this, p_userRole) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_keysAndValues = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        l_usersVector = BasicArrayListD.jnew()
        JR.call(l_keysAndValues, :jm_put, [JR.call(UserRoleData.jstatic_NAME(), :jm_toString, []), JR.call(p_userRole, :jm_toString, [])])
        l_usersHashMapVector = JR.scall(AbSqlBean, :jm_getRows, [this, l_keysAndValues])
        l_size = JR.call(l_usersHashMapVector, :jm_size, [])
        (jloop_n80051 = fn jloop_n80051, l_index ->
          if (l_index < l_size) do
            l_userHashMap = JR.call(l_usersHashMapVector, :jm_get, [l_index])
            if (l_userHashMap != nil) do
                JR.call(l_usersVector, :jm_add, [User.jnew(l_userHashMap)])
            end
            jloop_n80051.(jloop_n80051, JR.int32(l_index + 1))
          end
        end
        jloop_n80051.(jloop_n80051, 0))
        throw({:jreturn, l_usersVector})
    end)
  end


  def jm_getUsers(this, p_storeFrontInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_keysAndValues = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        l_usersVector = BasicArrayListD.jnew()
        JR.call(l_keysAndValues, :jm_put, [JR.get(StoreFrontData.jm_getInstance(), :NAME), JR.call(p_storeFrontInterface, :jm_getName, [])])
        l_usersHashMapVector = JR.scall(AbSqlBean, :jm_getRows, [this, l_keysAndValues])
        l_size = JR.call(l_usersHashMapVector, :jm_size, [])
        (jloop_n80578 = fn jloop_n80578, l_index ->
          if (l_index < l_size) do
            l_userHashMap = JR.call(l_usersHashMapVector, :jm_get, [l_index])
            if (l_userHashMap != nil) do
                JR.call(l_usersVector, :jm_add, [User.jnew(l_userHashMap)])
            end
            jloop_n80578.(jloop_n80578, JR.int32(l_index + 1))
          end
        end
        jloop_n80578.(jloop_n80578, 0))
        throw({:jreturn, l_usersVector})
    end)
  end


  def jm_getUser(this, p_userName) when (is_binary(p_userName) or is_nil(p_userName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_row = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_row, :jm_put, [UserData.jstatic_USERNAME(), p_userName])
        l_userHashMap = JR.scall(AbSqlBean, :jm_getRow, [this, l_row])
        if (l_userHashMap != nil) do
            throw({:jreturn, CreateUserFactory.jm_getInstance(l_userHashMap)})
        else
            throw({:jreturn, nil})
        end
    end)
  end

  def jm_getUser(this, a1), do: JR.scall(AbSqlBean, :jm_getUser, [this, a1])


  def jm_deleteWhere(this, p_key, p_value) when (is_binary(p_key) or is_nil(p_key)) and (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.scall(AbSqlBean, :jm_deleteWhere, [this, p_key, p_value])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :SUCCESS), this, "deleteWhere"])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, "deleteWhere", JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_deleteWhere(this, a1, a2), do: JR.scall(AbSqlBean, :jm_deleteWhere, [this, a1, a2])


  def jm_login(this, p_userName, p_password) when (is_binary(p_userName) or is_nil(p_userName)) and (is_binary(p_password) or is_nil(p_password)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.lset(f, :isUserNameAndPasswordCorrect, 0)
            l_result = JR.scall(AbSqlBean, :jm_getField, [this, UserData.jstatic_USERNAME(), p_userName, UserData.jstatic_PASSWORD()])
            l_encryption = JR.scall(AbSqlBean, :jm_getField, [this, UserData.jstatic_USERNAME(), p_userName, JR.get(EntryData.jm_getInstance(), :ENCRYPTION)])
            if ((l_encryption != nil) && (JR.call(l_encryption, :jm_compareTo, [JR.get(JR.get(this, :stringUtil), :EMPTY_STRING)]) != 0)) do
                JR.lset(f, :isUserNameAndPasswordCorrect, JR.call(l_result, :jm_compareTo, [JR.call(SuperCrypt.jnew(JR.call(l_encryption, :jm_intValue, [])), :jm_encrypt, [p_password])]))
            else
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Command Success but login failed for user: " <> JR.str(p_userName) <> " because user did not exist", this, "login"])
                end
                throw({:jreturn, GLOBALS2.jstatic_LOGINFAILED()})
            end
            if (JR.lget(f, :isUserNameAndPasswordCorrect) == 0) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                    JR.lset(f, :stringBuffer, StringMaker.jnew())
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :COMMAND_SUCCESS_FOR_USER)])
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [p_userName])
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :PASSWORD_LABEL)])
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [p_password])
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :EQUALS)])
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [l_result])
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, "login"])
                end
                throw({:jreturn, GLOBALS2.jstatic_LOGINSUCCESS()})
            else
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                    JR.lset(f, :stringBuffer, StringMaker.jnew())
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :COMMAND_SUCCESS_BUT_LOGIN_FAILED)])
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [p_userName])
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :INVALID_PASSWORD_LABEL)])
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(SuperCrypt.jnew(JR.call(l_encryption, :jm_intValue, [])), :jm_encrypt, [p_password])])
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :NOT_EQUAL)])
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [l_result])
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :END_QUOTES)])
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, "login"])
                end
                throw({:jreturn, GLOBALS2.jstatic_LOGINFAILED()})
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, "login", JR.lget(f, :e)])
            end
            throw({:jreturn, "Error"})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_login(this, a1, a2), do: JR.scall(AbSqlBean, :jm_login, [this, a1, a2])


  def jm_update(this, p_userName, p_updatedValues) when (is_binary(p_userName) or is_nil(p_userName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(AbSqlBean, :jm_updateWhere, [this, UserData.jstatic_USERNAME(), p_userName, p_updatedValues])
    end)
  end

  def jm_update(this, a1, a2), do: JR.scall(AbSqlBean, :jm_update, [this, a1, a2])


  def jm_dropTables(this) do
    _ = this
    JR.scall(AbSqlBean, :jm_dropTable, [this])
  end


  def jm_createTableStatement(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_entryData = EntryData.jm_getInstance()
        l_stringBuffer = StringMaker.jnew()
        JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :CREATE_TABLE)]), :jm_append, [JR.get(this, :tableName)]), :jm_append, [JR.get(JR.get(this, :sqlStrings), :START)]), :jm_append, [UserData.jstatic_USERNAME()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [UserData.jstatic_PREFIXNAME()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN)]), :jm_append, [UserData.jstatic_FIRSTNAME()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN)]), :jm_append, [UserData.jstatic_LASTNAME()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN)]), :jm_append, [UserData.jstatic_MIDDLENAME()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN)]), :jm_append, [UserData.jstatic_SUFFIXNAME()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN)]), :jm_append, [UserData.jstatic_COMPANY()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN)]), :jm_append, [UserData.jstatic_POSITIONATCOMPANY()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN)]), :jm_append, [UserData.jstatic_MAINEMAIL()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [UserData.jstatic_SECONDARYEMAIL()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN)]), :jm_append, [UserData.jstatic_HOMEPHONE()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN)]), :jm_append, [UserData.jstatic_CELLPHONE()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN)]), :jm_append, [UserData.jstatic_WORKPHONE()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN)]), :jm_append, [UserData.jstatic_OTHERCONTACT()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN)]), :jm_append, [UserData.jstatic_ELECTRONICDEVICE()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN)]), :jm_append, [UserData.jstatic_FAX()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN)]), :jm_append, [JR.call(UserRoleData.jstatic_NAME(), :jm_toString, [])]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [UserData.jstatic_CONFIGURATION()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :BLOB_NOT_NULL)]), :jm_append, [UserData.jstatic_PERMISSIONS()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN)]), :jm_append, [JR.get(l_entryData, :ENCRYPTION)]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)]), :jm_append, [UserData.jstatic_SECRET()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN)]), :jm_append, [UserData.jstatic_PASSWORD()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [JR.get(l_entryData, :ENABLE)]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN)]), :jm_append, [JR.get(l_entryData, :TIMECREATED)]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)]), :jm_append, [JR.get(l_entryData, :LASTMODIFIED)]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)]), :jm_append, [JR.get(JR.get(this, :sqlStrings), :PRIMARY_KEY)]), :jm_append, [UserData.jstatic_USERNAME()]), :jm_append, [JR.get(JR.get(this, :sqlStrings), :END)])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_createTable(this) do
    _ = this
    JR.scall(AbSqlBean, :jm_createTable, [this, __MODULE__.jm_createTableStatement(this)])
  end


  def jm_dropTable(this) do
    _ = this
    JR.scall(AbSqlBean, :jm_dropTable, [this])
  end
end


