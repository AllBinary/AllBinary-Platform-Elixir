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

defmodule GuiLog do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_showDialog), do: String
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(GuiLog.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logFormatUtil, nil)
    JR.put(this, :commonStrings, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logFormatUtil, LogFormatUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GuiLog.jstatic_instance()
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


  def jm_showDialog(this, p_msg) when (is_binary(p_msg) or is_nil(p_msg)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_error = JDialog.jnew()
        l_size = JR.int32(JR.string_length(p_msg) * 9)
        JR.lset(f, :x, l_size)
        if (JR.lget(f, :x) > 550) do
            JR.lset(f, :x, 550)
        end
        JR.call(JR.call(l_error, :jm_getContentPane, []), :jm_setLayout, [J.GridLayout.jnew(1, 1)])
        if (l_size > 255) do
            JR.lset(f, :y, 550)
            JR.call(l_error, :jm_setSize, [JR.lget(f, :x), JR.lget(f, :y)])
            JR.call(JR.call(l_error, :jm_getContentPane, []), :jm_add, [JScrollPane.jnew(JTextArea.jnew(p_msg))])
        else
            if (l_size > 0) do
            JR.lset(f, :y, 50)
            JR.call(l_error, :jm_setSize, [JR.lget(f, :x), JR.lget(f, :y)])
            JR.call(JR.call(l_error, :jm_getContentPane, []), :jm_add, [JScrollPane.jnew(JLabel.jnew(p_msg))])
        end
        end
        JR.call(l_error, :jm_show, [])
    end)
  end


  def jm_put(this, p_specialMessage, p_className, p_functionName) when (is_binary(p_specialMessage) or is_nil(p_specialMessage)) and (is_binary(p_className) or is_nil(p_className)) and (is_binary(p_functionName) or is_nil(p_functionName)) do
    _ = this
    JR.call(this, :jm_put, [p_specialMessage, p_className, p_functionName, nil])
  end

  def jm_put(this, p_specialMessage, p_anyType, p_functionName) when (is_binary(p_specialMessage) or is_nil(p_specialMessage)) and (is_binary(p_functionName) or is_nil(p_functionName)) do
    _ = this
    JR.call(this, :jm_put, [p_specialMessage, p_anyType, p_functionName, nil])
  end


  def jm_put(this, p_specialMessage, p_className, p_functionName, p_exception) when (is_binary(p_specialMessage) or is_nil(p_specialMessage)) and (is_binary(p_className) or is_nil(p_className)) and (is_binary(p_functionName) or is_nil(p_functionName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_data = JR.call(JR.get(this, :logFormatUtil), :jm_get, [p_specialMessage, p_className, p_functionName, p_exception])
            JR.call(this, :jm_showDialog, [l_data])
            IO.puts(JR.str(l_data))
            throw({:jreturn, l_data})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            PreLogUtil.jm_putOE(JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "put", JR.lget(f, :e))
            throw({:jreturn, "Logging Error"})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_put(this, p_specialMessage, p_anyType, p_functionName, p_exception) when (is_binary(p_specialMessage) or is_nil(p_specialMessage)) and (is_binary(p_functionName) or is_nil(p_functionName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_data = JR.call(JR.get(this, :logFormatUtil), :jm_get, [p_specialMessage, JR.class_name(p_anyType), p_functionName, p_exception])
            JR.call(this, :jm_showDialog, [l_data])
            IO.puts(JR.str(l_data))
            throw({:jreturn, l_data})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            PreLogUtil.jm_putOE(JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "put", JR.lget(f, :e))
            throw({:jreturn, "Logging Error"})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


end


