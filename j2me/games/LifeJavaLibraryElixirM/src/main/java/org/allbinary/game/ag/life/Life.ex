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
# package org.allbinary.game.ag.life

defmodule Life do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [LifeInterface]
  def jstatic_method?(:jm_createLife, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NO_LIFE(), do: JR.static_get(__MODULE__, :NO_LIFE, fn -> nil end)
  def jstatic_set_NO_LIFE(value), do: JR.static_put(__MODULE__, :NO_LIFE, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NO_LIFE, fn -> jstatic_set_NO_LIFE(Life.jm_createLife()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :lives, 0)
    JR.put(this, :startLives, 0)
    JR.put(this, :maxlives, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jm_createLife() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      f = JR.frame()
      _ = f
        try do
            throw({:jreturn, Life.jnew(JR.int16(0), JR.int16(0))})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.exception("RuntimeException", "")})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jnew(p_lives, p_maxlives) when is_integer(p_lives) and is_integer(p_maxlives) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_lives, p_maxlives)
    this
  end

  def jinit(this, p_lives, p_maxlives) when is_integer(p_lives) and is_integer(p_maxlives) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :maxlives, p_maxlives)
        if (p_lives > JR.get(this, :maxlives)) do
            throw({:jexception, JR.exception("Exception", "To Many Lives")})
        end
        JR.put(this, :lives, p_lives)
        JR.put(this, :startLives, p_lives)
    end)
  end


  def jm_get(this) do
    _ = this
    JR.get(this, :lives)
  end


  def jm_set(this, p_lives) when is_integer(p_lives) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :lives, p_lives)
    end)
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :lives, JR.get(this, :startLives))
    end)
  end


  def jm_add(this, p_lives) when is_integer(p_lives) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !__MODULE__.jm_reachedLimit(this) do
            if (JR.int32(JR.get(this, :lives) + p_lives) <= JR.int32(JR.call(this, :jm_getMaxlives, []))) do
                JR.put(this, :lives, JR.int16((JR.int32(JR.get(this, :lives) + p_lives))))
            else
                JR.put(this, :lives, JR.call(this, :jm_getMaxlives, []))
            end
        end
    end)
  end


  def jm_isAlive(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.int32(JR.get(this, :lives)) <= 0) do
            throw({:jreturn, false})
        else
            throw({:jreturn, true})
        end
    end)
  end


  def jm_getMaxlives(this) do
    _ = this
    JR.get(this, :maxlives)
  end


  def jm_reachedLimit(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((JR.get(this, :lives) > JR.get(this, :maxlives)) || (JR.int32(JR.get(this, :lives)) < 0)) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_deaths(this, p_lives) when is_integer(p_lives) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !__MODULE__.jm_reachedLimit(this) do
            if (JR.int32(JR.get(this, :lives) - p_lives) >= 0) do
                JR.put(this, :lives, JR.int16((JR.int32(JR.get(this, :lives) - p_lives))))
            else
                JR.put(this, :lives, 0)
            end
        end
    end)
  end


  def jm_getStartLives(this) do
    _ = this
    JR.get(this, :startLives)
  end


  def jm_setStartLives(this, p_startLives) when is_integer(p_startLives) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :startLives, p_startLives)
    end)
  end
end


