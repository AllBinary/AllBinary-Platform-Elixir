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
# package views.admin.inventory.listings

defmodule ProductListing do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [ProductListingInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getHashSet), do: StoreFrontInterface
  def jparam_type(:jm_generateAll), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :directory, nil)
    JR.put(this, :basicItemData, nil)
    JR.put(this, :storeFronts, nil)
    JR.put(this, :staticPages, nil)
    JR.put(this, :inventory, nil)
    JR.put(this, :searchRequest, nil)
    JR.put(this, :INVENTORY, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :directory, Directory.jm_getInstance())
        JR.rput(this, :basicItemData, BasicItemData.jm_getInstance())
        
        
        
        
        JR.rput(this, :INVENTORY, ".InventoryView")
    nil
  end


  def jnew(p_searchRequest) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_searchRequest)
    this
  end

  def jinit(this, p_searchRequest) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :searchRequest, p_searchRequest)
        JR.rput(this, :storeFronts, StoreFrontsEntity.jnew())
        JR.rput(this, :staticPages, StaticPagesEntity.jnew())
        JR.rput(this, :inventory, InventoryEntity.jnew())
    end)
  end


  def jm_getHashSet(this, p_storeFront) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_inventoryColumnUtil = InventoryColumnUtil.jm_getInstance()
        l_keywords = JR.call(l_inventoryColumnUtil, :jm_getColumnWhereLike, [JR.get(this, :inventory), JR.call(p_storeFront, :jm_getCategoryPath, []), JR.get(JR.get(this, :basicItemData), :KEYWORDS)])
        l_subStoreVector = JR.call(p_storeFront, :jm_getSubStores, [])
        l_size = JR.call(l_subStoreVector, :jm_size, [])
        (jloop_n79654 = fn jloop_n79654, l_index ->
          if (l_index < l_size) do
            l_subStore = JR.call(l_subStoreVector, :jm_get, [l_index])
            l_substoreKeywords = JR.call(l_inventoryColumnUtil, :jm_getColumnWhereLike, [JR.get(this, :inventory), JR.str(JR.get(AbPathData.jm_getInstance(), :SEPARATOR)) <> JR.str(l_subStore), JR.get(JR.get(this, :basicItemData), :CATEGORY)])
            JR.call(l_keywords, :jm_addAllList, [l_substoreKeywords])
            jloop_n79654.(jloop_n79654, JR.int32(l_index + 1))
          end
        end
        jloop_n79654.(jloop_n79654, 0))
        l_uniqueTokens = UniqueTokens.jnew()
        l_keywordHashSet = JR.call(l_uniqueTokens, :jm_getWhithoutDashesAndSkipNumberOnlyTokens, [l_keywords])
        throw({:jreturn, l_keywordHashSet})
    end)
  end


  def jm_savePage(this, p_file, p_data) when (is_binary(p_file) or is_nil(p_file)) and (is_binary(p_data) or is_nil(p_data)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :STATICPAGEGENERATIONLOGGING)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Creating File: " <> JR.str(p_file), this, "generateAll()"])
        end
        l_newFile = AbFile.jm_createAbFile(p_file)
        if JR.call(l_newFile, :jm_exists, []) do
            JR.call(l_newFile, :jm_delete, [])
        end
        JR.call(l_newFile, :jm_createNewFile, [])
        if JR.call(l_newFile, :jm_exists, []) do
            l_idOutData = JR.call(DataOutputStreamFactory.jm_getInstance(), :jm_getInstanceForAbFile, [l_newFile])
            JR.call(l_idOutData, :jm_writeBytes, [p_data])
            JR.call(l_idOutData, :jm_flush, [])
            JR.call(StreamUtil.jm_getInstance(), :jm_close, [l_idOutData])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :STATICPAGEGENERATIONLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Wrote Total Bytes: " <> JR.str(JR.call(l_newFile, :jm_length, [])), this, "generateAll()"])
            end
        else
            throw({:jexception, JR.exception("Exception", "Could Not Create: " <> JR.str(p_file))})
        end
    end)
  end


  def jm_create(this, p_keywordData, p_keywordFilenameHashMap, p_vector, p_staticPath) when (is_binary(p_keywordData) or is_nil(p_keywordData)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_stringBuffer = StringMaker.jnew()
        l_hashMap = SpecialCharacterUtil.jm_getHashMap()
        JR.call(l_hashMap, :jm_put, [JR.get(CommonSeps.jm_getInstance(), :SPACE), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)])
        l_pageName = JR.call(Replace.jnew(l_hashMap), :jm_all, [p_keywordData])
        l_searchParams = JR.call(JR.get(this, :searchRequest), :jm_getParams, [])
        JR.call(l_searchParams, :jm_add, [JR.get(JR.get(this, :basicItemData), :KEYWORDS), p_keywordData])
        JR.call(l_searchParams, :jm_setStartPage, [JR.get(CommonPhoneStrings.jm_getInstance(), :ZERO)])
        JR.call(JR.get(this, :searchRequest), :jm_setParams, [l_searchParams])
        JR.call(JR.get(this, :searchRequest), :jm_setFileBaseName, [l_pageName])
        l_abeClientInformation = ServiceClientInformationInterfaceFactory.jm_getInstance()
        l_inventorySearchUtil = InventorySearchUtil.jm_getInstance()
        l_productListingPages = JR.call(l_inventorySearchUtil, :jm_search, [l_abeClientInformation, JR.get(this, :searchRequest), p_vector])
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.alength(l_productListingPages)) end, fn -> JR.lpostinc(f, :index, 1, :int32) end, fn ->
            if (JR.aget(l_productListingPages, JR.lget(f, :index)) == nil) do
                throw(:jbreak)
            end
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :STATICPAGEGENERATIONLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Saving Listing: " <> JR.str(JR.lget(f, :index)), this, "generateAll()"])
            end
            JR.lset(f, :indexStr, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
            if (JR.lget(f, :index) > 0) do
                JR.lset(f, :indexStr, JR.call(JR.lget(f, :index), :jm_toString, []))
            end
            JR.call(p_keywordFilenameHashMap, :jm_put, [p_keywordData, JR.str(l_pageName) <> JR.str(JR.lget(f, :indexStr))])
            JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
            JR.call(l_stringBuffer, :jm_append, [JR.call(p_staticPath, :jm_toString, [])])
            JR.call(l_stringBuffer, :jm_append, [l_pageName])
            JR.call(l_stringBuffer, :jm_append, [JR.lget(f, :indexStr)])
            JR.call(l_stringBuffer, :jm_append, [JR.get(AbPathData.jm_getInstance(), :EXTENSION_SEP)])
            JR.call(l_stringBuffer, :jm_append, [JR.get(InputOutputTypeData.jm_getInstance(), :DEFAULT)])
            l_file = JR.call(l_stringBuffer, :jm_toString, [])
            if !JR.call(JR.get(this, :directory), :jm_create, [p_staticPath]) do
                throw({:jexception, JR.exception("Exception", "Could Not Create Directory: " <> JR.str(p_staticPath))})
            end
            __MODULE__.jm_savePage(this, l_file, JR.aget(l_productListingPages, JR.lget(f, :index)))
        end)
    end)
  end


  def jm_addStaticPageInfoToDatabase(this, p_storeFront, p_keywordFilenameHashMap) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_keywordHashSet = JR.call(p_keywordFilenameHashMap, :jm_keySet, [])
        l_keywordArray = JR.call(l_keywordHashSet, :jm_toArray, [])
        l_size = JR.alength(l_keywordArray)
        (jloop_n82465 = fn jloop_n82465, l_index ->
          if (l_index < l_size) do
            l_insertVector = BasicArrayListD.jnew()
            l_keywordData = JR.aget(l_keywordArray, l_index)
            l_fileName = JR.call(p_keywordFilenameHashMap, :jm_get, [l_keywordData])
            JR.call(l_insertVector, :jm_add, [JR.call(p_storeFront, :jm_getName, [])])
            JR.call(l_insertVector, :jm_add, [l_keywordData])
            JR.call(l_insertVector, :jm_add, [l_fileName])
            JR.call(JR.get(this, :staticPages), :jm_insert, [l_insertVector])
            jloop_n82465.(jloop_n82465, JR.int32(l_index + 1))
          end
        end
        jloop_n82465.(jloop_n82465, 0))
    end)
  end


  def jm_generateAll(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_storeFront = JR.call(JR.get(this, :searchRequest), :jm_getStoreFront, [])
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, [URLGLOBALS.jm_getWebappPath()])
            JR.call(l_stringBuffer, :jm_append, [JR.call(l_storeFront, :jm_getName, [])])
            JR.call(l_stringBuffer, :jm_append, [JR.get(AbPathData.jm_getInstance(), :SEPARATOR)])
            JR.call(l_stringBuffer, :jm_append, [JR.call(l_storeFront, :jm_getStaticPath, [])])
            l_staticPath = AbPath.jnew(JR.call(l_stringBuffer, :jm_toString, []), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :STATICPAGEGENERATIONLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Store Static Pages Path: " <> JR.str(l_staticPath), this, "generateAll()"])
            end
            l_keywordHashSet = __MODULE__.jm_getHashSet(this, l_storeFront)
            l_keywordArray = JR.call(l_keywordHashSet, :jm_toArray, [])
            l_size = JR.alength(l_keywordArray)
            l_keywordFilenameHashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
            if (l_size == 0) do
                JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
                JR.call(l_stringBuffer, :jm_append, ["Products For "])
                JR.call(l_stringBuffer, :jm_append, [JR.call(l_storeFront, :jm_getName, [])])
                JR.call(l_stringBuffer, :jm_append, [" Store Not Found"])
                throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
            end
            l_inventorySearchUtil = InventorySearchUtil.jm_getInstance()
            l_vector = JR.call(l_inventorySearchUtil, :jm_getBasicItemIdColumn, [JR.get(this, :searchRequest)])
            (jloop_n83890 = fn jloop_n83890, l_index ->
              if (l_index < l_size) do
                l_keywordData = JR.aget(l_keywordArray, l_index)
                if (JR.string_length(l_keywordData) > 1) do
                    __MODULE__.jm_create(this, l_keywordData, l_keywordFilenameHashMap, l_vector, l_staticPath)
                end
                jloop_n83890.(jloop_n83890, JR.int32(l_index + 1))
              end
            end
            jloop_n83890.(jloop_n83890, 0))
            __MODULE__.jm_addStaticPageInfoToDatabase(this, l_storeFront, l_keywordFilenameHashMap)
            JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
            JR.call(l_stringBuffer, :jm_append, ["Static Files Generated Successfully For "])
            JR.call(l_stringBuffer, :jm_append, [JR.call(l_storeFront, :jm_getName, [])])
            JR.call(l_stringBuffer, :jm_append, [" it used packages "])
            JR.call(l_stringBuffer, :jm_append, [JR.call(l_storeFront, :jm_getPackageLocation, [])])
            JR.call(l_stringBuffer, :jm_append, [JR.get(this, :INVENTORY)])
            throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_generateAll(this, p_storeName) when (is_binary(p_storeName) or is_nil(p_storeName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :storeName, p_storeName)
        try do
            l_stringBuffer = StringMaker.jnew()
            if (JR.lget(f, :storeName) != nil) do
                if (JR.call(JR.lget(f, :storeName), :jm_compareTo, [GLOBALS2.jstatic_GENERATEALLSTORES()]) != 0) do
                    JR.call(JR.get(this, :searchRequest), :jm_setStoreFront, [JR.call(JR.get(this, :storeFronts), :jm_getStoreFrontInterface, [JR.lget(f, :storeName)])])
                    JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_generateAll, [])])
                    JR.call(l_stringBuffer, :jm_append, ["<br />"])
                else
                    l_storeFrontVector = JR.call(JR.get(this, :storeFronts), :jm_getStoreFrontNames, [])
                    l_size = JR.call(l_storeFrontVector, :jm_size, [])
                    (jloop_n84689 = fn jloop_n84689, l_index ->
                      if (l_index < l_size) do
                        JR.lset(f, :storeName, JR.call(l_storeFrontVector, :jm_get, [l_index]))
                        JR.call(JR.get(this, :searchRequest), :jm_setStoreFront, [JR.call(JR.get(this, :storeFronts), :jm_getStoreFrontInterface, [JR.lget(f, :storeName)])])
                        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_generateAll, [])])
                        JR.call(l_stringBuffer, :jm_append, ["<br />"])
                        jloop_n84689.(jloop_n84689, JR.int32(l_index + 1))
                      end
                    end
                    jloop_n84689.(jloop_n84689, 0))
                end
            else
                throw({:jreturn, "Generation Failed No Store Specified<br/>"})
            end
            JR.call(l_stringBuffer, :jm_append, ["All Static Pages Generated<br/>"])
            throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


