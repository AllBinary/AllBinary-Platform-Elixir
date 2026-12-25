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

defmodule CategoryLoader do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CategoryModifierTree
  def jinterfaces(), do: [CategoryLoaderInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getDoc), do: CategoryInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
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
        CategoryModifierTree.jinit(this, p_categoryFactoryInterface)
        CategoryLoader.jinitfields(this)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :CATEGORY)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "CategoryLoader(CategoryFactoryInterface categoryFactoryInterface)"])
        end
    end)
  end


  def jm_getDoc(this, p_categoryInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if (JR.call(JR.call(p_categoryInterface, :jm_getProperties, []), :jm_getPath, [JR.call(p_categoryInterface, :jm_getHierarchy, [])]) != nil) do
                if (JR.call(JR.call(p_categoryInterface, :jm_getHierarchy, []), :jm_getLevel, []) == 1) do
                    l_rootAbFile = AbFile.jm_createAbFileFromAbPath(JR.call(p_categoryInterface, :jm_getRootFilePath, []))
                    if !JR.call(l_rootAbFile, :jm_isDirectory, []) do
                        JR.call(l_rootAbFile, :jm_mkdirs, [])
                        if !JR.call(l_rootAbFile, :jm_isDirectory, []) do
                            throw({:jexception, JR.exception("Exception", "Could Not Create Directory")})
                        end
                        JR.call(this, :jm_save, [p_categoryInterface])
                    end
                end
                l_fileAbPath = JR.call(p_categoryInterface, :jm_getFilePath, [])
                l_cryptFileReader = CryptFileReader.jnew(JR.get(CategoryData.jm_getInstance(), :UNCRYPTED_EXTENSION), JR.get(CategoryData.jm_getInstance(), :ENCRYPTED_EXTENSION))
                l_document = DomDocumentHelper.jm_create(JR.call(l_cryptFileReader, :jm_get, [l_fileAbPath]))
                throw({:jreturn, l_document})
            else
                throw({:jexception, JR.exception("Exception", "Null Category")})
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                try do
                    JR.call(p_categoryInterface, :jm_log, [])
                catch
                    jkind, jreason ->
                        jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                        cond do
                            JR.exception_is(jexception, "Exception", J.Exception) ->
                                JR.lset(f, :e2, jexception)
                    JR.call(JR.get(this, :logUtil), :jm_put, ["Could Not Log Category", this, "getDoc", JR.lget(f, :e)])
                            true -> throw({:jexception, jexception})
                        end
                end
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, "getDoc", JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_get(this, p_categoryInterface) do
    cond do
      JR.instance_of(p_categoryInterface, CategoryInterface) -> jm_get__LCategoryInterface_2(this, p_categoryInterface)
      true -> jm_get__LDocument_2(this, p_categoryInterface)
    end
  end

  # Java overload get(Document document) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_get__LCategoryInterface_2(this, p_categoryInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_document = JR.call(this, :jm_getDoc, [p_categoryInterface])
            l_categoryNode = DomSearchHelper.jm_getNode(JR.get(CategoryData.jm_getInstance(), :NAME), JR.call(l_document, :jm_getChildNodes, []))
            throw({:jreturn, __MODULE__.jm_addProperties(this, p_categoryInterface, JR.call(l_categoryNode, :jm_getChildNodes, []))})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, JR.get(JR.get(this, :commonStrings), :GET), JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_get__LDocument_2(this, p_document) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_categoryNode = DomSearchHelper.jm_getNode(JR.get(CategoryData.jm_getInstance(), :NAME), JR.call(p_document, :jm_getChildNodes, []))
            l_loadedCategoryInterface = JR.call(JR.get(this, :categoryFactoryInterface), :jm_getRootInstanceFromNode, [l_categoryNode])
            throw({:jreturn, __MODULE__.jm_addProperties(this, l_loadedCategoryInterface, JR.call(l_categoryNode, :jm_getChildNodes, []))})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, JR.get(JR.get(this, :commonStrings), :GET), JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end



  def jm_getAll(this, p_categoryInterface) do
    cond do
      JR.instance_of(p_categoryInterface, CategoryInterface) -> jm_getAll__LCategoryInterface_2(this, p_categoryInterface)
      true -> jm_getAll__LDocument_2(this, p_categoryInterface)
    end
  end

  # Java overload getAll(Document document) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_getAll__LCategoryInterface_2(this, p_categoryInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_document = JR.call(this, :jm_getDoc, [p_categoryInterface])
            throw({:jreturn, __MODULE__.jm_getAll(this, l_document)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, JR.get(JR.get(this, :commonStrings), :GET), JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_getAll__LDocument_2(this, p_document) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_categoryNode = DomSearchHelper.jm_getNode(JR.get(CategoryData.jm_getInstance(), :NAME), JR.call(p_document, :jm_getChildNodes, []))
            l_loadedCategoryInterface = JR.call(JR.get(this, :categoryFactoryInterface), :jm_getRootInstanceFromNode, [l_categoryNode])
            throw({:jreturn, __MODULE__.jm_addProperties(this, l_loadedCategoryInterface, JR.call(l_categoryNode, :jm_getChildNodes, []))})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, JR.get(JR.get(this, :commonStrings), :GET), JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end



  def jm_getAll(this, p_parentCategoryInterface, p_categoryNodeList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if (p_categoryNodeList != nil) do
                (jloop_n75752 = fn jloop_n75752, l_index ->
                  if (l_index < JR.call(p_categoryNodeList, :jm_getLength, [])) do
                    l_categoryNode = JR.call(p_categoryNodeList, :jm_item, [l_index])
                    if ((l_categoryNode != nil) && (JR.call(JR.call(l_categoryNode, :jm_getNodeName, []), :jm_compareTo, [JR.get(CategoryData.jm_getInstance(), :NAME)]) == 0)) do
                        l_categoryInterface = JR.call(JR.get(this, :categoryFactoryInterface), :jm_getInstance, [JR.call(JR.call(p_parentCategoryInterface, :jm_getHierarchy, []), :jm_getRoot, []), p_parentCategoryInterface, l_categoryNode])
                        JR.call(p_parentCategoryInterface, :jm_addChild, [l_categoryInterface])
                    end
                    jloop_n75752.(jloop_n75752, JR.int32(l_index + 1))
                  end
                end
                jloop_n75752.(jloop_n75752, 0))
            end
            throw({:jreturn, p_parentCategoryInterface})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, JR.get(JR.get(this, :commonStrings), :GET), JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_addProperties(this, p_loadedCategoryInterface, p_categoryNodeList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if (p_categoryNodeList != nil) do
                (jloop_n76408 = fn jloop_n76408, l_index ->
                  if (l_index < JR.call(p_categoryNodeList, :jm_getLength, [])) do
                    l_categoryNode = JR.call(p_categoryNodeList, :jm_item, [l_index])
                    if ((l_categoryNode != nil) && (JR.call(JR.call(l_categoryNode, :jm_getNodeName, []), :jm_compareTo, [JR.get(CategoryData.jm_getInstance(), :NAME)]) == 0)) do
                        l_categoryPropertiesInterface = CategoryProperties.jnew(l_categoryNode)
                        JR.call(p_loadedCategoryInterface, :jm_addChildProperty, [l_categoryPropertiesInterface])
                    end
                    jloop_n76408.(jloop_n76408, JR.int32(l_index + 1))
                  end
                end
                jloop_n76408.(jloop_n76408, 0))
            end
            throw({:jreturn, p_loadedCategoryInterface})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, JR.get(JR.get(this, :commonStrings), :GET), JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


