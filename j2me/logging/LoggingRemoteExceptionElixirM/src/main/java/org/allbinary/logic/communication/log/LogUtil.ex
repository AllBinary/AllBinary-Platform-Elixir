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
defmodule LogUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_putL), do: Log
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(LogUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :MESSAGE, nil)
    JR.put(this, :isFirstException, false)
    JR.put(this, :timeDelayHelper, nil)
    JR.put(this, :abeClientInformation, nil)
    JR.put(this, :stringBuffer, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :MESSAGE, "message")
        JR.put(this, :isFirstException, true)
        JR.rput(this, :timeDelayHelper, TimeDelayHelper.jnew(200000))
        
        JR.rput(this, :stringBuffer, StringMaker.jnew())
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    LogUtil.jstatic_instance()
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


  def jm_putL(this, p_log) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_log == nil) do
            throw({:jreturn, nil})
        end
        l_specialMessage = JR.call(p_log, :jm_getSpecialMessage, [])
        l_anyType = JR.call(p_log, :jm_getObject, [])
        l_functionName = JR.call(p_log, :jm_getFunctionName, [])
        l_exception = JR.call(p_log, :jm_getThrowable, [])
        JR.call(this, :jm_put, [l_specialMessage, l_anyType, l_functionName, l_exception])
    end)
  end


  def jm_putF(this, p_specialMessage, p_anyType, p_functionName) when (is_binary(p_specialMessage) or is_nil(p_specialMessage)) and (is_binary(p_functionName) or is_nil(p_functionName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_putFS(this, p_specialMessage, p_className, p_functionName) when (is_binary(p_specialMessage) or is_nil(p_specialMessage)) and (is_binary(p_className) or is_nil(p_className)) and (is_binary(p_functionName) or is_nil(p_functionName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_put(this, p_specialMessage, p_anyType, p_functionName, p_exception) when (is_binary(p_specialMessage) or is_nil(p_specialMessage)) and (is_binary(p_functionName) or is_nil(p_functionName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (p_exception != nil) do
            if (JR.call(JR.class_name(p_exception), :jm_compareTo, [JR.call("XmlRpcException", :jm_getName, [])]) == 0) do
                throw({:jreturn, nil})
            end
            if (JR.call(JR.class_name(p_exception), :jm_compareTo, [JR.call("IOException", :jm_getName, [])]) == 0) do
                throw({:jreturn, nil})
            end
            if (JR.get(this, :isFirstException) || JR.call(JR.get(this, :timeDelayHelper), :jm_isTimeTNT, [])) do
                JR.lset(f, :className, JR.get(CommonStrings.jm_getInstance(), :EMPTY))
                JR.put(this, :isFirstException, false)
                if ((p_anyType != nil) && (JR.class_name(p_anyType) != nil)) do
                    JR.lset(f, :className, JR.new_string(JR.class_name(p_anyType)))
                end
                l_message = JR.call(LogFormatUtil.jm_getInstance(), :jm_get, [JR.lget(f, :className), p_functionName, p_specialMessage, p_exception])
                try do
                    IO.puts(JR.str("Eeeek"))
                    if (JR.get(this, :abeClientInformation) == nil) do
                        throw({:jexception, JR.exception("RuntimeException", "")})
                    end
                    l_hashtable = JR.call(JR.get(this, :abeClientInformation), :jm_toHashtable, [])
                    JR.call(JR.get(this, :stringBuffer), :jm_delete, [0, JR.call(JR.get(this, :stringBuffer), :jm_length, [])])
                    JR.call(JR.get(this, :stringBuffer), :jm_append, [l_message])
                    JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)])
                    JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.call(SpecialMessageUtil.jm_getInstance(), :jm_get, [])])
                    JR.call(l_hashtable, :jm_put, [JR.get(this, :MESSAGE), JR.call(JR.get(this, :stringBuffer), :jm_toString, [])])
                    JR.call(XmlRpcRemoteLogClient.jnew(JR.get(this, :abeClientInformation)), :jm_get, [l_hashtable])
                catch
                    jkind, jreason ->
                        jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                        cond do
                            true ->
                                JR.lset(f, :e, jexception)
                    IO.puts(JR.str("Exception"))
                    JR.call(JR.lget(f, :e), :jm_printStackTrace, [])
                        end
                end
            end
        end
    end)
  end
end


