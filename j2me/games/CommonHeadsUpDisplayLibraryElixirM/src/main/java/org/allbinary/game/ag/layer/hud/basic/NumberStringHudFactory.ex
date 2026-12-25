# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.game.ag.layer.hud.basic

defmodule NumberStringHudFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(NullUtil.jm_getInstance()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :NULL_NUMBER_STRING_HUD, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :NULL_NUMBER_STRING_HUD, JR.call(this, :jm_createHud, []))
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
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (NumberStringHudFactory.jstatic_instance() == NullUtil.jm_getInstance()) do
            NumberStringHudFactory.jstatic_set_instance(NumberStringHudFactory.jnew())
        end
        throw({:jreturn, NumberStringHudFactory.jstatic_instance()})
    end)
  end


  def jm_createHud(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            throw({:jreturn, NumberStringHud.jnew(JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), 9, JR.get(BasicHudFactory.jm_getInstance(), :ABSOLUTE), 1, 0, JR.get(BasicColorFactory.jm_getInstance(), :NULL_COLOR))})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_logUtil = LogUtil.jm_getInstance()
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(l_logUtil, :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :CONSTRUCTOR), JR.lget(f, :e)])
            throw({:jexception, JR.exception("RuntimeException", "")})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


