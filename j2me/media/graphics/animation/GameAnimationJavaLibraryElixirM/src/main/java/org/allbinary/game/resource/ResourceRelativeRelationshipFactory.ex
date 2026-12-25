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
# package org.allbinary.game.resource

defmodule ResourceRelativeRelationshipFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [ResourceRelativeRelationshipFactoryInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getResourceRelativeRelationshipList), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :basicArrayListUtil, nil)
    JR.put(this, :hashtable, nil)
    JR.put(this, :initialized, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :basicArrayListUtil, BasicArrayListUtil.jm_getInstance())
        JR.rput(this, :hashtable, JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, []))
        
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


  def jm_init(this, p_level) when is_integer(p_level) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setInitialized, [true])
    end)
  end


  def jm_getResourceRelativeRelationshipList(this, p_resource) when (is_binary(p_resource) or is_nil(p_resource)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_listCanBeNull = JR.call(JR.get(this, :hashtable), :jm_get, [p_resource])
        if (l_listCanBeNull == nil) do
            throw({:jreturn, JR.call(JR.get(this, :basicArrayListUtil), :jm_getImmutableInstance, [])})
        end
        throw({:jreturn, l_listCanBeNull})
    end)
  end


  def jm_addResourceRelativeRelationship(this, p_resource, p_hardPoint) when (is_binary(p_resource) or is_nil(p_resource)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :list, JR.call(this, :jm_getResourceRelativeRelationshipList, [p_resource]))
        if (JR.lget(f, :list) == JR.call(JR.get(this, :basicArrayListUtil), :jm_getImmutableInstance, [])) do
            JR.lset(f, :list, BasicArrayListD.jnew())
        end
        JR.call(JR.lget(f, :list), :jm_add, [p_hardPoint])
        JR.call(JR.get(this, :hashtable), :jm_put, [p_resource, JR.lget(f, :list)])
    end)
  end


  def jm_isLoadingLevel(this, p_level) when is_integer(p_level) do
    _ = this
    false
  end


  def jm_isFeature(this) do
    _ = this
    false
  end


  def jm_setInitialized(this, p_initialized) when is_boolean(p_initialized) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :initialized, p_initialized)
    end)
  end


  def jm_isInitialized(this) do
    _ = this
    JR.get(this, :initialized)
  end
end


