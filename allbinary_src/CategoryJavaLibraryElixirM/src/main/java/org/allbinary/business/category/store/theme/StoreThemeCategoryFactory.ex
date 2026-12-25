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
# package org.allbinary.business.category.store.theme

defmodule StoreThemeCategoryFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [CategoryFactoryInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getRootInstance), do: AbPath
  def jparam_type(:jm_getRootInstanceFromNode), do: Node
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :transformInfoInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        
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
            l_categoryPropertiesFactoryInterface = RootStoreThemeCategoryPropertiesFactory.jnew(JR.get(this, :transformInfoInterface))
            throw({:jreturn, StoreThemeCategory.jnew(JR.get(this, :transformInfoInterface), l_categoryPropertiesFactoryInterface, 0)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :ENTITYFACTORYERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "getRootInstance()", JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getRootInstance(this, p_categoryAbPath) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_level = CategoryUtil.jm_getPathLevel(p_categoryAbPath)
            l_categoryPropertiesFactoryInterface = RootStoreThemeCategoryPropertiesFactory.jnew(JR.get(this, :transformInfoInterface), p_categoryAbPath)
            throw({:jreturn, StoreThemeCategory.jnew(JR.get(this, :transformInfoInterface), l_categoryPropertiesFactoryInterface, l_level)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :ENTITYFACTORYERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "getRootInstance(String)", JR.lget(f, :e)])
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
            l_categoryPropertiesFactoryInterface = RootStoreThemeCategoryPropertiesFactory.jnew(JR.get(this, :transformInfoInterface), p_node)
            l_categoryPath = AbPath.jnew(CategoryUtil.jm_getNameFromNode(p_node), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
            l_level = CategoryUtil.jm_getPathLevel(l_categoryPath)
            throw({:jreturn, StoreThemeCategory.jnew(JR.get(this, :transformInfoInterface), p_node, l_categoryPropertiesFactoryInterface, l_level)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :ENTITYFACTORYERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "getRootInstance(node)", JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getInstance(this, p_categoryPath, p_level) when (is_binary(p_categoryPath) or is_nil(p_categoryPath)) and is_integer(p_level) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_categoryPropertiesFactoryInterface = CategoryPropertiesFactory.jnew(p_categoryPath)
            throw({:jreturn, StoreThemeCategory.jnew(JR.get(this, :transformInfoInterface), l_categoryPropertiesFactoryInterface, p_level)})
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

  def jm_getInstance(this, p_node, p_level) when is_integer(p_level) do
    cond do
      JR.instance_of(p_node, Node) -> jm_getInstance__LNode_2I(this, p_node, p_level)
      true -> jm_getInstance__LHashMap_2I(this, p_node, p_level)
    end
  end

  # Java overload getInstance(HashMap categoryPropertiesHashMap, INT level) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_getInstance__LString_2I(this, p_categoryPath, p_level) when (is_binary(p_categoryPath) or is_nil(p_categoryPath)) and is_integer(p_level) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_categoryPropertiesFactoryInterface = CategoryPropertiesFactory.jnew(p_categoryPath)
            throw({:jreturn, StoreThemeCategory.jnew(JR.get(this, :transformInfoInterface), l_categoryPropertiesFactoryInterface, p_level)})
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

  def jm_getInstance__LNode_2I(this, p_node, p_level) when is_integer(p_level) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_categoryPropertiesFactoryInterface = CategoryPropertiesFactory.jnew(p_node)
            throw({:jreturn, StoreThemeCategory.jnew(JR.get(this, :transformInfoInterface), l_categoryPropertiesFactoryInterface, p_level)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :ENTITYFACTORYERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "getInstance(Node, int)", JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_getInstance__LHashMap_2I(this, p_categoryPropertiesHashMap, p_level) when is_integer(p_level) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_categoryPropertiesFactoryInterface = CategoryPropertiesFactory.jnew(p_categoryPropertiesHashMap)
            throw({:jreturn, StoreThemeCategory.jnew(JR.get(this, :transformInfoInterface), l_categoryPropertiesFactoryInterface, p_level)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :ENTITYFACTORYERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "getInstance(HashMap)", JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getInstance(this, p_rootCategoryInterface, p_parentCategoryInterface, p_categoryPath) when (is_binary(p_categoryPath) or is_nil(p_categoryPath)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_categoryPropertiesFactoryInterface = CategoryPropertiesFactory.jnew(p_categoryPath)
            throw({:jreturn, StoreThemeCategory.jnew(JR.get(this, :transformInfoInterface), p_rootCategoryInterface, p_parentCategoryInterface, l_categoryPropertiesFactoryInterface)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :ENTITYFACTORYERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "getInstance(CategoryInterface, CategoryInterface , String, int)", JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_getInstance(this, p_rootCategoryInterface, p_parentCategoryInterface, p_node) do
    cond do
      JR.instance_of(p_node, Node) -> jm_getInstance__LCategoryInterface_2LCategoryInterface_2LNode_2(this, p_rootCategoryInterface, p_parentCategoryInterface, p_node)
      true -> jm_getInstance__LCategoryInterface_2LCategoryInterface_2LHashMap_2(this, p_rootCategoryInterface, p_parentCategoryInterface, p_node)
    end
  end

  # Java overload getInstance(CategoryInterface rootCategoryInterface, CategoryInterface parentCategoryInterface, HashMap categoryPropertiesHashMap) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_getInstance__LCategoryInterface_2LCategoryInterface_2LString_2(this, p_rootCategoryInterface, p_parentCategoryInterface, p_categoryPath) when (is_binary(p_categoryPath) or is_nil(p_categoryPath)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_categoryPropertiesFactoryInterface = CategoryPropertiesFactory.jnew(p_categoryPath)
            throw({:jreturn, StoreThemeCategory.jnew(JR.get(this, :transformInfoInterface), p_rootCategoryInterface, p_parentCategoryInterface, l_categoryPropertiesFactoryInterface)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :ENTITYFACTORYERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "getInstance(CategoryInterface, CategoryInterface , String, int)", JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_getInstance__LCategoryInterface_2LCategoryInterface_2LNode_2(this, p_rootCategoryInterface, p_parentCategoryInterface, p_node) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_categoryPropertiesFactoryInterface = CategoryPropertiesFactory.jnew(p_node)
            throw({:jreturn, StoreThemeCategory.jnew(JR.get(this, :transformInfoInterface), p_rootCategoryInterface, p_parentCategoryInterface, l_categoryPropertiesFactoryInterface)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :ENTITYFACTORYERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "getInstance(CategoryInterface, CategoryInterface, Node, int)", JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_getInstance__LCategoryInterface_2LCategoryInterface_2LHashMap_2(this, p_rootCategoryInterface, p_parentCategoryInterface, p_categoryPropertiesHashMap) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_categoryPropertiesFactoryInterface = CategoryPropertiesFactory.jnew(p_categoryPropertiesHashMap)
            throw({:jreturn, StoreThemeCategory.jnew(JR.get(this, :transformInfoInterface), p_rootCategoryInterface, p_parentCategoryInterface, l_categoryPropertiesFactoryInterface)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :ENTITYFACTORYERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "getInstance(CategoryInterface, CategoryInterface, HashMap)", JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end




end


