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
# package admin.taghelpers

defmodule CategoryRequestHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ModifyTable
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setCategoryLoader), do: Node
  def jparam_type(_), do: nil

def jstatic_categoryRequest(), do: JR.static_get(__MODULE__, :categoryRequest, fn -> nil end)
  def jstatic_set_categoryRequest(value), do: JR.static_put(__MODULE__, :categoryRequest, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :categoryRequest, fn -> jstatic_set_categoryRequest(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["<"]), :jm_append, [JR.get(CategoryData.jm_getInstance(), :REQUEST)]), :jm_append, [">"]), :jm_toString, [])) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :pageContext, nil)
    JR.put(this, :hashMap, nil)
    JR.put(this, :request, nil)
    JR.put(this, :categoryLoaderInterface, nil)
    JR.put(this, :categoryInterface, nil)
    JR.put(this, :childCategoryInterface, nil)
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


  def jnew(p_hashMap, p_pageContext) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_hashMap, p_pageContext)
    this
  end

  def jinit(this, p_hashMap, p_pageContext) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      ModifyTable.jinit(this)
      jinitfields(this)
        try do
            JR.rput(this, :request, JR.call(p_pageContext, :jm_getRequest, []))
            JR.rput(this, :pageContext, p_pageContext)
            JR.rput(this, :hashMap, p_hashMap)
            JR.call(this, :jm_getXmlData, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "CategoryRequestHelper()", JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getXmlData(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_map = JR.call(JR.get(this, :request), :jm_getParameterMap, [])
            l_categoryData = CategoryData.jm_getInstance()
            l_keys = JR.call(l_map, :jm_keySet, [])
            l_keyArray = JR.call(l_keys, :jm_toArray, [])
            l_size = JR.alength(l_keyArray)
            if (l_size > 0) do
                JR.lset(f, :xmlRequest, JR.aget(l_keyArray, 0))
                l_index = 1
                JR.jwhile(fn -> ((l_index < l_size) && !String.starts_with?(JR.lget(f, :xmlRequest), CategoryRequestHelper.jstatic_categoryRequest())) end, fn ->
                    JR.lset(f, :xmlRequest, JR.aget(l_keyArray, l_index))
                    if String.starts_with?(JR.lget(f, :xmlRequest), CategoryRequestHelper.jstatic_categoryRequest()) do
                        throw(:jbreak)
                    end
                end)
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPER)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.lget(f, :xmlRequest), this, "getXmlData()"])
                end
                l_document = DomDocumentHelper.jm_create(JR.lget(f, :xmlRequest))
                l_requestNode = DomSearchHelper.jm_getNode(JR.get(l_categoryData, :REQUEST), JR.call(l_document, :jm_getChildNodes, []))
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPER)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, [XmlDocumentHelper.jm_toString(l_document), this, "getXmlData()"])
                end
                __MODULE__.jm_setCategoryLoader(this, l_requestNode)
                l_parentCategoryNode = DomSearchHelper.jm_getNode(JR.get(l_categoryData, :PARENT), JR.call(l_requestNode, :jm_getChildNodes, []))
                l_categoryNode = DomSearchHelper.jm_getNode(JR.get(l_categoryData, :NAME), JR.call(l_parentCategoryNode, :jm_getChildNodes, []))
                JR.rput(this, :categoryInterface, JR.call(StoreCategoryFactory.jnew(JR.get(this, :transformInfoInterface)), :jm_getRootInstanceFromNode, [l_categoryNode]))
                JR.rput(this, :categoryInterface, JR.call(JR.get(this, :categoryLoaderInterface), :jm_get, [JR.get(this, :categoryInterface)]))
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPER)]) do
                    JR.call(JR.get(this, :categoryInterface), :jm_log, [])
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Loaded Parent Category", this, "getXmlData()"])
                end
                l_childCategoryNode = DomSearchHelper.jm_getNodeNoThrow(JR.get(l_categoryData, :NAME), JR.call(l_requestNode, :jm_getChildNodes, []))
                if (l_childCategoryNode != nil) do
                    if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPER)]) do
                        JR.call(JR.get(this, :logUtil), :jm_putF, ["Loading Child Category", this, "getXmlData()"])
                    end
                    JR.rput(this, :childCategoryInterface, JR.call(StoreCategoryFactory.jnew(JR.get(this, :transformInfoInterface)), :jm_getInstance, [l_childCategoryNode]))
                    if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPER)]) do
                        JR.call(JR.get(this, :childCategoryInterface), :jm_log, [])
                        JR.call(JR.get(this, :logUtil), :jm_putF, ["Loaded Child Category", this, "getXmlData()"])
                    end
                else
                    JR.rput(this, :childCategoryInterface, JR.get(this, :categoryInterface))
                end
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "getXmlData()", JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_setCategoryLoader(this, p_requestNode) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_storeNameNode = DomSearchHelper.jm_getNode(JR.get(StoreFrontData.jm_getInstance(), :NAME), JR.call(p_requestNode, :jm_getChildNodes, []))
        if (l_storeNameNode != nil) do
            l_storeName = DomNodeHelper.jm_getTextNodeValue(l_storeNameNode)
            if (l_storeName != nil) do
                l_storeFrontInterface = StoreFrontFactory.jm_getInstance(l_storeName)
                JR.rput(this, :transformInfoInterface, TransformInfoBasic.jnew(l_storeFrontInterface, JR.get(this, :hashMap), JR.get(this, :pageContext)))
                if (JR.get(this, :transformInfoInterface) == nil) do
                    throw({:jexception, JR.exception("Exception", "TransformInfo null")})
                end
                l_storeCategoryFactory = StoreCategoryFactory.jnew(JR.get(this, :transformInfoInterface))
                JR.rput(this, :categoryLoaderInterface, CategoryLoaderFactory.jm_getInstance(l_storeCategoryFactory))
            else
                throw({:jexception, JR.exception("Exception", "Store Name Error: " <> JR.str(l_storeName))})
            end
        end
    end)
  end


  def jm_insert(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_success = "Successfully Added the following to the Category table"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["inserting", this, "insert()"])
            end
            JR.call(JR.get(this, :categoryLoaderInterface), :jm_insert, [JR.get(this, :categoryInterface), JR.get(this, :childCategoryInterface)])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [l_success, this, "insert()"])
            end
            throw({:jreturn, l_success})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to add item to Category"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "insert()", JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_delete(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_success = "Successfully Removed " <> JR.str(JR.get(CategoryData.jm_getInstance(), :NAME)) <> "=" <> JR.str(JR.call(JR.get(this, :childCategoryInterface), :jm_getPath, []))
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Deleting", this, "delete()"])
            end
            JR.call(JR.get(this, :categoryLoaderInterface), :jm_delete, [JR.get(this, :categoryInterface), JR.get(this, :childCategoryInterface)])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [l_success, this, "delete()"])
            end
            throw({:jreturn, l_success})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            try do
                JR.lset(f, :error, "Failed to remove category: " <> JR.str(JR.call(JR.get(this, :childCategoryInterface), :jm_getPath, [])))
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                    JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "delete()", JR.lget(f, :e)])
                end
                throw({:jreturn, JR.lget(f, :error)})
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "Exception", J.Exception) ->
                            JR.lset(f, :e2, jexception)
                JR.lset(f, :error, "Failed to remove category and show the path of the failed category")
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                    JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "delete()", JR.lget(f, :e2)])
                end
                throw({:jreturn, JR.lget(f, :error)})
                        true -> throw({:jexception, jexception})
                    end
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_viewCategory(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_document = JR.call(CategoryComponent.jnew(JR.get(this, :childCategoryInterface)), :jm_toXmlDoc, [])
            l_xmlString = XmlDocumentHelper.jm_toString(l_document)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [l_xmlString, this, "viewCategory()"])
            end
            throw({:jreturn, l_xmlString})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to get Category"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "viewCategory()", JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_viewCategories(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_success = JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [l_success, this, "viewCategories()"])
            end
            throw({:jreturn, l_success})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to view Categories table"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "viewCategories()", JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_success = "New Item Successfully added"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [l_success, this, "update()"])
            end
            throw({:jreturn, l_success})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to add Item"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "update()", JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


