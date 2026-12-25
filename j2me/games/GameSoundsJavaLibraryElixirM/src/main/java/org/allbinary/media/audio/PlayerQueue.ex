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

defmodule PlayerQueue do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_add), do: Sound
  def jparam_type(_), do: nil

def jstatic_TOTAL(), do: "Sounds In Queue: "
  def jstatic_set_TOTAL(value), do: JR.static_put(__MODULE__, :TOTAL, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :commonStrings, nil)
    JR.put(this, :list, nil)
    JR.put(this, :max, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :list, BasicArrayListD.jnew())
        
    nil
  end


  def jnew(p_max) when is_integer(p_max) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_max)
    this
  end

  def jinit(this, p_max) when is_integer(p_max) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :max, p_max)
    end)
  end


  def jm_add(this, p_sound) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if !JR.call(JR.get(this, :list), :jm_contains, [p_sound]) do
                JR.call(JR.get(this, :list), :jm_add, [p_sound])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            PreLogUtil.jm_put(JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :ADD))
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_process(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :sound, NoSound.jm_getInstance())
        try do
            JR.lset(f, :played, false)
            if (JR.call(JR.get(this, :list), :jm_size, []) > 0) do
                JR.lset(f, :sound, JR.call(JR.get(this, :list), :jm_removeAt, [0]))
                if (JR.lget(f, :sound) != nil) do
                    JR.call(JR.call(JR.lget(f, :sound), :jm_getPlayerP, []), :jm_start, [])
                end
                JR.jwhile(fn -> (JR.call(JR.get(this, :list), :jm_size, []) > JR.get(this, :max)) end, fn ->
                    JR.call(JR.get(this, :list), :jm_removeAt, [0])
                end)
                JR.lset(f, :played, true)
            end
            throw({:jreturn, JR.lget(f, :played)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.lset(f, :resource, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
            if (JR.lget(f, :sound) != nil) do
                JR.lset(f, :resource, JR.call(JR.lget(f, :sound), :jm_getResource, []))
            end
            PreLogUtil.jm_put(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)]), :jm_append, [JR.lget(f, :resource)]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :PROCESS))
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :list), :jm_clear, [])
    end)
  end


  def jm_toString(this) do
    _ = this
    JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [PlayerQueue.jstatic_TOTAL()]), :jm_appendint, [JR.call(JR.get(this, :list), :jm_size, [])]), :jm_toString, [])
  end
end


