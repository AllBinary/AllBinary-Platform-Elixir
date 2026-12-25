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

defmodule UpdateFileValidationView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: InventoryItemView
  def jinterfaces(), do: [ValidationComponentInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toValidationInfoNode), do: Document
  def jparam_type(_), do: nil

def jstatic_UPDATEPRODUCT(), do: JR.static_get(__MODULE__, :UPDATEPRODUCT, fn -> nil end)
  def jstatic_set_UPDATEPRODUCT(value), do: JR.static_put(__MODULE__, :UPDATEPRODUCT, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :UPDATEPRODUCT, fn -> jstatic_set_UPDATEPRODUCT(JR.get(CommonStrings.jm_getInstance(), :UPDATE)) end)
    end)
    nil
  end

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
        UpdateFileValidationView.jinitfields(this)
    end)
  end


  def jm_isValid(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_command = JR.call(JR.call(this, :jm_getRequestHashMap, []), :jm_get, [GLOBALS2.jstatic_ADMINCOMMAND()])
            if ((l_command == nil) || (JR.call(l_command, :jm_compareTo, [UpdateFileValidationView.jstatic_UPDATEPRODUCT()]) != 0)) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Invalid AdminCommand=" <> JR.str(l_command), this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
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
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, [URLGLOBALS.jm_getWebappPath()])
            JR.call(l_stringBuffer, :jm_append, [JR.call(l_storeFrontInterface, :jm_getCurrentHostNamePath, [])])
            JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :itemInterface), :jm_getCategory, [])])
            l_fullCategory = JR.call(l_stringBuffer, :jm_toString, [])
            l_categoryFile = AbFile.jm_createAbFile(l_fullCategory)
            if !JR.call(l_categoryFile, :jm_isDirectory, []) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Category Does Not Exist: " <> JR.str(l_fullCategory), this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
                end
                throw({:jreturn, false})
            end
            l_inventoryEntity = JR.call(InventoryEntityFactory.jm_getInstance(), :jm_getInventoryEntityInstance, [])
            if (JR.call(l_inventoryEntity, :jm_getItem, [JR.call(JR.get(this, :itemInterface), :jm_getId, [])]) == nil) do
                throw({:jreturn, false})
            end
            l_anyType = JR.call(JR.call(this, :jm_getRequestHashMap, []), :jm_get, [JR.get(JR.get(this, :basicItemData), :IMAGE)])
            if JR.call(HttpFileUploadUtil.jm_getInstance(), :jm_isValid, [l_anyType]) do
                l_fileItem = l_anyType
                l_size = JR.call(l_fileItem, :jm_getSize, [])
                l_fileName = JR.call(l_fileItem, :jm_getName, [])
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
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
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
        l_stringBuffer = StringMaker.jnew()
        l_command = JR.call(JR.call(this, :jm_getRequestHashMap, []), :jm_get, [GLOBALS2.jstatic_ADMINCOMMAND()])
        if ((l_command == nil) || (JR.call(l_command, :jm_compareTo, [UpdateFileValidationView.jstatic_UPDATEPRODUCT()]) != 0)) do
            throw({:jreturn, JR.get(CommonSeps.jm_getInstance(), :SPACE)})
        end
        JR.call(l_stringBuffer, :jm_append, [JR.call(BasicItemValidation.jnew(JR.get(this, :itemInterface)), :jm_validationInfo, [])])
        l_storeFrontInterface = StoreFrontFactory.jm_getInstance(JR.call(JR.call(this, :jm_getWeblisketSession, []), :jm_getStoreName, []))
        l_fullCategory = JR.str(URLGLOBALS.jm_getWebappPath()) <> JR.str(JR.call(l_storeFrontInterface, :jm_getCurrentHostNamePath, [])) <> JR.str(JR.call(JR.get(this, :itemInterface), :jm_getCategory, []))
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Category: " <> JR.str(l_fullCategory), this, "validationInfo()"])
        end
        try do
            if (JR.call(JR.call(InventoryEntityFactory.jm_getInstance(), :jm_getInventoryEntityInstance, []), :jm_getItem, [JR.call(JR.get(this, :itemInterface), :jm_getId, [])]) == nil) do
                JR.call(l_stringBuffer, :jm_append, ["Item does not exist.<br>"])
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
            l_size = JR.call(l_fileItem, :jm_getSize, [])
            l_fileName = JR.call(l_fileItem, :jm_getName, [])
            l_fileItemFieldName = JR.call(l_fileItem, :jm_getFieldName, [])
            __MODULE__.jm_validationInfo(this, l_stringBuffer, l_fileName, l_fileItemFieldName, l_size)
        end
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_isValid(this, p_fileName, p_size) when (is_binary(p_fileName) or is_nil(p_fileName)) and is_integer(p_size) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_fileData = FileData.jm_getInstance()
        if (p_size > JR.get(l_fileData, :MINIMAGEFILESIZE)) do
            if (p_size < JR.get(l_fileData, :MAXIMAGEFILESIZE)) do
                if !JR.call(StringValidationUtil.jm_getInstance(), :jm_isValidRequired, [p_fileName, JR.get(l_fileData, :MINLEN), JR.get(l_fileData, :MAXLEN)]) do
                    throw({:jreturn, false})
                end
            else
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                    l_stringBuffer = StringMaker.jnew()
                    JR.call(l_stringBuffer, :jm_append, ["File Size To Large: "])
                    JR.call(l_stringBuffer, :jm_appendlong, [p_size])
                    JR.call(l_stringBuffer, :jm_append, [">"])
                    JR.call(l_stringBuffer, :jm_appendint, [JR.get(l_fileData, :MAXIMAGEFILESIZE)])
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
                end
                throw({:jreturn, false})
            end
            JR.call(this, :jm_processImageFiles, [])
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
                        JR.call(p_stringBuffer, :jm_append, ["and <"])
                        JR.call(p_stringBuffer, :jm_appendint, [JR.get(l_fileData, :MAXLEN)])
                        JR.call(p_stringBuffer, :jm_append, ["<br />"])
                    end
                else
                    JR.call(p_stringBuffer, :jm_append, ["Image File Is Not The Right Size. "])
                    JR.call(p_stringBuffer, :jm_appendint, [JR.get(l_fileData, :MINIMAGEFILESIZE)])
                    JR.call(p_stringBuffer, :jm_append, ["< > "])
                    JR.call(p_stringBuffer, :jm_appendint, [JR.get(l_fileData, :MAXIMAGEFILESIZE)])
                    JR.call(p_stringBuffer, :jm_append, ["<br />"])
                end
            end
        end
    end)
  end

  def jm_validationInfo(this, a1, a2, a3, a4), do: JR.scall(InventoryItemView, :jm_validationInfo, [this, a1, a2, a3, a4])


  def jm_getTransformInfoInterface(this) do
    _ = this
    JR.scall(InventoryItemView, :jm_getTransformInfoInterface, [this])
  end
end


