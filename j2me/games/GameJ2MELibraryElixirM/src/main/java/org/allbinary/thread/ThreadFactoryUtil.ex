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
# package org.allbinary.thread

defmodule ThreadFactoryUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getInstanceGameCanvasRunnable), do: GameCanvasRunnableInterface
  def jparam_type(:jm_getInstanceForRunnable), do: ABRunnable
  def jparam_type(:jm_start), do: J.Thread
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(ThreadFactoryUtil.jnew()) end)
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
    ThreadFactoryUtil.jstatic_instance()
  end


  def jm_getInstanceGameCanvasRunnable(this, p_runnable) do
    _ = this
    __MODULE__.jm_getInstanceType(this, p_runnable, JR.call(p_runnable, :jm_getType, []))
  end


  def jm_getInstanceForRunnable(this, p_runnable) do
    _ = this
    __MODULE__.jm_getInstanceType(this, p_runnable, JR.call(p_runnable, :jm_getType, []))
  end


  def jm_getInstanceType(this, p_runnable, p_type) when is_integer(p_type) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_commonStrings = CommonStrings.jm_getInstance()
        if J2MEUtil.jm_isHTML() do
            if ((p_type == DemoCanvas.jstatic_TYPE()) || (p_type == AllBinaryGameCanvas.jstatic_TYPE())) do
                l_demoGameSingleThreadStartRunnable = RunnableCanvasSingleThreadStartRunnable.jnew(p_runnable)
                PreLogUtil.jm_put(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Using Pseudo Thread for DemoCanvas/AllBinaryGameCanvas under PlayN/HTML5: "]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [p_runnable])]), :jm_toString, []), this, JR.get(l_commonStrings, :CONSTRUCTOR))
                JR.lset(f, :primaryThreadPool, PrimaryThreadPool.jm_getInstance())
                JR.call(JR.lget(f, :primaryThreadPool), :jm_runTask, [l_demoGameSingleThreadStartRunnable])
            else
                PreLogUtil.jm_put(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Using Pseudo Thread for Runnable under PlayN/HTML5: "]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [p_runnable])]), :jm_toString, []), this, JR.get(l_commonStrings, :CONSTRUCTOR))
                JR.lset(f, :primaryThreadPool, PrimaryThreadPool.jm_getInstance())
                JR.call(JR.lget(f, :primaryThreadPool), :jm_runTask, [p_runnable])
            end
        end
        l_thread = J.Thread.jnew(p_runnable, JR.call(p_runnable, :jm_toString, []))
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_thread, :jm_toString, []), this, JR.get(l_commonStrings, :CONSTRUCTOR)])
        throw({:jreturn, l_thread})
    end)
  end


  def jm_start(this, p_thread) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_thread, :jm_start, [])
    end)
  end
end


