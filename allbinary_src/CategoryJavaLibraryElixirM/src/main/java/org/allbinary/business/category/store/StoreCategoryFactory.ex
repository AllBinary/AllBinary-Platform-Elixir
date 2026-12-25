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
# package org.allbinary.business.category.store

defmodule StoreCategoryFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CategoryAbstractFactory
  def jinterfaces(), do: [CategoryFactoryInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getRootInstance), do: AbPath
  def jparam_type(:jm_getRootInstanceFromNode), do: Node
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :transformInfoInterface, nil)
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
      CategoryAbstractFactory.jinit(this)
      jinitfields(this)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :CATEGORY)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "StoreCategoryFactory(TransformInfoInterface transformInfoInterface)"])
        end
        JR.rput(this, :transformInfoInterface, p_transformInfoInterface)
    end)
  end


  def jm_getRootInstance(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_categoryPropertiesFactoryInterface = RootStoreCategoryPropertiesFactory.jnew(JR.get(this, :transformInfoInterface))
            throw({:jreturn, Category.jnew(l_categoryPropertiesFactoryInterface)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :ENTITYFACTORYERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "getInstance(String, int)", JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getRootInstance(this, p_categoryPath) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_level = CategoryUtil.jm_getPathLevel(p_categoryPath)
            l_categoryPropertiesFactoryInterface = RootStoreCategoryPropertiesFactory.jnew(JR.get(this, :transformInfoInterface), p_categoryPath)
            throw({:jreturn, Category.jnew(l_categoryPropertiesFactoryInterface, l_level)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :ENTITYFACTORYERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "getInstance(String, int)", JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getRootInstanceFromNode(this, p_node) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_categoryPropertiesFactoryInterface = RootStoreCategoryPropertiesFactory.jnew(JR.get(this, :transformInfoInterface), p_node)
            l_categoryPath = AbPath.jnew(CategoryUtil.jm_getNameFromNode(p_node), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
            l_level = CategoryUtil.jm_getPathLevel(l_categoryPath)
            throw({:jreturn, Category.jnew(l_categoryPropertiesFactoryInterface, l_level)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :ENTITYFACTORYERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "getInstance(String, int)", JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


