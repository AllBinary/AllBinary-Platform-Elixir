# Generated Code Do Not Modify
# package org.allbinary.thread

defmodule ThreadObjectUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_notifyObject), do: JObject
  def jparam_type(:jm_waitObject), do: JObject
  def jparam_type(:jm_processThread), do: J.Runnable
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(ThreadObjectUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :NULL_PRIORITY_RUNNABLE, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :NULL_PRIORITY_RUNNABLE, NullPriorityRunnable.jnew())
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    ThreadObjectUtil.jstatic_instance()
  end


  def jm_notifyObject(this, p_anyType) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_anyType, :jm_notify, [])
    end)
  end


  def jm_waitObject(this, p_anyType) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_anyType, :jm_wait, [])
    end)
  end


  def jm_waitObjectFor(this, p_anyType, p_delay) when is_integer(p_delay) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(TsUtil.jm_getInstance(), :jm_waitFor, [p_anyType, p_delay])
    end)
  end


  def jm_processThread(this, p_runnable) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_thread = J.Thread.jnew(p_runnable)
        JR.call(l_thread, :jm_start, [])
    end)
  end
end


