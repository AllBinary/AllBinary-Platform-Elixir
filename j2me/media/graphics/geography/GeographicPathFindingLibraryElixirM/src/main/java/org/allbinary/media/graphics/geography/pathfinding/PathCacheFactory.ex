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
# package org.allbinary.media.graphics.geography.pathfinding

defmodule PathCacheFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_remove), do: J.Integer
  def jparam_type(:jm_getOrCreate), do: J.Integer
  def jparam_type(_), do: nil

def jstatic_pathFactory(), do: JR.static_get(__MODULE__, :pathFactory, fn -> PathCacheFactory.jnew() end)
  def jstatic_set_pathFactory(value), do: JR.static_put(__MODULE__, :pathFactory, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :basicArrayListUtil, nil)
    JR.put(this, :hashtable, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :basicArrayListUtil, BasicArrayListUtil.jm_getInstance())
        JR.put(this, :hashtable, JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, []))
    nil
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


  def jm_getInstance() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, PathCacheFactory.jstatic_pathFactory()})
    end)
  end


  def jm_getSize(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.call(JR.get(this, :hashtable), :jm_size, [])})
    end)
  end


  def jm_add(this, p_pathId, p_list) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pathId, p_pathId)
      JR.lset(f, :list, p_list)
        JR.call(JR.get(this, :hashtable), :jm_put, [JR.lget(f, :pathId), JR.lget(f, :list)])
    end)
  end


  def jm_remove(this, p_pathId) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pathId, p_pathId)
        JR.call(JR.get(this, :hashtable), :jm_remove, [JR.lget(f, :pathId)])
    end)
  end


  def jm_removeAll(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :hashtable), :jm_clear, [])
        if (JR.call(JR.get(this, :hashtable), :jm_size, []) > 0) do
            throw({:jexception, JR.exception("Exception", "Did not clear")})
        end
    end)
  end


  def jm_getOrCreate(this, p_pathIdInteger) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pathIdInteger, p_pathIdInteger)
        JR.lset(f, :listCanBeNull, JR.call(JR.get(this, :hashtable), :jm_get, [JR.lget(f, :pathIdInteger)]))
        if (JR.lget(f, :listCanBeNull) == nil) do
            JR.lset(f, :listCanBeNull, JR.call(JR.get(this, :basicArrayListUtil), :jm_getImmutableInstance, []))
        end
        throw({:jreturn, JR.lget(f, :listCanBeNull)})
    end)
  end
end


