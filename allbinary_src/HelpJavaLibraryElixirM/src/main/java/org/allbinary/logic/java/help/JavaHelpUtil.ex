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
# package org.allbinary.logic.java.help

defmodule JavaHelpUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(:jm_main, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_show), do: HelpSet
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(JavaHelpUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :point, nil)
    JR.put(this, :dimension, nil)
    JR.put(this, :contextSensitiveHelpActionEvent, nil)
    JR.put(this, :commonStrings, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :point, J.Point.jnew(0, 0))
        JR.rput(this, :dimension, Dimension.jnew(640, 480))
        JR.rput(this, :contextSensitiveHelpActionEvent, ActionEvent.jnew(JLabel.jnew(), ActionEvent.jstatic_ACTION_FIRST(), nil))
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    JavaHelpUtil.jstatic_instance()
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


  def jm_getHelpSet(this, p_filePath) when (is_binary(p_filePath) or is_nil(p_filePath)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_helpSetURI = JR.call(J.File.jnew(p_filePath), :jm_toURI, [])
            l_helpSetURL = JR.call(l_helpSetURI, :jm_toURL, [])
            throw({:jreturn, JR.call(this, :jm_getHelpSet, [l_helpSetURL])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), JavaHelpUtil.jm_getInstance(), "set", JR.lget(f, :e)])
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_getHelpSet(this, p_url) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            throw({:jreturn, HelpSet.jnew(nil, p_url)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), JavaHelpUtil.jm_getInstance(), "set", JR.lget(f, :e)])
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end



  def jm_show(this, p_helpSet) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_helpBroker = JR.call(p_helpSet, :jm_createHelpBroker, [])
            JR.call(l_helpBroker, :jm_setLocation, [JR.get(this, :point)])
            JR.call(l_helpBroker, :jm_setSize, [JR.get(this, :dimension)])
            JR.call(DisplayHelpFromSource.jnew(l_helpBroker), :jm_actionPerformed, [JR.get(this, :contextSensitiveHelpActionEvent)])
            JR.call(JR.get(this, :logUtil), :jm_putF, ["CSH Action", JavaHelpUtil.jm_getInstance(), "show"])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), JavaHelpUtil.jm_getInstance(), "show", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_main(p_args) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      f = JR.frame()
      _ = f
        try do
            l_javaHelpUtil = JavaHelpUtil.jm_getInstance()
            JR.call(l_javaHelpUtil, :jm_show, [JR.call(l_javaHelpUtil, :jm_getHelpSet, ["G:/mnt/bc/mydev/working/automation/InputAutomationJavaApplication/AllBinaryInputAutomationHelp/AllBinaryInputAutomation.hs"])])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            nil
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


