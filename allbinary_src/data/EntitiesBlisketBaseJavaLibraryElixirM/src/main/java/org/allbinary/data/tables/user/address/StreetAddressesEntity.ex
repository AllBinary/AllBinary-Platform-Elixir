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
# package org.allbinary.data.tables.user.address

defmodule StreetAddressesEntity do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AbSqlBean
  def jinterfaces(), do: [StreetAddressesEntityInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_remove), do: J.Integer
  def jparam_type(:jm_add), do: StreetAddress
  def jparam_type(:jm_update), do: StreetAddress
  def jparam_type(:jm_get), do: J.Integer
  def jparam_type(:jm_setDefault), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :userName, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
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
        StreetAddressesEntity.jinitfields(this)
    end)
  end


  def jnew(p_userName) when (is_binary(p_userName) or is_nil(p_userName)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_userName)
    this
  end

  def jinit(this, p_userName) when (is_binary(p_userName) or is_nil(p_userName)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AbSqlBean.jinit(this, UserDbInitInfo.jnew())
        StreetAddressesEntity.jinitfields(this)
        JR.rput(this, :userName, p_userName)
    end)
  end


  def jm_remove(this, p_index) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_whereHashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
            JR.call(l_whereHashMap, :jm_put, [UserData.jstatic_USERNAME(), JR.get(this, :userName)])
            JR.call(l_whereHashMap, :jm_put, [StreetAddressData.jstatic_ID(), JR.call(p_index, :jm_toString, [])])
            JR.scall(AbSqlBean, :jm_deleteWhere, [this, l_whereHashMap])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :SUCCESS), this, "remove"])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, "remove", JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_add(this, p_address) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_add(this, p_address, JR.get(TableDataFactory.jm_getInstance(), :INTEGER_MAX_VALUE_STRING))
    end)
  end


  def jm_add(this, p_address, p_index) when (is_binary(p_index) or is_nil(p_index)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_values = BasicArrayListD.jnew()
            JR.call(l_values, :jm_add, [p_index])
            JR.call(l_values, :jm_add, [JR.get(this, :userName)])
            JR.call(l_values, :jm_add, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)])
            JR.call(l_values, :jm_add, [JR.call(p_address, :jm_getName, [])])
            JR.call(l_values, :jm_add, [JR.call(p_address, :jm_getStreet, [])])
            JR.call(l_values, :jm_add, [JR.call(p_address, :jm_getCity, [])])
            JR.call(l_values, :jm_add, [JR.call(p_address, :jm_getState, [])])
            JR.call(l_values, :jm_add, [JR.call(p_address, :jm_getCode, [])])
            JR.call(l_values, :jm_add, [JR.call(p_address, :jm_getCountry, [])])
            l_calendar = J.Calendar.jm_getInstance()
            l_time = JR.new_string(JR.call(JR.call(l_calendar, :jm_getTimeInMillis, []), :jm_toString, []))
            JR.call(l_values, :jm_add, [l_time])
            JR.scall(AbSqlBean, :jm_insert, [this, l_values])
            JR.call(this, :jm_setDefault, [JR.implicit(this, __MODULE__, :jm_getLastId, [])])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :SUCCESS), this, "add"])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, "add", JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_add(this, a1, a2), do: JR.scall(AbSqlBean, :jm_add, [this, a1, a2])


  def jm_update(this, p_address) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_addressHashMap = JR.call(p_address, :jm_toHashMap, [])
            l_whereKeyValuePairs = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
            JR.call(l_whereKeyValuePairs, :jm_put, [StreetAddressData.jstatic_ID(), JR.call(p_address, :jm_getId, [])])
            JR.call(l_whereKeyValuePairs, :jm_put, [UserData.jstatic_USERNAME(), JR.get(this, :userName)])
            JR.scall(AbSqlBean, :jm_updateWhere, [this, l_whereKeyValuePairs, l_addressHashMap])
            JR.call(this, :jm_setDefault, [JR.call(p_address, :jm_getId, [])])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :SUCCESS), this, "update"])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, "add", JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getLastId(this) do
    _ = this
    JR.scall(AbSqlBean, :jm_getLargestIntegerInColumnWhere, [this, StreetAddressData.jstatic_ID(), UserData.jstatic_USERNAME(), JR.get(this, :userName)])
  end


  def jm_get(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_streetAddressVector = BasicArrayListD.jnew()
            l_keyAndValue = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
            JR.call(l_keyAndValue, :jm_put, [UserData.jstatic_USERNAME(), JR.get(this, :userName)])
            l_addressList = JR.scall(AbSqlBean, :jm_getRows, [this, l_keyAndValue])
            l_size = JR.call(l_addressList, :jm_size, [])
            (jloop_n76995 = fn jloop_n76995, l_index ->
              if (l_index < l_size) do
                l_addressHashMap = JR.call(l_addressList, :jm_get, [l_index])
                l_streetAddress = StreetAddress.jnew(l_addressHashMap)
                if (l_streetAddress != nil) do
                    JR.call(l_streetAddressVector, :jm_add, [l_streetAddress])
                end
                jloop_n76995.(jloop_n76995, JR.int32(l_index + 1))
              end
            end
            jloop_n76995.(jloop_n76995, 0))
            throw({:jreturn, l_streetAddressVector})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, JR.get(JR.get(this, :commonStrings), :GET), JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_get(this, p_index) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_keyAndValue = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
            JR.call(l_keyAndValue, :jm_put, [UserData.jstatic_USERNAME(), JR.get(this, :userName)])
            JR.call(l_keyAndValue, :jm_put, [StreetAddressData.jstatic_ID(), JR.call(p_index, :jm_toString, [])])
            l_addressHashMap = JR.scall(AbSqlBean, :jm_getRow, [this, l_keyAndValue])
            if (l_addressHashMap != nil) do
                throw({:jreturn, StreetAddress.jnew(l_addressHashMap)})
            else
                throw({:jreturn, nil})
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, JR.get(JR.get(this, :commonStrings), :GET), JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getDefault(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.lset(f, :addressHashMap, JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, []))
            l_updateKeyAndValue = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
            JR.call(l_updateKeyAndValue, :jm_put, [StreetAddressData.jstatic_DEFAULT(), StreetAddressData.jstatic_DEFAULT()])
            JR.call(l_updateKeyAndValue, :jm_put, [UserData.jstatic_USERNAME(), JR.get(this, :userName)])
            JR.lset(f, :addressHashMap, JR.scall(AbSqlBean, :jm_getRow, [this, l_updateKeyAndValue]))
            if (JR.lget(f, :addressHashMap) != nil) do
                l_streetAddress = StreetAddress.jnew(JR.lget(f, :addressHashMap))
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :SUCCESS), this, "getDefault"])
                end
                throw({:jreturn, l_streetAddress})
            else
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["No Default Address Found", this, "getDefault"])
                end
                throw({:jreturn, nil})
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, "getDefault", JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_setDefault(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_updateKeyAndValue = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
            l_whereKeyAndValue = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
            JR.call(l_whereKeyAndValue, :jm_put, [UserData.jstatic_USERNAME(), JR.get(this, :userName)])
            l_streetAddress = JR.call(this, :jm_getDefault, [])
            if (l_streetAddress != nil) do
                JR.call(l_updateKeyAndValue, :jm_put, [StreetAddressData.jstatic_DEFAULT(), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)])
                JR.call(l_whereKeyAndValue, :jm_put, [StreetAddressData.jstatic_ID(), JR.call(l_streetAddress, :jm_getId, [])])
                JR.scall(AbSqlBean, :jm_updateWhere, [this, l_whereKeyAndValue, l_updateKeyAndValue])
            end
            JR.call(l_whereKeyAndValue, :jm_put, [StreetAddressData.jstatic_ID(), p_value])
            JR.call(l_updateKeyAndValue, :jm_put, [StreetAddressData.jstatic_DEFAULT(), StreetAddressData.jstatic_DEFAULT()])
            JR.scall(AbSqlBean, :jm_updateWhere, [this, l_whereKeyAndValue, l_updateKeyAndValue])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :SUCCESS), this, "setDefault"])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, "setShippingAddress", JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_setDefault(this, a1), do: JR.scall(AbSqlBean, :jm_setDefault, [this, a1])


  def jm_getUserName(this) do
    _ = this
    JR.get(this, :userName)
  end


  def jm_createTableStatement(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :CREATE_TABLE)]), :jm_append, [JR.call(this, :jm_getTableName, [])]), :jm_append, [JR.get(JR.get(this, :sqlStrings), :START)]), :jm_append, [StreetAddressData.jstatic_ID()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL)]), :jm_append, [UserData.jstatic_USERNAME()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [StreetAddressData.jstatic_DEFAULT()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [StreetAddressData.jstatic_NAME()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [StreetAddressData.jstatic_STREET()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN)]), :jm_append, [StreetAddressData.jstatic_CITY()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN)]), :jm_append, [StreetAddressData.jstatic_STATE()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN)]), :jm_append, [StreetAddressData.jstatic_CODE()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN)]), :jm_append, [StreetAddressData.jstatic_COUNTRY()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN)]), :jm_append, [JR.get(EntryData.jm_getInstance(), :TIMECREATED)]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)]), :jm_append, [JR.get(JR.get(this, :sqlStrings), :PRIMARY_KEY)]), :jm_append, [StreetAddressData.jstatic_ID()]), :jm_append, [JR.get(JR.get(this, :sqlStrings), :END)])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_createTable(this) do
    _ = this
    JR.scall(AbSqlBean, :jm_createTable, [this, __MODULE__.jm_createTableStatement(this)])
  end


  def jm_drop(this) do
    _ = this
    JR.scall(AbSqlBean, :jm_dropTable, [this])
  end


  def jm_dropTable(this) do
    _ = this
    JR.scall(AbSqlBean, :jm_dropTable, [this])
  end
end


