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
# package org.allbinary.logic.communication.smtp.queue

defmodule BasicEmailQueue do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicQueue
  def jinterfaces(), do: [EmailQueueInterface]
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_offer), do: EmailInterface
  def jparam_type(:jm_remove), do: EmailInterface
  def jparam_type(:jm_post), do: EmailInterface
  def jparam_type(:jm_send), do: EmailInterface
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)
def jstatic_basicEmailQueue(), do: JR.static_get(__MODULE__, :basicEmailQueue, fn -> nil end)
  def jstatic_set_basicEmailQueue(value), do: JR.static_put(__MODULE__, :basicEmailQueue, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(BasicEmailQueue.jnew()) end)
    end)
    nil
  end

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


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      BasicQueue.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_getInstance() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (BasicEmailQueue.jstatic_basicEmailQueue() == nil) do
            BasicEmailQueue.jstatic_set_basicEmailQueue(BasicEmailQueue.jnew())
        end
        throw({:jreturn, BasicEmailQueue.jstatic_basicEmailQueue()})
    end)
  end


  def jm_offer(this, p_emailInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_offer, [p_emailInterface])
        __MODULE__.jm_post(this, p_emailInterface)
        throw({:jreturn, true})
    end)
  end


  def jm_remove(this, p_emailInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_remove(this, p_emailInterface)
    end)
  end


  def jm_remove(this) do
    _ = this
    nil
  end


  def jm_post(this, p_emailInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        if __MODULE__.jm_send(this, p_emailInterface) do
            __MODULE__.jm_remove(this, p_emailInterface)
            JR.call(this, :jm_processAllUnsent, [])
        end
    end)
  end


  def jm_processAllUnsent(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_size = JR.call(JR.get(this, :queueVector), :jm_size, [])
        (jloop_n69268 = fn jloop_n69268, l_index ->
          if (l_index < l_size) do
            l_emailInterface = JR.call(JR.get(this, :queueVector), :jm_get, [l_index])
            if __MODULE__.jm_send(this, l_emailInterface) do
                __MODULE__.jm_remove(this, l_emailInterface)
                JR.call(this, :jm_processAllUnsent, [])
            end
            jloop_n69268.(jloop_n69268, JR.int32(l_index + 1))
          end
        end
        jloop_n69268.(jloop_n69268, 0))
    end)
  end


  def jm_send(this, p_emailInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :EMAILLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Sending: " <> JR.str(JR.call(p_emailInterface, :jm_log, [])), this, "send"])
            end
            Transport.jm_send(JR.call(p_emailInterface, :jm_getMimeMessage, []))
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :EMAILLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Email Send Debug: " <> JR.str(JR.call(p_emailInterface, :jm_getDebugInfo, [])), this, "send"])
            end
            throw({:jreturn, true})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :EMAILLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Failed Email Send Debug: " <> JR.str(JR.call(p_emailInterface, :jm_getDebugInfo, [])), this, "send", JR.lget(f, :e)])
            end
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


