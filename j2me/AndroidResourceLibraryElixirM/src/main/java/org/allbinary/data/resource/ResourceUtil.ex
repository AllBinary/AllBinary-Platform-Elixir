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
# package org.allbinary.data.resource

#Android
defmodule ResourceUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setContextFromActivity), do: Activity
  def jparam_type(:jm_setContext), do: Context
  def jparam_type(:jm_getResourceId), do: String
  def jparam_type(:jm_setResources), do: Resources
  def jparam_type(:jm_getResourceAsStream), do: String
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(ResourceUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :context, nil)
    JR.put(this, :resources, nil)
    JR.put(this, :hashMap, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :context, JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT))
        JR.rput(this, :resources, JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT))
        JR.rput(this, :hashMap, JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, []))
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    ResourceUtil.jstatic_instance()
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


  def jm_setLoadingPaths(this, p_path, p_ext) when (is_binary(p_path) or is_nil(p_path)) and (is_binary(p_ext) or is_nil(p_ext)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(CommonStrings.jm_getInstance(), :NOT_IMPLEMENTED), this, "setLoadingPaths"])
    end)
  end


  def jm_getContext(this) do
    _ = this
    JR.get(this, :context)
  end


  def jm_setContextFromActivity(this, p_activity) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :context, p_activity)
    end)
  end


  def jm_setContext(this, p_aContext) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :context, p_aContext)
    end)
  end


  def jm_getResourceId(this, p_resource) when (is_binary(p_resource) or is_nil(p_resource)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_value = JR.call(JR.get(this, :hashMap), :jm_get, [p_resource])
        if (DebugFactory.jm_getInstance() != NoDebug.jm_getInstance()) do
            PreLogUtil.jm_put(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [p_resource]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :COLON)]), :jm_append, [JR.call(l_value, :jm_toString, [])]), :jm_toString, []), this, "getResourceId")
        end
        throw({:jreturn, l_value})
    end)
  end


  def jm_addResource(this, p_resource, p_value) when (is_binary(p_resource) or is_nil(p_resource)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (DebugFactory.jm_getInstance() != NoDebug.jm_getInstance()) do
            PreLogUtil.jm_put(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [p_resource]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :COLON)]), :jm_append, [JR.call(p_value, :jm_toString, [])]), :jm_toString, []), this, "addResource")
            if __MODULE__.jm_containsDuplicate(this, p_resource, p_value) do
                ForcedLogUtil.jm_log(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Found Duplicate Resource: "]), :jm_append, [p_resource]), :jm_toString, []), this)
            end
        end
        JR.call(JR.get(this, :hashMap), :jm_put, [p_resource, p_value])
    end)
  end


  def jm_containsDuplicate(this, p_resource, p_value) when (is_binary(p_resource) or is_nil(p_resource)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_objectArray = JR.call(HashtableUtil.jm_getInstance(), :jm_getKeysAsArray, [JR.get(this, :hashMap)])
        JR.lset(f, :index, JR.alength(l_objectArray))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            l_integer = JR.call(JR.get(this, :hashMap), :jm_get, [JR.aget(l_objectArray, JR.lget(f, :index))])
            if (p_resource != JR.aget(l_objectArray, JR.lget(f, :index))) do
                if (p_value != l_integer) do
                    if (JR.call(p_value, :jm_intValue, []) == JR.call(l_integer, :jm_intValue, [])) do
                        throw({:jreturn, true})
                    end
                end
            end
        end)
        throw({:jreturn, false})
    end)
  end


  def jm_setResources(this, p_resources) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Resource Loader: "]), :jm_append, [JR.class_name(p_resources)]), :jm_toString, []), this, "setResources"])
        JR.rput(this, :resources, p_resources)
    end)
  end


  def jm_getResourceAsStream(this, p_resource) when (is_binary(p_resource) or is_nil(p_resource)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_integer = JR.call(JR.get(this, :hashMap), :jm_get, [p_resource])
        l_id = JR.call(l_integer, :jm_intValue, [])
        l_resources = (JR.get(this, :resources))
        l_inputStream = JR.call(l_resources, :jm_openRawResource, [l_id])
        if (l_inputStream != nil) do
            throw({:jreturn, l_inputStream})
        end
        throw({:jreturn, l_inputStream})
    end)
  end
end


