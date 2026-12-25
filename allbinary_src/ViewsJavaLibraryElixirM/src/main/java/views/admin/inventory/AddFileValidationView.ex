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

defmodule AddFileValidationView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: InventoryItemView
  def jinterfaces(), do: [ValidationComponentInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toValidationInfoNode), do: Document
  def jparam_type(_), do: nil

def jstatic_ADDPRODUCT(), do: "Add Product"
  def jstatic_set_ADDPRODUCT(value), do: JR.static_put(__MODULE__, :ADDPRODUCT, value)
def jstatic_NEXTSTEP(), do: JR.static_get(__MODULE__, :NEXTSTEP, fn -> nil end)
  def jstatic_set_NEXTSTEP(value), do: JR.static_put(__MODULE__, :NEXTSTEP, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NEXTSTEP, fn -> jstatic_set_NEXTSTEP(JR.str(JR.get(CommonLabels.jm_getInstance(), :NEXT)) <> " Step") end)
    end)
    nil
  end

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
        InventoryItemView.jinit(this, p_transformInfoInterface)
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
            if (JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [l_command]) || (((JR.call(l_command, :jm_compareTo, [AddFileValidationView.jstatic_ADDPRODUCT()]) != 0) && (JR.call(l_command, :jm_compareTo, [AddFileValidationView.jstatic_NEXTSTEP()]) != 0)))) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                    l_stringBuffer = StringMaker.jnew()
                    JR.call(l_stringBuffer, :jm_append, ["Invalid AdminCommand: "])
                    JR.call(l_stringBuffer, :jm_append, [l_command])
                    JR.call(l_stringBuffer, :jm_append, [" must be: "])
                    JR.call(l_stringBuffer, :jm_append, [AddFileValidationView.jstatic_ADDPRODUCT()])
                    JR.call(l_stringBuffer, :jm_append, [" or "])
                    JR.call(l_stringBuffer, :jm_append, [AddFileValidationView.jstatic_NEXTSTEP()])
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
                end
                throw({:jreturn, false})
            end
            l_basicItemValidation = BasicItemValidation.jnew(JR.get(this, :itemInterface))
            if (JR.call(l_basicItemValidation, :jm_isValid, []) == false) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_basicItemValidation, :jm_validationInfo, []), this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
                end
                throw({:jreturn, false})
            end
            l_storeFrontInterface = StoreFrontFactory.jm_getInstance(JR.call(JR.call(this, :jm_getWeblisketSession, []), :jm_getStoreName, []))
            JR.call(JR.get(this, :itemInterface), :jm_setCategory, [JR.str(JR.call(l_storeFrontInterface, :jm_getCategoryPath, [])) <> JR.str(JR.call(JR.get(this, :itemInterface), :jm_getCategory, []))])
            l_fullCategory = JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [URLGLOBALS.jm_getWebappPath()]), :jm_append, [JR.call(l_storeFrontInterface, :jm_getCurrentHostNamePath, [])]), :jm_append, [JR.call(JR.get(this, :itemInterface), :jm_getCategory, [])]), :jm_toString, [])
            l_categoryFile = AbFile.jm_createAbFile(l_fullCategory)
            if !JR.call(l_categoryFile, :jm_isDirectory, []) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Category Does Not Exist: " <> JR.str(l_fullCategory), this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
                end
                throw({:jreturn, false})
            end
            if (JR.call(JR.call(InventoryEntityFactory.jm_getInstance(), :jm_getInventoryEntityInstance, []), :jm_getItem, [JR.call(JR.get(this, :itemInterface), :jm_getId, [])]) != nil) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Item Already Exists", this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
                end
                throw({:jreturn, false})
            end
            l_imageFileItemObject = JR.call(JR.call(this, :jm_getRequestHashMap, []), :jm_get, [JR.get(JR.get(this, :basicItemData), :IMAGE)])
            if JR.call(HttpFileUploadUtil.jm_getInstance(), :jm_isValid, [l_imageFileItemObject]) do
                l_fileItem = l_imageFileItemObject
                l_fileName = JR.call(l_fileItem, :jm_getName, [])
                l_size = JR.call(l_fileItem, :jm_getSize, [])
                HttpFileUploadUtil.jm_log(l_fileItem)
                if (__MODULE__.jm_isValid(this, l_fileName, l_size) == false) do
                    throw({:jreturn, false})
                end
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
            if (JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [l_command]) || (((JR.call(l_command, :jm_compareTo, [AddFileValidationView.jstatic_ADDPRODUCT()]) != 0) && (JR.call(l_command, :jm_compareTo, [AddFileValidationView.jstatic_NEXTSTEP()]) != 0)))) do
                throw({:jreturn, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)})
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
                JR.call(l_stringBuffer, :jm_append, [" does not exist.<br />"])
            end
            try do
                if (JR.call(JR.call(InventoryEntityFactory.jm_getInstance(), :jm_getInventoryEntityInstance, []), :jm_getItem, [JR.call(JR.get(this, :itemInterface), :jm_getId, [])]) != nil) do
                    JR.call(l_stringBuffer, :jm_append, ["Id is already in use. Refresh the page for a valid id.<br/>"])
                end
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "MoneyException", MoneyException) ->
                            JR.lset(f, :e, jexception)
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Existing Item With MoneyException", this, "validationInfo()"])
                end
                        true -> throw({:jexception, jexception})
                    end
            end
            l_anyType = JR.call(JR.call(this, :jm_getRequestHashMap, []), :jm_get, [JR.get(JR.get(this, :basicItemData), :IMAGE)])
            if JR.call(HttpFileUploadUtil.jm_getInstance(), :jm_isValid, [l_anyType]) do
                l_fileItem = l_anyType
                l_fileName = JR.call(l_fileItem, :jm_getName, [])
                l_fileItemFieldName = JR.call(l_fileItem, :jm_getFieldName, [])
                l_size = JR.call(l_fileItem, :jm_getSize, [])
                __MODULE__.jm_validationInfo(this, l_stringBuffer, l_fileName, l_fileItemFieldName, l_size)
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
        if (p_size > JR.get(l_fileData, :MINIMAGEFILESIZE)) do
            if (p_size < JR.get(l_fileData, :MAXIMAGEFILESIZE)) do
                if !JR.call(StringValidationUtil.jm_getInstance(), :jm_isValidRequired, [p_fileName, JR.get(l_fileData, :MINLEN), JR.get(l_fileData, :MAXLEN)]) do
                    throw({:jreturn, false})
                else
                    l_pathData = AbPathData.jm_getInstance()
                    l_extension = JR.call(l_pathData, :jm_getExtension, [p_fileName])
                    l_uploadMedia = UploadMediaSingleton.jm_getInstance()
                    if (!JR.call(l_uploadMedia, :jm_isWriterSupported, [l_extension]) && !JR.call(l_uploadMedia, :jm_isReaderSupported, [l_extension])) do
                        throw({:jreturn, false})
                    end
                end
            else
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                    JR.lset(f, :stringBuffer, StringMaker.jnew())
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, ["File Size To Large: "])
                    JR.call(JR.lget(f, :stringBuffer), :jm_appendlong, [p_size])
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [">"])
                    JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.get(l_fileData, :MAXIMAGEFILESIZE)])
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
                end
                throw({:jreturn, false})
            end
            JR.call(this, :jm_processImageFiles, [])
        else
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.lset(f, :stringBuffer, StringMaker.jnew())
                JR.call(JR.lget(f, :stringBuffer), :jm_append, ["File Size To Small: "])
                JR.call(JR.lget(f, :stringBuffer), :jm_appendlong, [p_size])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [">"])
                JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.get(l_fileData, :MINIMAGEFILESIZE)])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
            end
            throw({:jreturn, false})
        end
        throw({:jreturn, true})
    end)
  end

  def jm_isValid(this, a1, a2), do: JR.scall(InventoryItemView, :jm_isValid, [this, a1, a2])


  def jm_validationInfo(this, p_stringBuffer, p_fileName, p_fileItemFieldName, p_size) when (is_binary(p_fileName) or is_nil(p_fileName)) and (is_binary(p_fileItemFieldName) or is_nil(p_fileItemFieldName)) and is_integer(p_size) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_fileData = FileData.jm_getInstance()
        if (p_size > JR.get(l_fileData, :MINIMAGEFILESIZE)) do
            if (JR.call(p_fileItemFieldName, :jm_compareTo, [JR.get(JR.get(this, :basicItemData), :IMAGE)]) == 0) do
                if (p_size < JR.get(l_fileData, :MAXIMAGEFILESIZE)) do
                    if !JR.call(StringValidationUtil.jm_getInstance(), :jm_isValidRequired, [p_fileName, JR.get(l_fileData, :MINLEN), JR.get(l_fileData, :MAXLEN)]) do
                        JR.call(p_stringBuffer, :jm_append, ["FileName must be >"])
                        JR.call(p_stringBuffer, :jm_appendint, [JR.get(l_fileData, :MINLEN)])
                        JR.call(p_stringBuffer, :jm_append, [" and <"])
                        JR.call(p_stringBuffer, :jm_appendint, [JR.get(l_fileData, :MAXLEN)])
                        JR.call(p_stringBuffer, :jm_append, ["<br/>"])
                    else
                        l_pathData = AbPathData.jm_getInstance()
                        l_extension = JR.call(l_pathData, :jm_getExtension, [p_fileName])
                        l_uploadMedia = UploadMediaSingleton.jm_getInstance()
                        if (!JR.call(l_uploadMedia, :jm_isWriterSupported, [l_extension]) && !JR.call(l_uploadMedia, :jm_isReaderSupported, [l_extension])) do
                            JR.call(p_stringBuffer, :jm_append, ["Image type: "])
                            JR.call(p_stringBuffer, :jm_append, [l_extension])
                            JR.call(p_stringBuffer, :jm_append, [" not supported.<br />"])
                        end
                    end
                else
                    JR.call(p_stringBuffer, :jm_append, ["Image File Is To Large. "])
                    JR.call(p_stringBuffer, :jm_appendint, [JR.get(l_fileData, :MINIMAGEFILESIZE)])
                    JR.call(p_stringBuffer, :jm_append, [" < > "])
                    JR.call(p_stringBuffer, :jm_appendint, [JR.get(l_fileData, :MAXIMAGEFILESIZE)])
                    JR.call(p_stringBuffer, :jm_append, ["<br/>"])
                end
            end
        else
            JR.call(p_stringBuffer, :jm_append, ["Image File Is To Small. "])
            JR.call(p_stringBuffer, :jm_appendint, [JR.get(l_fileData, :MINIMAGEFILESIZE)])
            JR.call(p_stringBuffer, :jm_append, [" < > "])
            JR.call(p_stringBuffer, :jm_appendint, [JR.get(l_fileData, :MAXIMAGEFILESIZE)])
            JR.call(p_stringBuffer, :jm_append, ["<br/>"])
        end
    end)
  end

  def jm_validationInfo(this, a1, a2, a3, a4), do: JR.scall(InventoryItemView, :jm_validationInfo, [this, a1, a2, a3, a4])


  def jm_getTransformInfoInterface(this) do
    _ = this
    JR.scall(InventoryItemView, :jm_getTransformInfoInterface, [this])
  end
end


