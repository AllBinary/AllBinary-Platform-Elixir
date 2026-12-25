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
# package org.allbinary.media.audio

defmodule Sound do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [SoundInterface, J.Runnable]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setPlayerP), do: Player
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :resource, nil)
    JR.put(this, :player, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :player, NoPlayer.jstatic_NO_PLAYER())
    nil
  end


  def jnew(p_resource) when (is_binary(p_resource) or is_nil(p_resource)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_resource)
    this
  end

  def jinit(this, p_resource) when (is_binary(p_resource) or is_nil(p_resource)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :resource, p_resource)
    end)
  end


  def jm_getResource(this) do
    _ = this
    JR.get(this, :resource)
  end


  def jm_getPlayerP(this) do
    _ = this
    JR.get(this, :player)
  end


  def jm_setPlayerP(this, p_player) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :player, p_player)
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getDuration(this) do
    _ = this
    -1
  end


  def jm_run(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :player), :jm_start, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            PreLogUtil.jm_put(JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :RUN))
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


