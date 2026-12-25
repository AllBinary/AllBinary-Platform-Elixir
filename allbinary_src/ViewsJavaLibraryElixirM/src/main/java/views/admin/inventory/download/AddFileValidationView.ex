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

defmodule AddFileValidationView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: DownloadableInventoryItemView
  def jinterfaces(), do: [ValidationComponentInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toValidationInfoNode), do: Document
  def jparam_type(_), do: nil

def jstatic_ADDPRODUCT(), do: "Finish"
  def jstatic_set_ADDPRODUCT(value), do: JR.static_put(__MODULE__, :ADDPRODUCT, value)
def jstatic_ADDANOTHERDOWNLOADABLE(), do: "Add Another"
  def jstatic_set_ADDANOTHERDOWNLOADABLE(value), do: JR.static_put(__MODULE__, :ADDANOTHERDOWNLOADABLE, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :basicItemData, nil)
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
        DownloadableInventoryItemView.jinit(this, p_transformInfoInterface)
        AddFileValidationView.jinitfields(this)
    end)
  end


  def jm_isValid(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_command = JR.call(JR.call(this, :jm_getRequestHashMap, []), :jm_get, [GLOBALS2.jstatic_ADMINCOMMAND()])
            if (JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [l_command]) || (((JR.call(l_command, :jm_compareTo, [AddFileValidationView.jstatic_ADDPRODUCT()]) != 0) && (JR.call(l_command, :jm_compareTo, [AddFileValidationView.jstatic_ADDANOTHERDOWNLOADABLE()]) != 0)))) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Invalid AdminCommand=" <> JR.str(l_command), this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
                end
                throw({:jreturn, false})
            end
            try do
                l_inventoryEntity = JR.call(InventoryEntityFactory.jm_getInstance(), :jm_getInventoryEntityInstance, [])
                JR.rput(this, :itemInterface, JR.call(l_inventoryEntity, :jm_getItem, [JR.get(this, :id)]))
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "MoneyException", MoneyException) ->
                            JR.lset(f, :e, jexception)
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                    JR.call(JR.get(this, :logUtil), :jm_put, ["Existing Item With MoneyException", this, JR.get(JR.get(this, :commonStrings), :IS_VALID), JR.lget(f, :e)])
                end
                        true -> throw({:jexception, jexception})
                    end
            end
            if (JR.get(this, :itemInterface) == nil) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Item Does Not Exist", this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
                end
                throw({:jreturn, false})
            end
            if (JR.call(BasicItemValidation.jnew(JR.get(this, :itemInterface)), :jm_isValid, []) == false) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["BasicItem is not valid", this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
                end
                throw({:jreturn, false})
            end
            l_storeFrontInterface = StoreFrontFactory.jm_getInstance(JR.call(JR.call(this, :jm_getWeblisketSession, []), :jm_getStoreName, []))
            l_fullCategory = JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [URLGLOBALS.jm_getWebappPath()]), :jm_append, [JR.call(l_storeFrontInterface, :jm_getCurrentHostNamePath, [])]), :jm_append, [JR.call(JR.get(this, :itemInterface), :jm_getCategory, [])]), :jm_toString, [])
            l_categoryFile = AbFile.jm_createAbFile(l_fullCategory)
            if !JR.call(l_categoryFile, :jm_isDirectory, []) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Category Does Not Exist: " <> JR.str(l_fullCategory), this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
                end
                throw({:jreturn, false})
            end
            l_downloadableFileObject = JR.call(JR.call(this, :jm_getRequestHashMap, []), :jm_get, [DownloadItemData.jstatic_FILE()])
            if JR.call(HttpFileUploadUtil.jm_getInstance(), :jm_isValid, [l_downloadableFileObject]) do
                JR.lset(f, :fileItem, l_downloadableFileObject)
                JR.lset(f, :fileName, JR.call(JR.lget(f, :fileItem), :jm_getName, []))
                JR.lset(f, :size, JR.call(JR.lget(f, :fileItem), :jm_getSize, []))
                HttpFileUploadUtil.jm_log(JR.lget(f, :fileItem))
                if (__MODULE__.jm_isValid(this, JR.lget(f, :fileName), JR.lget(f, :size)) == false) do
                    throw({:jreturn, false})
                else
                    JR.call(this, :jm_processFile, [JR.lget(f, :fileItem)])
                    JR.call(JR.call(this, :jm_getRequestHashMap, []), :jm_put, [DownloadItemData.jstatic_SIZE(), JR.str(JR.lget(f, :size))])
                end
            else
                JR.call(JR.call(this, :jm_getRequestHashMap, []), :jm_remove, [DownloadItemData.jstatic_FILE()])
            end
            l_licenseFileObject = JR.call(JR.call(this, :jm_getRequestHashMap, []), :jm_get, [DownloadItemData.jstatic_LICENSE_FILE()])
            if JR.call(HttpFileUploadUtil.jm_getInstance(), :jm_isValid, [l_licenseFileObject]) do
                JR.lset(f, :fileItem, l_licenseFileObject)
                JR.lset(f, :fileName, JR.call(JR.lget(f, :fileItem), :jm_getName, []))
                JR.lset(f, :size, JR.call(JR.lget(f, :fileItem), :jm_getSize, []))
                HttpFileUploadUtil.jm_log(JR.lget(f, :fileItem))
                if (__MODULE__.jm_isValid(this, JR.lget(f, :fileName), JR.lget(f, :size)) == false) do
                    nil
                else
                    JR.call(this, :jm_processFile, [JR.lget(f, :fileItem)])
                end
            else
                JR.call(JR.call(this, :jm_getRequestHashMap, []), :jm_remove, [DownloadItemData.jstatic_LICENSE_FILE()])
            end
            l_extraFilesObject = JR.call(JR.call(this, :jm_getRequestHashMap, []), :jm_get, [DownloadItemData.jstatic_EXTRA_FILES()])
            if JR.call(HttpFileUploadUtil.jm_getInstance(), :jm_isValid, [l_extraFilesObject]) do
                JR.lset(f, :fileItem, l_extraFilesObject)
                JR.lset(f, :fileName, JR.call(JR.lget(f, :fileItem), :jm_getName, []))
                JR.lset(f, :size, JR.call(JR.lget(f, :fileItem), :jm_getSize, []))
                HttpFileUploadUtil.jm_log(JR.lget(f, :fileItem))
                if (__MODULE__.jm_isValid(this, JR.lget(f, :fileName), JR.lget(f, :size)) == false) do
                    nil
                else
                    JR.call(this, :jm_processFile, [JR.lget(f, :fileItem)])
                    JR.call(this, :jm_unzip, [JR.lget(f, :fileItem)])
                end
            else
                JR.call(JR.call(this, :jm_getRequestHashMap, []), :jm_remove, [DownloadItemData.jstatic_EXTRA_FILES()])
            end
            l_hashMap = JR.call(this, :jm_getRequestHashMap, [])
            JR.call(l_hashMap, :jm_put, [JR.get(JR.get(this, :basicItemData), :ID), JR.call(JR.get(this, :itemInterface), :jm_getId, [])])
            l_licenseObject = JR.call(l_hashMap, :jm_get, [DownloadItemData.jstatic_LICENSE_FILE()])
            if (l_licenseObject != nil) do
                JR.call(l_hashMap, :jm_put, [DownloadItemData.jstatic_LICENSE_FILE(), JR.call((l_licenseObject), :jm_getName, [])])
            else
                JR.call(l_hashMap, :jm_put, [DownloadItemData.jstatic_LICENSE_FILE(), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)])
            end
            l_fileObject = JR.call(l_hashMap, :jm_get, [DownloadItemData.jstatic_FILE()])
            if (l_fileObject != nil) do
                JR.call(l_hashMap, :jm_put, [DownloadItemData.jstatic_FILE(), JR.call((l_fileObject), :jm_getName, [])])
            else
                JR.call(l_hashMap, :jm_put, [DownloadItemData.jstatic_FILE(), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)])
            end
            JR.rput(this, :downloadableItem, DownloadableItem.jnew(l_hashMap))
            l_downloadableItemValidation = DownloadableItemValidation.jnew(JR.get(this, :downloadableItem))
            if (JR.call(l_downloadableItemValidation, :jm_isValid, []) == false) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["DownloadableItem is not valid", this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
                end
                throw({:jreturn, false})
            end
            throw({:jreturn, true})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEWERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Exception in validation", this, JR.get(JR.get(this, :commonStrings), :IS_VALID), JR.lget(f, :e)])
            end
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_toValidationInfoDoc(this) do
    _ = this
    nil
  end


  def jm_toValidationInfoNode(this, p_document) do
    _ = this
    nil
  end


  def jm_validationInfo(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_stringBuffer = StringMaker.jnew()
            l_command = JR.call(JR.call(this, :jm_getRequestHashMap, []), :jm_get, [GLOBALS2.jstatic_ADMINCOMMAND()])
            if (JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [l_command]) || (((JR.call(l_command, :jm_compareTo, [AddFileValidationView.jstatic_ADDPRODUCT()]) != 0) && (JR.call(l_command, :jm_compareTo, [AddFileValidationView.jstatic_ADDANOTHERDOWNLOADABLE()]) != 0)))) do
                throw({:jreturn, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)})
            end
            if (JR.get(this, :itemInterface) == nil) do
                l_ITEM_NOT_FOUND = "Item Does Not Exist"
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, [l_ITEM_NOT_FOUND, this, "validationInfo()"])
                end
                throw({:jreturn, l_ITEM_NOT_FOUND})
            end
            l_basicItemValidation = BasicItemValidation.jnew(JR.get(this, :itemInterface))
            if (JR.call(l_basicItemValidation, :jm_isValid, []) == false) do
                JR.call(l_stringBuffer, :jm_append, [JR.call(l_basicItemValidation, :jm_validationInfo, [])])
                JR.call(l_stringBuffer, :jm_append, ["<br/>"])
            end
            l_storeFrontInterface = StoreFrontFactory.jm_getInstance(JR.call(JR.call(this, :jm_getWeblisketSession, []), :jm_getStoreName, []))
            l_fullCategory = JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [URLGLOBALS.jm_getWebappPath()]), :jm_append, [JR.call(l_storeFrontInterface, :jm_getCurrentHostNamePath, [])]), :jm_append, [JR.call(JR.get(this, :itemInterface), :jm_getCategory, [])]), :jm_toString, [])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Category: " <> JR.str(l_fullCategory), this, "validationInfo()"])
            end
            l_categoryFile = AbFile.jm_createAbFile(l_fullCategory)
            if !JR.call(l_categoryFile, :jm_isDirectory, []) do
                JR.call(l_stringBuffer, :jm_append, ["Category "])
                JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :itemInterface), :jm_getCategory, [])])
                JR.call(l_stringBuffer, :jm_append, [" does not exist."])
                JR.call(l_stringBuffer, :jm_append, ["<br />"])
            end
            l_downloadableFileObject = JR.call(JR.call(this, :jm_getRequestHashMap, []), :jm_get, [DownloadItemData.jstatic_FILE()])
            if JR.call(HttpFileUploadUtil.jm_getInstance(), :jm_isValid, [l_downloadableFileObject]) do
                JR.lset(f, :fileItem, l_downloadableFileObject)
                JR.lset(f, :fileName, JR.call(JR.lget(f, :fileItem), :jm_getName, []))
                JR.lset(f, :size, JR.call(JR.lget(f, :fileItem), :jm_getSize, []))
                __MODULE__.jm_validationInfo(this, l_stringBuffer, JR.lget(f, :fileName), JR.lget(f, :size))
            else
                JR.call(l_stringBuffer, :jm_append, ["Download File Missing"])
                JR.call(l_stringBuffer, :jm_append, ["<br/>"])
            end
            l_licenseFileObject = JR.call(JR.call(this, :jm_getRequestHashMap, []), :jm_get, [DownloadItemData.jstatic_LICENSE_FILE()])
            if JR.call(HttpFileUploadUtil.jm_getInstance(), :jm_isValid, [l_licenseFileObject]) do
                JR.lset(f, :fileItem, l_licenseFileObject)
                JR.lset(f, :fileName, JR.call(JR.lget(f, :fileItem), :jm_getName, []))
                JR.lset(f, :size, JR.call(JR.lget(f, :fileItem), :jm_getSize, []))
                __MODULE__.jm_validationInfo(this, l_stringBuffer, JR.lget(f, :fileName), JR.lget(f, :size))
            else
                nil
            end
            l_extraFilesObject = JR.call(JR.call(this, :jm_getRequestHashMap, []), :jm_get, [DownloadItemData.jstatic_EXTRA_FILES()])
            if JR.call(HttpFileUploadUtil.jm_getInstance(), :jm_isValid, [l_extraFilesObject]) do
                JR.lset(f, :fileItem, l_extraFilesObject)
                JR.lset(f, :fileName, JR.call(JR.lget(f, :fileItem), :jm_getName, []))
                JR.lset(f, :size, JR.call(JR.lget(f, :fileItem), :jm_getSize, []))
                __MODULE__.jm_validationInfo(this, l_stringBuffer, JR.lget(f, :fileName), JR.lget(f, :size))
            else
                nil
            end
            if (JR.get(this, :downloadableItem) != nil) do
                l_downloadableItemValidation = DownloadableItemValidation.jnew(JR.get(this, :downloadableItem))
                if (JR.call(l_downloadableItemValidation, :jm_isValid, []) == false) do
                    l_log = JR.call(l_downloadableItemValidation, :jm_validationInfo, [])
                    if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                        JR.call(JR.get(this, :logUtil), :jm_putF, [l_log, this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
                    end
                    JR.call(l_stringBuffer, :jm_append, [l_log])
                    JR.call(l_stringBuffer, :jm_append, ["<br/>"])
                end
            end
            throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEWERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Failed to generate validation error info", this, "validationInfo()", JR.lget(f, :e)])
            end
            throw({:jreturn, "Error Getting Validation Info"})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_isValid(this, p_fileName, p_size) when (is_binary(p_fileName) or is_nil(p_fileName)) and is_integer(p_size) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_fileData = FileData.jm_getInstance()
        if (p_size > JR.get(l_fileData, :MINDOWNLOADABLEFILESIZE)) do
            if (p_size < JR.get(l_fileData, :MAXDOWNLOADABLEFILESIZE)) do
                if !JR.call(StringValidationUtil.jm_getInstance(), :jm_isValidRequired, [p_fileName, JR.get(l_fileData, :MINLEN), JR.get(l_fileData, :MAXLEN)]) do
                    if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                        JR.lset(f, :stringBuffer, StringMaker.jnew())
                        JR.call(JR.lget(f, :stringBuffer), :jm_append, ["File name is not valid: "])
                        JR.call(JR.lget(f, :stringBuffer), :jm_append, [p_fileName])
                        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
                    end
                    throw({:jreturn, false})
                else
                    nil
                end
            else
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                    JR.lset(f, :stringBuffer, StringMaker.jnew())
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, ["File Size To Large: "])
                    JR.call(JR.lget(f, :stringBuffer), :jm_appendlong, [p_size])
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [">"])
                    JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.get(l_fileData, :MAXDOWNLOADABLEFILESIZE)])
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
                end
                throw({:jreturn, false})
            end
        else
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.lset(f, :stringBuffer, StringMaker.jnew())
                JR.call(JR.lget(f, :stringBuffer), :jm_append, ["File Size To Small: "])
                JR.call(JR.lget(f, :stringBuffer), :jm_appendlong, [p_size])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [">"])
                JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.get(l_fileData, :MINDOWNLOADABLEFILESIZE)])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
            end
            throw({:jreturn, false})
        end
        throw({:jreturn, true})
    end)
  end

  def jm_isValid(this, a1, a2), do: JR.scall(DownloadableInventoryItemView, :jm_isValid, [this, a1, a2])


  def jm_validationInfo(this, p_stringBuffer, p_fileName, p_size) when (is_binary(p_fileName) or is_nil(p_fileName)) and is_integer(p_size) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_fileData = FileData.jm_getInstance()
        if (p_size > JR.get(l_fileData, :MINDOWNLOADABLEFILESIZE)) do
            if (p_size < JR.get(l_fileData, :MAXDOWNLOADABLEFILESIZE)) do
                if !JR.call(StringValidationUtil.jm_getInstance(), :jm_isValidRequired, [p_fileName, JR.get(l_fileData, :MINLEN), JR.get(l_fileData, :MAXLEN)]) do
                    JR.call(p_stringBuffer, :jm_append, ["File Name must be more than "])
                    JR.call(p_stringBuffer, :jm_appendint, [JR.get(l_fileData, :MINLEN)])
                    JR.call(p_stringBuffer, :jm_append, [" and less than "])
                    JR.call(p_stringBuffer, :jm_appendint, [JR.get(l_fileData, :MAXLEN)])
                    JR.call(p_stringBuffer, :jm_append, [" characters in length: "])
                    JR.call(p_stringBuffer, :jm_append, [p_fileName])
                    JR.call(p_stringBuffer, :jm_append, ["<br/>"])
                else
                    nil
                end
            else
                JR.call(p_stringBuffer, :jm_append, ["File Is Not The Right Size. "])
                JR.call(p_stringBuffer, :jm_appendint, [JR.get(l_fileData, :MINDOWNLOADABLEFILESIZE)])
                JR.call(p_stringBuffer, :jm_append, ["< >"])
                JR.call(p_stringBuffer, :jm_appendint, [JR.get(l_fileData, :MAXDOWNLOADABLEFILESIZE)])
                JR.call(p_stringBuffer, :jm_append, ["<br/>"])
            end
        end
    end)
  end

  def jm_validationInfo(this, a1, a2, a3), do: JR.scall(DownloadableInventoryItemView, :jm_validationInfo, [this, a1, a2, a3])


  def jm_getTransformInfoInterface(this) do
    _ = this
    JR.scall(DownloadableInventoryItemView, :jm_getTransformInfoInterface, [this])
  end
end


