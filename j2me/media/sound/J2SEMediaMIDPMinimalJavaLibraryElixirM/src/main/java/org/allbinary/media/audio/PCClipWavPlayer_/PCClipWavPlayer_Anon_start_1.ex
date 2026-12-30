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
# package org.allbinary.media.audio.PCClipWavPlayer

defmodule PCClipWavPlayer_Anon_start_1 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ARunnable
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :token, 0)
    JR.put(this, :jouter, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_token, p_jouter) when is_integer(p_token) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_token, p_jouter)
    this
  end

  def jinit(this, p_token, p_jouter) when is_integer(p_token) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        ARunnable.jinit(this)
        PCClipWavPlayer_Anon_start_1.jinitfields(this)
        JR.put(this, :token, p_token)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_run(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :jouter), :jm_start2, [JR.get(this, :token)])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            PreLogUtil.jm_putOE(JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e))
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


