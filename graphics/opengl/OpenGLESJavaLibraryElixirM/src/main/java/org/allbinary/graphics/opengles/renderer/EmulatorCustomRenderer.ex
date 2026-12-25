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
# package org.allbinary.graphics.opengles.renderer

defmodule EmulatorCustomRenderer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :renderStrings, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :renderStrings, RendererStrings.jm_getInstance())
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


  def jm_onSurfaceCreated(this, p_gl, p_eglConfig) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :renderStrings), :ON_SURFACE_CREATED)])
        l_initEmulatorFactory = InitEmulatorFactory.jm_getInstance()
        if !JR.call(l_initEmulatorFactory, :jm_isInitEmulator, []) do
            try do
                l_WAIT_FOR_EMULATOR = "Waiting on Emulator Initialization"
                JR.jwhile(fn -> !JR.call(l_initEmulatorFactory, :jm_isInitEmulator, []) end, fn ->
                    PreLogUtil.jm_put(l_WAIT_FOR_EMULATOR, this, JR.get(JR.get(this, :renderStrings), :ON_SURFACE_CREATED))
                    J.Thread.jm_sleep(180)
                end)
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "Exception", J.Exception) ->
                            JR.lset(f, :e, jexception)
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :renderStrings), :ON_SURFACE_CREATED), JR.lget(f, :e)])
                        true -> throw({:jexception, jexception})
                    end
            end
        end
    end)
  end
end


