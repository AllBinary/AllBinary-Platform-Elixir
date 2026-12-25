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
# package org.allbinary.business.user.password

defmodule Password do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_set), do: String
  def jparam_type(:jm_toVector), do: String
  def jparam_type(:jm_toHashMap), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :password, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
    nil
  end


  def jnew(p_password) when (is_binary(p_password) or is_nil(p_password)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_password)
    this
  end

  def jinit(this, p_password) when (is_binary(p_password) or is_nil(p_password)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :password, p_password)
    end)
  end


  def jm_set(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :password, p_value)
    end)
  end


  def jm_get(this) do
    _ = this
    JR.get(this, :password)
  end


  def jm_isValid(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_commonStrings = CommonStrings.jm_getInstance()
        try do
            JR.lset(f, :valid, true)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VALIDATION)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Password: " <> JR.str(JR.get(this, :password)), this, JR.get(l_commonStrings, :IS_VALID)])
            end
            if !JR.call(StringValidationUtil.jm_getInstance(), :jm_isValidRequired, [JR.get(this, :password), 6, UserData.jstatic_MAXLEN()]) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VALIDATION)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Password is invalid", this, JR.get(l_commonStrings, :IS_VALID)])
                end
                JR.lset(f, :valid, false)
            end
            throw({:jreturn, JR.lget(f, :valid)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VALIDATIONERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Failed to validate form", "Password", JR.get(l_commonStrings, :IS_VALID), JR.lget(f, :e)])
            end
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getValidationInfo(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(StringValidationUtil.jm_getInstance(), :jm_isValidRequired, [JR.get(this, :password), 6, UserData.jstatic_MAXLEN()]) do
            throw({:jreturn, "Please enter a Password with more than 6 characters.<br />"})
        end
        l_stringUtil = StringUtil.jm_getInstance()
        throw({:jreturn, JR.get(l_stringUtil, :EMPTY_STRING)})
    end)
  end


  def jm_toVector(this, p_secret) when (is_binary(p_secret) or is_nil(p_secret)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :password, JR.call(StringUtil.jm_getInstance(), :jm_getNonNull, [JR.get(this, :password)]))
        l_random = JR.call(J.Random.jnew(), :jm_nextInt, [SuperCrypt.jstatic_KEYMAX()])
        l_vector = BasicArrayListD.jnew()
        JR.call(l_vector, :jm_add, [JR.call(l_random, :jm_toString, [])])
        JR.call(l_vector, :jm_add, [p_secret])
        JR.call(l_vector, :jm_add, [JR.call(SuperCrypt.jnew(l_random), :jm_encrypt, [JR.get(this, :password)])])
        throw({:jreturn, l_vector})
    end)
  end


  def jm_toHashMap(this, p_secret) when (is_binary(p_secret) or is_nil(p_secret)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :password, JR.call(StringUtil.jm_getInstance(), :jm_getNonNull, [JR.get(this, :password)]))
        l_values = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        l_random = JR.call(J.Random.jnew(), :jm_nextInt, [SuperCrypt.jstatic_KEYMAX()])
        JR.call(l_values, :jm_put, [JR.get(EntryData.jm_getInstance(), :ENCRYPTION), JR.call(l_random, :jm_toString, [])])
        JR.call(l_values, :jm_put, [UserData.jstatic_SECRET(), p_secret])
        JR.call(l_values, :jm_put, [UserData.jstatic_PASSWORD(), JR.call(SuperCrypt.jnew(l_random), :jm_encrypt, [JR.get(this, :password)])])
        throw({:jreturn, l_values})
    end)
  end
end


