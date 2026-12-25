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
# package org.allbinary.business.category.properties.root.store.theme

defmodule RootStoreThemeCategoryPropertiesFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [CategoryPropertiesFactoryInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :categoryPropertiesInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
    nil
  end


  def jnew(p_transformInfoInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_transformInfoInterface)
    this
  end

  def jinit(this, p_transformInfoInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :categoryPropertiesInterface, RootStoreThemeCategoryProperties.jnew(p_transformInfoInterface))
    end)
  end


  def jnew(p_transformInfoInterface, p_abPath) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_transformInfoInterface, p_abPath)
    this
  end

  def jinit(this, p_transformInfoInterface, p_abPath) do
    cond do
      JR.instance_of(p_abPath, AbPath) -> jctor_N71302(this, p_transformInfoInterface, p_abPath)
      JR.instance_of(p_abPath, Node) -> jctor_N71435(this, p_transformInfoInterface, p_abPath)
      true -> jctor_N71568(this, p_transformInfoInterface, p_abPath)
    end
  end
  def jctors_2(), do: [{:jctor_N71302, [TransformInfoInterface, AbPath]}, {:jctor_N71435, [TransformInfoInterface, Node]}, {:jctor_N71568, [TransformInfoInterface, J.HashMap]}]


  def jctor_N71302(this, p_transformInfoInterface, p_abPath) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :categoryPropertiesInterface, RootStoreThemeCategoryProperties.jnew(p_transformInfoInterface, p_abPath))
    end)
  end

  def jctor_N71435(this, p_transformInfoInterface, p_node) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :categoryPropertiesInterface, RootStoreThemeCategoryProperties.jnew(p_transformInfoInterface, p_node))
    end)
  end

  def jctor_N71568(this, p_transformInfoInterface, p_categoryPropertiesHashMap) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :categoryPropertiesInterface, RootStoreThemeCategoryProperties.jnew(p_transformInfoInterface, p_categoryPropertiesHashMap))
    end)
  end




  def jm_getInstance(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            throw({:jreturn, JR.get(this, :categoryPropertiesInterface)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :ENTITYFACTORYERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :GET_INSTANCE), JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


