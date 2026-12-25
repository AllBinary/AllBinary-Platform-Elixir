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
# package org.allbinary.midlet

#AndroidToJ2ME
defmodule ProgressMidlet do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AllBinaryMidlet
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :abeClientInformation, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_clientInformationFactory) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_clientInformationFactory)
    this
  end

  def jinit(this, p_clientInformationFactory) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      AllBinaryMidlet.jinit(this)
      jinitfields(this)
        JR.call(Globals.jm_getInstance(), :jm_init, [JR.call(TsUtil.jm_getInstance(), :jm_getClassClassLoader, [this]), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)])
        JR.call(this, :jm_preInit, [])
        JR.rput(this, :abeClientInformation, JR.call(p_clientInformationFactory, :jm_getInstance, []))
    end)
  end


  def jm_preInit(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_exitProgress(this, p_isProgress) when is_boolean(p_isProgress) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_processor = JR.call(MidletExitProcessorFactory.jm_getInstance(), :jm_getExitInstance, [this])
        try do
            l_primaryThreadPool = PrimaryThreadPool.jm_getInstance()
            l_runnable = ExitRunnable.jnew(this, l_processor, p_isProgress)
            JR.call(l_primaryThreadPool, :jm_runTask, [l_runnable])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "exit", JR.lget(f, :e)])
            try do
                JR.call(l_processor, :jm_process, [])
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "Exception", J.Exception) ->
                            JR.lset(f, :e2, jexception)
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "exit", JR.lget(f, :e)])
                        true -> throw({:jexception, jexception})
                    end
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_exitProgress(this, a1), do: JR.scall(AllBinaryMidlet, :jm_exitProgress, [this, a1])
end


