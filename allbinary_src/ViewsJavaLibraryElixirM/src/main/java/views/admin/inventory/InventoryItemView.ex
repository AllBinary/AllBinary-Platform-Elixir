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
# package views.admin.inventory

defmodule InventoryItemView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: HttpStoreComponentView
  def jinterfaces(), do: [RequestMapInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setRequestHashMap), do: J.HashMap
  def jparam_type(_), do: nil

def jstatic_TYPE_ID(), do: JR.static_get(__MODULE__, :TYPE_ID, fn -> 10 end)
  def jstatic_set_TYPE_ID(value), do: JR.static_put(__MODULE__, :TYPE_ID, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :basicItemData, nil)
    JR.put(this, :request, nil)
    JR.put(this, :imageFileName, nil)
    JR.put(this, :mediaData, nil)
    JR.put(this, :itemInterface, nil)
    JR.put(this, :downloadableItemVector, nil)
    JR.put(this, :requestHashMap, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :basicItemData, BasicItemData.jm_getInstance())
        
        
        
        
        
        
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
        HttpStoreComponentView.jinit(this, p_transformInfoInterface)
        InventoryItemView.jinitfields(this)
        JR.rput(this, :request, JR.call(JR.call(this, :jm_getPageContext, []), :jm_getRequest, []))
        __MODULE__.jm_getFormData(this)
    end)
  end


  def jnew(p_transformInfoInterface, p_empty) when (is_binary(p_empty) or is_nil(p_empty)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_transformInfoInterface, p_empty)
    this
  end

  def jinit(this, p_transformInfoInterface, p_empty) when (is_binary(p_empty) or is_nil(p_empty)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        HttpStoreComponentView.jinit(this, p_transformInfoInterface)
        InventoryItemView.jinitfields(this)
        JR.rput(this, :request, JR.call(JR.call(this, :jm_getPageContext, []), :jm_getRequest, []))
    end)
  end


  def jm_getTypeId(this) do
    _ = this
    InventoryItemView.jstatic_TYPE_ID()
  end


  def jm_getFormData(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_setRequestHashMap(this, JR.call(MultipartRequestParams.jnew(JR.get(this, :request)), :jm_toHashMap, []))
        l_imageFileItemObject = JR.call(JR.call(this, :jm_getRequestHashMap, []), :jm_get, [JR.get(JR.get(this, :basicItemData), :IMAGE)])
        if JR.call(HttpFileUploadUtil.jm_getInstance(), :jm_isValid, [l_imageFileItemObject]) do
            l_fileItem = l_imageFileItemObject
            if ((l_fileItem != nil) && (JR.call(l_fileItem, :jm_getSize, []) > 1)) do
                JR.rput(this, :imageFileName, JR.call(HttpRequestUtil.jm_getInstance(), :jm_generateFileName, [JR.call(l_fileItem, :jm_getName, [])]))
                l_pathData = AbPathData.jm_getInstance()
                l_pathUtil = PathUtil.jm_getInstance()
                JR.rput(this, :mediaData, MediaData.jm_get(JR.call(l_pathData, :jm_getExtension, [JR.get(this, :imageFileName)])))
                JR.rput(this, :imageFileName, JR.call(l_pathUtil, :jm_getWithoutExtension, [JR.get(this, :imageFileName)]))
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEWERROR)]) do
                    l_stringBuffer = StringMaker.jnew()
                    JR.call(l_stringBuffer, :jm_append, ["Uploaded File Data: "])
                    JR.call(l_stringBuffer, :jm_append, [JR.get(this, :imageFileName)])
                    JR.call(l_stringBuffer, :jm_append, [" Extension: "])
                    JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :mediaData), :jm_getName, [])])
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "getFormData()"])
                end
            end
        end
        JR.rput(this, :itemInterface, BasicItem.jnew(JR.call(this, :jm_getRequestHashMap, [])))
    end)
  end


  def jm_addDomNodeInterfaces(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_vector = BasicArrayListD.jnew()
        JR.lset(f, :downloadableItem, nil)
        l_size = JR.call(JR.get(this, :downloadableItemVector), :jm_size, [])
        (jloop_n76737 = fn jloop_n76737, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :downloadableItem, JR.call(JR.get(this, :downloadableItemVector), :jm_get, [l_index]))
            JR.call(l_vector, :jm_add, [DownloadableItemView.jnew(JR.lget(f, :downloadableItem))])
            jloop_n76737.(jloop_n76737, JR.int32(l_index + 1))
          end
        end
        jloop_n76737.(jloop_n76737, 0))
        JR.call(this, :jm_addDomNodeInterface, [BasicItemView.jnew(JR.get(this, :itemInterface), l_vector)])
    end)
  end


  def jm_getItemInterface(this) do
    _ = this
    JR.get(this, :itemInterface)
  end


  def jm_view(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(this, :jm_addDomNodeInterfaces, [])
            throw({:jreturn, JR.scall(HttpStoreComponentView, :jm_view, [this])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEWERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "view()", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_processImageFiles(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_set = JR.call(JR.call(this, :jm_getRequestHashMap, []), :jm_keySet, [])
        l_fieldNameArray = JR.call(l_set, :jm_toArray, [])
        l_size = JR.alength(l_fieldNameArray)
        (jloop_n77436 = fn jloop_n77436, l_index ->
          if (l_index < l_size) do
            l_fieldName = JR.aget(l_fieldNameArray, l_index)
            if (JR.call(l_fieldName, :jm_compareTo, [JR.get(JR.get(this, :basicItemData), :IMAGE)]) == 0) do
                l_storeFrontInterface = StoreFrontFactory.jm_getInstance(JR.call(JR.call(this, :jm_getWeblisketSession, []), :jm_getStoreName, []))
                l_inventoryUploadMediaUtil = InventoryUploadMediaUtil.jnew(l_storeFrontInterface, JR.get(this, :itemInterface))
                l_fileItem = JR.call(JR.call(this, :jm_getRequestHashMap, []), :jm_get, [JR.get(JR.get(this, :basicItemData), :IMAGE)])
                JR.rput(this, :itemInterface, JR.call(l_inventoryUploadMediaUtil, :jm_saveFiles, [JR.call(l_fileItem, :jm_get, []), JR.get(this, :imageFileName), JR.get(this, :mediaData)]))
            end
            jloop_n77436.(jloop_n77436, JR.int32(l_index + 1))
          end
        end
        jloop_n77436.(jloop_n77436, 0))
    end)
  end


  def jm_setRequestHashMap(this, p_requestHashMap) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :requestHashMap, p_requestHashMap)
    end)
  end


  def jm_getRequestHashMap(this) do
    _ = this
    JR.get(this, :requestHashMap)
  end
end


