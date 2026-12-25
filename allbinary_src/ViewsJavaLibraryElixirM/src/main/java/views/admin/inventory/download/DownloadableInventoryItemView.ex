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
# package views.admin.inventory.download

defmodule DownloadableInventoryItemView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: HttpStoreComponentView
  def jinterfaces(), do: [RequestMapInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processFile), do: FileItem
  def jparam_type(:jm_unzip), do: FileItem
  def jparam_type(:jm_setRequestHashMap), do: J.HashMap
  def jparam_type(_), do: nil

def jstatic_TYPE_ID(), do: JR.static_get(__MODULE__, :TYPE_ID, fn -> 11 end)
  def jstatic_set_TYPE_ID(value), do: JR.static_put(__MODULE__, :TYPE_ID, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :basicItemData, nil)
    JR.put(this, :request, nil)
    JR.put(this, :id, nil)
    JR.put(this, :itemInterface, nil)
    JR.put(this, :downloadableItem, nil)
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
        DownloadableInventoryItemView.jinitfields(this)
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
        DownloadableInventoryItemView.jinitfields(this)
        JR.rput(this, :request, JR.call(JR.call(this, :jm_getPageContext, []), :jm_getRequest, []))
    end)
  end


  def jm_getTypeId(this) do
    _ = this
    DownloadableInventoryItemView.jstatic_TYPE_ID()
  end


  def jm_getFormData(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_setRequestHashMap(this, JR.call(MultipartRequestParams.jnew(JR.get(this, :request)), :jm_toHashMap, []))
        JR.rput(this, :id, JR.call(JR.call(this, :jm_getRequestHashMap, []), :jm_get, [JR.get(JR.get(this, :basicItemData), :ID)]))
    end)
  end


  def jm_addDomNodeInterfaces(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_vector = BasicArrayListD.jnew()
        if (JR.get(this, :downloadableItem) != nil) do
            JR.call(l_vector, :jm_add, [DownloadableItemView.jnew(JR.get(this, :downloadableItem))])
        end
        JR.call(this, :jm_addDomNodeInterface, [BasicItemView.jnew(JR.get(this, :itemInterface), l_vector)])
    end)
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


  def jm_processFile(this, p_fileItem) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_fileName = JR.call(p_fileItem, :jm_getName, [])
        l_fullPath = __MODULE__.jm_getItemFilePath(this)
        l_itemResourceFile = AbFile.jm_createAbFile(l_fullPath)
        JR.call(l_itemResourceFile, :jm_mkdir, [])
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [l_fullPath])
        JR.call(l_stringBuffer, :jm_append, [l_fileName])
        JR.call(JR.get(this, :logUtil), :jm_putF, ["FileName: " <> JR.str(l_fileName), this, "processFile()"])
        l_file = AbFile.jm_createAbFile(JR.call(l_stringBuffer, :jm_toString, []))
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_file, :jm_getPath, []), this, "processFiles()"])
        JR.call(l_file, :jm_createNewFile, [])
        l_byteArray = JR.call(p_fileItem, :jm_get, [])
        JR.call(FileUtil.jm_getInstance(), :jm_write, [ByteArrayInputStream.jnew(l_byteArray), l_file])
    end)
  end


  def jm_unzip(this, p_fileItem) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_fileName = JR.call(p_fileItem, :jm_getName, [])
        l_fullPath = __MODULE__.jm_getItemFilePath(this)
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [l_fullPath])
        JR.call(l_stringBuffer, :jm_append, [l_fileName])
        JR.call(JR.get(this, :logUtil), :jm_putF, ["FileName: " <> JR.str(l_fileName), this, "unzip()"])
        l_file = AbFile.jm_createAbFile(JR.call(l_stringBuffer, :jm_toString, []))
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_file, :jm_getPath, []), this, "unzip()"])
        JR.call(ZipFileUtil.jm_getInstance(), :jm_unzip, [l_fullPath, l_file, l_fileName])
    end)
  end


  def jm_getItemFilePath(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_storeFrontInterface = StoreFrontFactory.jm_getInstance(JR.call(JR.call(this, :jm_getWeblisketSession, []), :jm_getStoreName, []))
        l_filePathData = FilePathData.jm_getInstance()
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [URLGLOBALS.jm_getWebappPath()])
        JR.call(l_stringBuffer, :jm_append, [JR.call(l_storeFrontInterface, :jm_getCurrentHostNamePath, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :itemInterface), :jm_getCategory, [])])
        JR.call(l_stringBuffer, :jm_appendchar, [JR.get(l_filePathData, :SEPARATORCHAR)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :itemInterface), :jm_getId, [])])
        JR.call(l_stringBuffer, :jm_appendchar, [JR.get(l_filePathData, :SEPARATORCHAR)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :downloadableItem), :jm_getId, [])])
        JR.call(l_stringBuffer, :jm_appendchar, [JR.get(l_filePathData, :SEPARATORCHAR)])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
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


  def jm_getDownloadableItem(this) do
    _ = this
    JR.get(this, :downloadableItem)
  end
end


