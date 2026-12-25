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
# package org.allbinary.logic.communication.log

#ActualPlatform
defmodule LogFormatUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getO), do: JObject
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(LogFormatUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :timeStampUtil, nil)
    JR.put(this, :commonSeps, nil)
    JR.put(this, :NONE, nil)
    JR.put(this, :LOG_ERROR, nil)
    JR.put(this, :EMPTY, nil)
    JR.put(this, :STACK_TRACE, nil)
    JR.put(this, :TIME, nil)
    JR.put(this, :CLASS_NAME, nil)
    JR.put(this, :FUNCTION_CALL, nil)
    JR.put(this, :SPECIAL_MESSAGE, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :exceptionUtil, nil)
    JR.put(this, :nullUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :timeStampUtil, TimeStampUtil.jm_getInstance())
        JR.rput(this, :commonSeps, CommonSeps.jm_getInstance())
        JR.rput(this, :NONE, "None")
        JR.rput(this, :LOG_ERROR, "\nLog-Error: ")
        JR.rput(this, :EMPTY, "Empty")
        JR.rput(this, :STACK_TRACE, "\nStack Trace: ")
        JR.rput(this, :TIME, "Time: ")
        JR.rput(this, :CLASS_NAME, JR.get(JR.get(this, :commonSeps), :SPACE))
        JR.rput(this, :FUNCTION_CALL, JR.get(CommonLabels.jm_getInstance(), :COLON_SEP))
        JR.rput(this, :SPECIAL_MESSAGE, "> ")
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :exceptionUtil, ExceptionUtil.jm_getInstance())
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    LogFormatUtil.jstatic_instance()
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
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_get(this, p_className, p_functionName, p_specialMessage, p_exception) when (is_binary(p_className) or is_nil(p_className)) and (is_binary(p_functionName) or is_nil(p_functionName)) and (is_binary(p_specialMessage) or is_nil(p_specialMessage)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = __MODULE__.jm_getF(this, p_className, p_functionName)
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getO, [p_exception])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :SPECIAL_MESSAGE)])
        JR.call(l_stringBuffer, :jm_append, [p_specialMessage])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :commonSeps), :NEW_LINE)])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_getS(this, p_className, p_functionName, p_specialMessage) when (is_binary(p_className) or is_nil(p_className)) and (is_binary(p_functionName) or is_nil(p_functionName)) and (is_binary(p_specialMessage) or is_nil(p_specialMessage)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = __MODULE__.jm_getF(this, p_className, p_functionName)
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :SPECIAL_MESSAGE)])
        JR.call(l_stringBuffer, :jm_append, [p_specialMessage])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :commonSeps), :NEW_LINE)])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_getF(this, p_className, p_functionName) when (is_binary(p_className) or is_nil(p_className)) and (is_binary(p_functionName) or is_nil(p_functionName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :functionName, p_functionName)
        if (JR.lget(f, :functionName) == nil) do
            JR.lset(f, :functionName, JR.get(this, :NONE))
        end
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :TIME)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :timeStampUtil), :jm_getAsString, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :CLASS_NAME)])
        JR.call(l_stringBuffer, :jm_append, [p_className])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :FUNCTION_CALL)])
        JR.call(l_stringBuffer, :jm_append, [JR.lget(f, :functionName)])
        throw({:jreturn, l_stringBuffer})
    end)
  end


  def jm_getO(this, p_exception) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_exception != JR.get(JR.get(this, :nullUtil), :NULL_OBJECT)) do
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, [JR.get(this, :LOG_ERROR)])
            l_exceptionAsString = JR.call(p_exception, :jm_toString, [])
            if (l_exceptionAsString != nil) do
                JR.call(l_stringBuffer, :jm_append, [l_exceptionAsString])
            else
                JR.call(l_stringBuffer, :jm_append, [JR.get(this, :EMPTY)])
            end
            JR.call(l_stringBuffer, :jm_append, [JR.get(this, :STACK_TRACE)])
            if (p_exception != JR.get(JR.get(this, :nullUtil), :NULL_OBJECT)) do
                JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :exceptionUtil), :jm_getStackTrace, [p_exception])])
            else
                JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :stringUtil), :NULL_STRING)])
            end
            throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
        else
            throw({:jreturn, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)})
        end
    end)
  end
end


