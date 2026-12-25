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
# package org.allbinary.game.identification

defmodule GroupFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getNextGroupByName), do: String
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(GroupFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :NULL_GROUP_ARRAY, nil)
    JR.put(this, :list, nil)
    JR.put(this, :index, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :NULL_GROUP_ARRAY, JR.anew(0, nil))
        JR.rput(this, :list, BasicArrayListD.jnew())
        JR.put(this, :index, 0)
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
    GroupFactory.jstatic_instance()
  end


  def jm_getNextGroup(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_group = JR.aget(JR.get(JR.get(this, :list), :objectArray), JR.get(this, :index))
        JR.postinc(this, :index, 1, :int32)
        throw({:jreturn, l_group})
    end)
  end


  def jm_getNextGroupByName(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_group = JR.call(this, :jm_getNextGroup, [])
        JR.call(l_group, :jm_setName, [p_name])
        throw({:jreturn, l_group})
    end)
  end


  def jm_init(this, p_groups, p_nameArray) when is_integer(p_groups) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_stringMaker = StringMaker.jnew()
        l_stringUtil = StringUtil.jm_getInstance()
        l_TEAM = "Team "
        JR.call(JR.get(this, :list), :jm_clear, [])
        JR.put(this, :index, 0)
        JR.lset(f, :size, JR.call(JR.get(this, :list), :jm_size, []))
        JR.lset(f, :name, nil)
        JR.jwhile(fn -> (JR.lget(f, :size) < JR.int32(p_groups)) end, fn ->
            JR.lset(f, :name, JR.get(l_stringUtil, :EMPTY_STRING))
            if (JR.lget(f, :size) < JR.alength(p_nameArray)) do
                JR.lset(f, :name, JR.aget(p_nameArray, JR.lget(f, :size)))
            else
                JR.call(l_stringMaker, :jm_delete, [0, JR.call(l_stringMaker, :jm_length, [])])
                JR.lset(f, :name, JR.call(JR.call(JR.call(l_stringMaker, :jm_append, [l_TEAM]), :jm_appendint, [JR.lget(f, :size)]), :jm_toString, []))
            end
            JR.call(JR.get(this, :list), :jm_add, [GameGroup.jnew(JR.lget(f, :name), JR.int16((JR.int32(JR.lget(f, :size) + 3))))])
            JR.lpostinc(f, :size, 1, :int32)
        end)
    end)
  end
end


