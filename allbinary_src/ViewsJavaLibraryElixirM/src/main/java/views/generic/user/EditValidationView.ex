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
# package views.generic.user

defmodule EditValidationView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: UserView
  def jinterfaces(), do: [ValidationComponentInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toValidationInfoNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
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
        UserView.jinit(this, p_transformInfoInterface)
        EditValidationView.jinitfields(this)
    end)
  end


  def jm_isValid(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if (JR.call(UserName.jm_getInstance(), :jm_isValid, [JR.call(JR.call(this, :jm_getWeblisketSession, []), :jm_getUserName, [])]) == false) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Failed to validate username", this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
                end
                throw({:jreturn, false})
            end
            JR.rput(this, :user, JR.call(UserEntityFactory.jm_getInstance(), :jm_getUser, [JR.call(JR.call(this, :jm_getWeblisketSession, []), :jm_getUserName, [])]))
            if (JR.get(this, :user) == nil) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["User does not exist", this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
                end
                throw({:jreturn, false})
            end
            if (JR.call(JR.get(this, :user), :jm_isValid, []) == false) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["User exists but is invalid - Probably manually modified", this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
                end
                throw({:jreturn, false})
            end
            throw({:jreturn, true})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEWERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Failed to validate", this, JR.get(JR.get(this, :commonStrings), :IS_VALID), JR.lget(f, :e)])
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
            if (JR.call(UserName.jm_getInstance(), :jm_isValid, [JR.call(JR.call(this, :jm_getWeblisketSession, []), :jm_getUserName, [])]) == false) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Failed to validate username", this, "validationInfo()"])
                end
                JR.call(l_stringBuffer, :jm_append, ["Session User Name is not valid - Your session data has been logged!"])
            end
            if (JR.get(this, :user) == nil) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["User does not exist", this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
                end
                JR.call(l_stringBuffer, :jm_append, ["User profile does not exist - Your session data has been logged!"])
            end
            if (JR.call(JR.get(this, :user), :jm_isValid, []) == false) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["User exists but is invalid - Probably manually modified", this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
                end
                JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :user), :jm_validationInfo, [])])
            end
            throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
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


  def jm_toValidationInfoDoc(this) do
    _ = this
    nil
  end


  def jm_toValidationInfoNode(this, p_document) do
    _ = this
    nil
  end


  def jm_getTransformInfoInterface(this) do
    _ = this
    JR.scall(UserView, :jm_getTransformInfoInterface, [this])
  end
end


