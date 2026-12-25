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
# package org.allbinary.data.tree.category

defmodule CategoryModifierTree do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CategoryPrivateTree
  def jinterfaces(), do: [CategoryModifierTreeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :directory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :directory, Directory.jm_getInstance())
    nil
  end


  def jnew(p_categoryFactoryInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_categoryFactoryInterface)
    this
  end

  def jinit(this, p_categoryFactoryInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        CategoryPrivateTree.jinit(this, p_categoryFactoryInterface)
        CategoryModifierTree.jinitfields(this)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :CATEGORY)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "CategoryModifierTree(CategoryFactoryInterface categoryFactoryInterface)"])
        end
    end)
  end


  def jm_insert(this, p_parentCategoryInterface, p_newChildCategoryInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :CATEGORY)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Inserting", this, "insert()"])
            end
            if JR.call(JR.call(p_parentCategoryInterface, :jm_isValid, []), :jm_booleanValue, []) do
                JR.call(p_parentCategoryInterface, :jm_addChild, [p_newChildCategoryInterface])
                l_directoryToBeCreatedAbPath = AbPath.jnew(JR.str(JR.call(JR.call(p_newChildCategoryInterface, :jm_getRootFilePath, []), :jm_toString, [])) <> JR.str(JR.call(JR.call(p_newChildCategoryInterface, :jm_getPath, []), :jm_toString, [])), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
                JR.call(JR.get(this, :directory), :jm_create, [l_directoryToBeCreatedAbPath])
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :CATEGORY)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Saving", this, "insert()"])
                end
                JR.call(this, :jm_save, [p_parentCategoryInterface])
                JR.call(this, :jm_save, [p_newChildCategoryInterface])
            else
                throw({:jexception, JR.exception("Exception", "Will Not Add Null Category")})
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, "insert", JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_delete(this, p_parentCategoryInterface, p_existingChildCategoryInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if JR.call(JR.call(p_parentCategoryInterface, :jm_isValid, []), :jm_booleanValue, []) do
                JR.call(p_parentCategoryInterface, :jm_addChild, [p_existingChildCategoryInterface])
                l_directoryToBeDeletedAbPath = AbPath.jnew(JR.str(JR.call(JR.call(p_existingChildCategoryInterface, :jm_getRootFilePath, []), :jm_toString, [])) <> JR.str(JR.call(JR.call(p_existingChildCategoryInterface, :jm_getPath, []), :jm_toString, [])), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
                JR.call(this, :jm_delete, [p_existingChildCategoryInterface])
                JR.call(p_parentCategoryInterface, :jm_removeChild, [p_existingChildCategoryInterface])
                JR.call(this, :jm_save, [p_parentCategoryInterface])
                JR.call(JR.get(this, :directory), :jm_remove, [l_directoryToBeDeletedAbPath])
            else
                throw({:jexception, JR.exception("Exception", "Will Not Add Null Category")})
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, JR.get(JR.get(this, :commonStrings), :delete), JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


