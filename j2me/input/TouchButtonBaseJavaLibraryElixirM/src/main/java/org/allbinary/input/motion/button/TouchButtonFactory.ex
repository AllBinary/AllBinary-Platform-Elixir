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
# package org.allbinary.input.motion.button

defmodule TouchButtonFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setList), do: BasicArrayList
  def jparam_type(_), do: nil

def jstatic_SINGLETON(), do: JR.static_get(__MODULE__, :SINGLETON, fn -> nil end)
  def jstatic_set_SINGLETON(value), do: JR.static_put(__MODULE__, :SINGLETON, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SINGLETON, fn -> jstatic_set_SINGLETON(TouchButtonFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :lockObject, nil)
    JR.put(this, :LIST, nil)
    JR.put(this, :list, nil)
    JR.put(this, :savedList, nil)
    JR.put(this, :saved, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :lockObject, SynchObject.jnew())
        JR.rput(this, :LIST, JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getImmutableInstance, []))
        JR.rput(this, :list, JR.get(this, :LIST))
        JR.rput(this, :savedList, JR.get(this, :LIST))
        JR.put(this, :saved, false)
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    TouchButtonFactory.jstatic_SINGLETON()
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
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_defaultList(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :list, JR.get(this, :LIST))
        JR.call(this, :jm_toggle, [false, JR.get(this, :LIST)])
    end)
  end


  def jm_toggle(this, p_save, p_list) when is_boolean(p_save) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            if (p_list != JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getImmutableInstance, [])) do
                JR.rput(this, :savedList, p_list)
                if !JR.get(this, :saved) do
                    JR.rput(this, :list, JR.get(this, :savedList))
                end
            else
                if p_save do
                    if !JR.get(this, :saved) do
                        JR.put(this, :saved, true)
                        JR.rput(this, :savedList, JR.get(this, :list))
                        JR.rput(this, :list, JR.get(this, :LIST))
                    else
                        nil
                    end
                else
                    JR.rput(this, :list, JR.get(this, :savedList))
                    JR.put(this, :saved, false)
                end
            end
        end)
    end)
  end


  def jm_setList(this, p_list) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_list == nil) do
            throw({:jexception, JR.exception("Exception", "Null List")})
        end
        JR.rput(this, :list, p_list)
    end)
  end


  def jm_getList(this) do
    _ = this
    JR.get(this, :list)
  end
end


