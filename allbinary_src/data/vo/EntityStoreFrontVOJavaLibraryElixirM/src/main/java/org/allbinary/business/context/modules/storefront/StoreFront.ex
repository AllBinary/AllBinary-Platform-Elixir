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
# package org.allbinary.business.context.modules.storefront

defmodule StoreFront do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [StoreFrontInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isColumn), do: String
  def jparam_type(:jm_getFormData), do: J.HashMap
  def jparam_type(:jm_setName), do: String
  def jparam_type(:jm_setBasketName), do: String
  def jparam_type(:jm_setHomeHostName), do: String
  def jparam_type(:jm_setHomeHostNamePath), do: String
  def jparam_type(:jm_setHostName), do: String
  def jparam_type(:jm_setHostNamePath), do: String
  def jparam_type(:jm_setTestHomeHostName), do: String
  def jparam_type(:jm_setTestHomeHostNamePath), do: String
  def jparam_type(:jm_setTestHostName), do: String
  def jparam_type(:jm_setTestHostNamePath), do: String
  def jparam_type(:jm_setImagePath), do: String
  def jparam_type(:jm_setStaticPath), do: String
  def jparam_type(:jm_setCategoryPath), do: String
  def jparam_type(:jm_setSubStores), do: String
  def jparam_type(:jm_setTagLocation), do: String
  def jparam_type(:jm_setPackageLocation), do: String
  def jparam_type(:jm_setInventoryControl), do: String
  def jparam_type(:jm_getPackageLocation), do: String
  def jparam_type(:jm_setFtp), do: String
  def jparam_type(:jm_setFtpUserName), do: String
  def jparam_type(:jm_setFtpPassword), do: String
  def jparam_type(:jm_setTestFtp), do: String
  def jparam_type(:jm_setTestFtpUserName), do: String
  def jparam_type(:jm_setTestFtpPassword), do: String
  def jparam_type(:jm_setTimeCreated), do: String
  def jparam_type(:jm_setLastModified), do: String
  def jparam_type(:jm_setFtpPath), do: String
  def jparam_type(:jm_setTestFtpPath), do: String
  def jparam_type(:jm_setContextConfigurationInterface), do: ContextConfigurationInterface
  def jparam_type(_), do: nil

def jstatic_RESOURCES(), do: JR.static_get(__MODULE__, :RESOURCES, fn -> nil end)
  def jstatic_set_RESOURCES(value), do: JR.static_put(__MODULE__, :RESOURCES, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :RESOURCES, fn -> jstatic_set_RESOURCES(" Resources" <> JR.str(JR.get(AbPathData.jm_getInstance(), :SEPARATOR))) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :directory, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :abPathUtil, nil)
    JR.put(this, :name, nil)
    JR.put(this, :basketName, nil)
    JR.put(this, :homeHostName, nil)
    JR.put(this, :homeHostNamePath, nil)
    JR.put(this, :hostName, nil)
    JR.put(this, :hostNamePath, nil)
    JR.put(this, :testHomeHostName, nil)
    JR.put(this, :testHomeHostNamePath, nil)
    JR.put(this, :testHostName, nil)
    JR.put(this, :testHostNamePath, nil)
    JR.put(this, :imagePath, nil)
    JR.put(this, :staticPath, nil)
    JR.put(this, :categoryPath, nil)
    JR.put(this, :inventoryControl, nil)
    JR.put(this, :contextConfigurationInterface, nil)
    JR.put(this, :subStores, nil)
    JR.put(this, :tagLocation, nil)
    JR.put(this, :packageLocation, nil)
    JR.put(this, :ftp, nil)
    JR.put(this, :ftpPath, nil)
    JR.put(this, :ftpUserName, nil)
    JR.put(this, :ftpPassword, nil)
    JR.put(this, :testFtp, nil)
    JR.put(this, :testFtpPath, nil)
    JR.put(this, :testFtpUserName, nil)
    JR.put(this, :testFtpPassword, nil)
    JR.put(this, :timeCreated, nil)
    JR.put(this, :lastModified, nil)
    JR.put(this, :MINCHAR, 0)
    JR.put(this, :MINSTORENAMELENGTH, 0)
    JR.put(this, :MAXCHAR, 0)
    JR.put(this, :EMPTY_STRING, nil)
    JR.put(this, :ONE_EMPTY_STRING_ARRAY, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :directory, Directory.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :abPathUtil, AbPathUtil.jm_getInstance())
        JR.rput(this, :name, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
        JR.rput(this, :basketName, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
        JR.rput(this, :homeHostName, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
        JR.rput(this, :homeHostNamePath, JR.get(JR.get(this, :abPathUtil), :NO_ABPATH))
        JR.rput(this, :hostName, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
        JR.rput(this, :hostNamePath, JR.get(JR.get(this, :abPathUtil), :NO_ABPATH))
        JR.rput(this, :testHomeHostName, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
        JR.rput(this, :testHomeHostNamePath, JR.get(JR.get(this, :abPathUtil), :NO_ABPATH))
        JR.rput(this, :testHostName, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
        JR.rput(this, :testHostNamePath, JR.get(JR.get(this, :abPathUtil), :NO_ABPATH))
        JR.rput(this, :imagePath, JR.get(JR.get(this, :abPathUtil), :NO_ABPATH))
        JR.rput(this, :staticPath, JR.get(JR.get(this, :abPathUtil), :NO_ABPATH))
        JR.rput(this, :categoryPath, JR.get(JR.get(this, :abPathUtil), :NO_ABPATH))
        JR.rput(this, :inventoryControl, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
        
        JR.rput(this, :subStores, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
        JR.rput(this, :tagLocation, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
        JR.rput(this, :packageLocation, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
        JR.rput(this, :ftp, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
        JR.rput(this, :ftpPath, JR.get(JR.get(this, :abPathUtil), :NO_ABPATH))
        JR.rput(this, :ftpUserName, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
        JR.rput(this, :ftpPassword, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
        JR.rput(this, :testFtp, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
        JR.rput(this, :testFtpPath, JR.get(JR.get(this, :abPathUtil), :NO_ABPATH))
        JR.rput(this, :testFtpUserName, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
        JR.rput(this, :testFtpPassword, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
        JR.rput(this, :timeCreated, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
        JR.rput(this, :lastModified, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
        JR.put(this, :MINCHAR, 0)
        JR.put(this, :MINSTORENAMELENGTH, 1)
        JR.put(this, :MAXCHAR, 255)
        JR.rput(this, :EMPTY_STRING, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.rput(this, :ONE_EMPTY_STRING_ARRAY, JR.get(StringUtil.jm_getInstance(), :ONE_EMPTY_STRING_ARRAY))
    nil
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :contextConfigurationInterface, ContextConfiguration.jnew())
    end)
  end


  def jnew(p_request) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_request)
    this
  end

  def jinit(this, p_request) do
    cond do
      JR.instance_of(p_request, HttpServletRequest) -> jctor_N78379(this, p_request)
      true -> jctor_N78640(this, p_request)
    end
  end
  def jctors_1(), do: [{:jctor_N78379, [HttpServletRequest]}, {:jctor_N78640, [J.HashMap]}]


  def jctor_N78379(this, p_request) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        __MODULE__.jm_getFormData(this, JR.call(RequestParams.jnew(p_request), :jm_toHashMap, []))
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :EMAILLOGGING)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["TWB- needs update for adding and updating context configuration - currently defaults to admin context config", this, "StoreFront"])
        end
        JR.call(this, :jm_setContextConfigurationInterface, [JR.call(ContextConfigurationInterfaceFactory.jm_getInstance(), :jm_getInstance, ["Admin"])])
    end)
  end

  def jctor_N78640(this, p_hashMap) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        __MODULE__.jm_getFormData(this, p_hashMap)
        l_domDocumentString = JR.call(p_hashMap, :jm_get, [JR.get(StoreFrontData.jm_getInstance(), :CONFIGURATION)])
        if (l_domDocumentString == nil) do
            l_document = DomDocumentHelper.jm_create(l_domDocumentString)
            JR.call(this, :jm_setContextConfigurationInterface, [JR.call(ContextConfigurationInterfaceFactory.jm_getInstance(), :jm_getInstance, [l_document])])
        end
    end)
  end



  def jm_isColumn(this, p_columnName) when (is_binary(p_columnName) or is_nil(p_columnName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((JR.call(p_columnName, :jm_compareTo, [JR.get(StoreFrontData.jm_getInstance(), :NAME)]) == 0) || (JR.call(p_columnName, :jm_compareTo, [UserData.jstatic_MAINEMAIL()]) == 0)) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_createPath(this, p_key, p_hashMap) when (is_binary(p_key) or is_nil(p_key)) do
    _ = this
    AbPath.jnew(__MODULE__.jm_create(this, JR.get(this, :EMPTY_STRING), p_key, p_hashMap), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
  end


  def jm_createPath(this, p_append, p_key, p_hashMap) when (is_binary(p_append) or is_nil(p_append)) and (is_binary(p_key) or is_nil(p_key)) do
    _ = this
    AbPath.jnew(__MODULE__.jm_create(this, p_append, p_key, p_hashMap), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
  end


  def jm_get(this, p_key, p_hashMap) when (is_binary(p_key) or is_nil(p_key)) do
    _ = this
    __MODULE__.jm_create(this, JR.get(this, :EMPTY_STRING), p_key, p_hashMap)
  end


  def jm_create(this, p_append, p_key, p_hashMap) when (is_binary(p_append) or is_nil(p_append)) and (is_binary(p_key) or is_nil(p_key)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_path = JR.call(p_hashMap, :jm_get, [p_key])
        if JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [l_path]) do
            throw({:jreturn, JR.get(this, :EMPTY_STRING)})
        else
            if __MODULE__.jm_isColumn(this, l_path) do
                throw({:jreturn, JR.str(JR.call(p_hashMap, :jm_get, [l_path])) <> JR.str(p_append)})
            else
                throw({:jreturn, l_path})
            end
        end
    end)
  end


  def jm_getFormData(this, p_storeHashMap) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_storeFrontData = StoreFrontData.jm_getInstance()
        JR.rput(this, :name, JR.call(p_storeHashMap, :jm_get, [JR.get(l_storeFrontData, :NAME)]))
        JR.rput(this, :basketName, JR.call(p_storeHashMap, :jm_get, [JR.get(l_storeFrontData, :NAME)]))
        JR.rput(this, :homeHostName, JR.call(p_storeHashMap, :jm_get, [JR.get(l_storeFrontData, :HOMEHOSTNAME)]))
        JR.rput(this, :homeHostNamePath, __MODULE__.jm_createPath(this, JR.get(l_storeFrontData, :HOMEHOSTNAMEPATH), p_storeHashMap))
        JR.rput(this, :hostName, JR.call(p_storeHashMap, :jm_get, [JR.get(l_storeFrontData, :HOSTNAME)]))
        JR.rput(this, :hostNamePath, __MODULE__.jm_createPath(this, JR.get(l_storeFrontData, :HOSTNAMEPATH), p_storeHashMap))
        JR.rput(this, :testHomeHostName, JR.call(p_storeHashMap, :jm_get, [JR.get(l_storeFrontData, :TESTHOMEHOSTNAME)]))
        JR.rput(this, :testHomeHostNamePath, __MODULE__.jm_createPath(this, JR.get(l_storeFrontData, :TESTHOMEHOSTNAMEPATH), p_storeHashMap))
        JR.rput(this, :testHostName, JR.call(p_storeHashMap, :jm_get, [JR.get(l_storeFrontData, :TESTHOSTNAME)]))
        JR.rput(this, :testHostNamePath, __MODULE__.jm_createPath(this, JR.get(l_storeFrontData, :TESTHOSTNAMEPATH), p_storeHashMap))
        JR.rput(this, :imagePath, __MODULE__.jm_createPath(this, StoreFront.jstatic_RESOURCES(), JR.get(l_storeFrontData, :IMAGEPATH), p_storeHashMap))
        JR.rput(this, :staticPath, __MODULE__.jm_createPath(this, " Products" <> JR.str(JR.get(AbPathData.jm_getInstance(), :SEPARATOR)), JR.get(l_storeFrontData, :STATICPATH), p_storeHashMap))
        JR.rput(this, :categoryPath, __MODULE__.jm_createPath(this, StoreFront.jstatic_RESOURCES(), JR.get(l_storeFrontData, :CATEGORYPATH), p_storeHashMap))
        JR.rput(this, :inventoryControl, JR.call(p_storeHashMap, :jm_get, [JR.get(l_storeFrontData, :INVENTORYCONTROL)]))
        JR.rput(this, :subStores, JR.call(p_storeHashMap, :jm_get, [JR.get(l_storeFrontData, :SUBSTORES)]))
        JR.rput(this, :tagLocation, JR.call(p_storeHashMap, :jm_get, [JR.get(l_storeFrontData, :TAGLOCATION)]))
        JR.rput(this, :packageLocation, JR.call(p_storeHashMap, :jm_get, [JR.get(l_storeFrontData, :PACKAGELOCATION)]))
        JR.rput(this, :ftp, JR.call(p_storeHashMap, :jm_get, [JR.get(l_storeFrontData, :FTP)]))
        JR.rput(this, :ftpPath, __MODULE__.jm_createPath(this, JR.get(l_storeFrontData, :FTPPATH), p_storeHashMap))
        JR.rput(this, :ftpUserName, JR.call(p_storeHashMap, :jm_get, [JR.get(l_storeFrontData, :FTPUSERNAME)]))
        JR.rput(this, :ftpPassword, JR.call(p_storeHashMap, :jm_get, [JR.get(l_storeFrontData, :FTPPASSWORD)]))
        JR.rput(this, :testFtp, JR.call(p_storeHashMap, :jm_get, [JR.get(l_storeFrontData, :TESTFTP)]))
        JR.rput(this, :testFtpPath, __MODULE__.jm_createPath(this, JR.get(l_storeFrontData, :TESTFTPPATH), p_storeHashMap))
        JR.rput(this, :testFtpUserName, JR.call(p_storeHashMap, :jm_get, [JR.get(l_storeFrontData, :TESTFTPUSERNAME)]))
        JR.rput(this, :testFtpPassword, JR.call(p_storeHashMap, :jm_get, [JR.get(l_storeFrontData, :TESTFTPPASSWORD)]))
        JR.rput(this, :timeCreated, JR.call(p_storeHashMap, :jm_get, [JR.get(EntryData.jm_getInstance(), :TIMECREATED)]))
        JR.rput(this, :lastModified, JR.call(p_storeHashMap, :jm_get, [JR.get(EntryData.jm_getInstance(), :LASTMODIFIED)]))
    end)
  end


  def jm_isNameValid(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if !JR.call(StringValidationUtil.jm_getInstance(), :jm_isValidRequired, [JR.get(this, :name), JR.get(this, :MINSTORENAMELENGTH), JR.get(this, :MAXCHAR)]) do
            throw({:jreturn, false})
        else
            JR.lset(f, :isEscapedCharactersContained, false)
            l_storeNameEscaped = StringEscapeUtils.jm_escapeHtml3(JR.get(this, :name))
            if (JR.call(JR.get(this, :name), :jm_compareTo, [l_storeNameEscaped]) != 0) do
                JR.lset(f, :isEscapedCharactersContained, true)
            end
            l_stringValidationUtil = StringValidationUtil.jm_getInstance()
            JR.lset(f, :isSpacesContained, false)
            if JR.call(l_stringValidationUtil, :jm_containsSpaces, [JR.get(this, :name)]) do
                JR.lset(f, :isSpacesContained, true)
            end
            if (JR.lget(f, :isSpacesContained) || JR.lget(f, :isEscapedCharactersContained)) do
                l_hashMap = SpecialCharacterUtil.jm_getHashMap()
                JR.call(l_hashMap, :jm_put, [JR.afrom([JR.get(CommonSeps.jm_getInstance(), :SPACE)]), JR.get(this, :ONE_EMPTY_STRING_ARRAY)])
                JR.rput(this, :name, JR.call(Replace.jnew(l_hashMap), :jm_all, [JR.get(this, :name)]))
            end
        end
        throw({:jreturn, true})
    end)
  end


  def jm_isValid(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :valid, true)
        JR.lset(f, :valid, JR.call(this, :jm_isNameValid, []))
        l_stringValidationUtil = StringValidationUtil.jm_getInstance()
        if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.get(this, :basketName), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
            JR.lset(f, :valid, false)
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.get(this, :homeHostName), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
            JR.lset(f, :valid, false)
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidNotRequired, [JR.call(JR.get(this, :homeHostNamePath), :jm_toString, []), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
            JR.lset(f, :valid, false)
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.get(this, :hostName), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
            JR.lset(f, :valid, false)
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.call(JR.get(this, :hostNamePath), :jm_toString, []), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
            JR.lset(f, :valid, false)
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidNotRequired, [JR.get(this, :testHomeHostName), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
            JR.lset(f, :valid, false)
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidNotRequired, [JR.call(JR.get(this, :testHomeHostNamePath), :jm_toString, []), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
            JR.lset(f, :valid, false)
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidNotRequired, [JR.get(this, :testHostName), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
            JR.lset(f, :valid, false)
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidNotRequired, [JR.call(JR.get(this, :testHostNamePath), :jm_toString, []), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
            JR.lset(f, :valid, false)
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.call(JR.get(this, :imagePath), :jm_toString, []), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
            JR.lset(f, :valid, false)
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.call(JR.get(this, :staticPath), :jm_toString, []), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
            JR.lset(f, :valid, false)
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.call(JR.get(this, :categoryPath), :jm_toString, []), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
            JR.lset(f, :valid, false)
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.get(this, :inventoryControl), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
            JR.lset(f, :valid, false)
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidNotRequired, [JR.get(this, :subStores), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
            JR.lset(f, :valid, false)
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidNotRequired, [JR.get(this, :tagLocation), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
            JR.lset(f, :valid, false)
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.get(this, :packageLocation), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
            JR.lset(f, :valid, false)
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidNotRequired, [JR.get(this, :ftp), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
            JR.lset(f, :valid, false)
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidNotRequired, [JR.call(JR.get(this, :ftpPath), :jm_toString, []), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
            JR.lset(f, :valid, false)
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidNotRequired, [JR.get(this, :ftpUserName), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
            JR.lset(f, :valid, false)
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidNotRequired, [JR.get(this, :ftpPassword), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
            JR.lset(f, :valid, false)
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidNotRequired, [JR.get(this, :testFtp), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
            JR.lset(f, :valid, false)
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidNotRequired, [JR.call(JR.get(this, :testFtpPath), :jm_toString, []), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
            JR.lset(f, :valid, false)
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidNotRequired, [JR.get(this, :testFtpUserName), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
            JR.lset(f, :valid, false)
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidNotRequired, [JR.get(this, :testFtpPassword), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
            JR.lset(f, :valid, false)
        end
        if (JR.call(JR.lget(f, :valid), :jm_booleanValue, []) == true) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_nameValidationInfo(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringValidationUtil = StringValidationUtil.jm_getInstance()
        if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.get(this, :name), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, ["Name is invalid. Must be < "])
            JR.call(l_stringBuffer, :jm_appendint, [JR.get(this, :MAXCHAR)])
            JR.call(l_stringBuffer, :jm_append, [" and > 0 characters.<br>"])
            throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
        end
        throw({:jreturn, JR.get(this, :EMPTY_STRING)})
    end)
  end


  def jm_validationInfo(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_stringValidationUtil = StringValidationUtil.jm_getInstance()
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_nameValidationInfo, [])])
            if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.get(this, :basketName), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
                JR.call(l_stringBuffer, :jm_append, ["Basket name is invalid. Must be < "])
                JR.call(l_stringBuffer, :jm_appendint, [JR.get(this, :MAXCHAR)])
                JR.call(l_stringBuffer, :jm_append, [" and > 0 characters.<br>"])
            end
            if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.get(this, :homeHostName), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
                JR.call(l_stringBuffer, :jm_append, ["Home host name is invalid. Must be < "])
                JR.call(l_stringBuffer, :jm_appendint, [JR.get(this, :MAXCHAR)])
                JR.call(l_stringBuffer, :jm_append, [" and > 0 characters.<br>"])
            end
            if !JR.call(l_stringValidationUtil, :jm_isValidNotRequired, [JR.call(JR.get(this, :homeHostNamePath), :jm_toString, []), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
                JR.call(l_stringBuffer, :jm_append, ["Home host name path is invalid. Must be < "])
                JR.call(l_stringBuffer, :jm_appendint, [JR.get(this, :MAXCHAR)])
                JR.call(l_stringBuffer, :jm_append, [" and > 0 characters.<br>"])
            end
            if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.get(this, :hostName), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
                JR.call(l_stringBuffer, :jm_append, ["Host name is invalid. Must be < "])
                JR.call(l_stringBuffer, :jm_appendint, [JR.get(this, :MAXCHAR)])
                JR.call(l_stringBuffer, :jm_append, [" and > 0 characters.<br>"])
            end
            if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.call(JR.get(this, :hostNamePath), :jm_toString, []), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
                JR.call(l_stringBuffer, :jm_append, ["Host name path is invalid. Must be < "])
                JR.call(l_stringBuffer, :jm_appendint, [JR.get(this, :MAXCHAR)])
                JR.call(l_stringBuffer, :jm_append, [" and > 0 characters.<br>"])
            end
            if !JR.call(l_stringValidationUtil, :jm_isValidNotRequired, [JR.get(this, :testHomeHostName), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
                JR.call(l_stringBuffer, :jm_append, ["Test home host name is invalid. Must be < " <> JR.str(JR.get(this, :MAXCHAR)) <> " and > 0 characters.<br>"])
            end
            if !JR.call(l_stringValidationUtil, :jm_isValidNotRequired, [JR.call(JR.get(this, :testHomeHostNamePath), :jm_toString, []), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
                JR.call(l_stringBuffer, :jm_append, ["Test home host name path is invalid. Must be < " <> JR.str(JR.get(this, :MAXCHAR)) <> " and > 0 characters.<br>"])
            end
            if !JR.call(l_stringValidationUtil, :jm_isValidNotRequired, [JR.get(this, :testHostName), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
                JR.call(l_stringBuffer, :jm_append, ["Test host name is invalid. Must be < " <> JR.str(JR.get(this, :MAXCHAR)) <> " and > 0 characters.<br>"])
            end
            if !JR.call(l_stringValidationUtil, :jm_isValidNotRequired, [JR.call(JR.get(this, :testHostNamePath), :jm_toString, []), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
                JR.call(l_stringBuffer, :jm_append, ["Test host name path is invalid. Must be < " <> JR.str(JR.get(this, :MAXCHAR)) <> " and > 0 characters.<br>"])
            end
            if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.call(JR.get(this, :imagePath), :jm_toString, []), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
                JR.call(l_stringBuffer, :jm_append, ["Image path is invalid. Must be < " <> JR.str(JR.get(this, :MAXCHAR)) <> " and > 0 characters.<br>"])
            end
            if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.call(JR.get(this, :staticPath), :jm_toString, []), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
                JR.call(l_stringBuffer, :jm_append, ["Static path is invalid. Must be < " <> JR.str(JR.get(this, :MAXCHAR)) <> " and > 0 characters.<br>"])
            end
            if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.call(JR.get(this, :categoryPath), :jm_toString, []), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
                JR.call(l_stringBuffer, :jm_append, ["Category path is invalid. Must be < " <> JR.str(JR.get(this, :MAXCHAR)) <> " and > 0 characters.<br>"])
            end
            if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.get(this, :inventoryControl), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
                JR.call(l_stringBuffer, :jm_append, ["Inventory control is invalid. Must be < " <> JR.str(JR.get(this, :MAXCHAR)) <> " and > 0 characters.<br>"])
            end
            if !JR.call(l_stringValidationUtil, :jm_isValidNotRequired, [JR.get(this, :subStores), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
                JR.call(l_stringBuffer, :jm_append, ["Sub stores is invalid. Must be < " <> JR.str(JR.get(this, :MAXCHAR)) <> " and > 0 characters.<br>"])
            end
            if !JR.call(l_stringValidationUtil, :jm_isValidNotRequired, [JR.get(this, :tagLocation), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
                JR.call(l_stringBuffer, :jm_append, ["Tag location is invalid. Must be < " <> JR.str(JR.get(this, :MAXCHAR)) <> " and > 0 characters.<br>"])
            end
            if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.get(this, :packageLocation), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
                JR.call(l_stringBuffer, :jm_append, ["Package location is invalid. Must be < " <> JR.str(JR.get(this, :MAXCHAR)) <> " and > 0 characters.<br>"])
            end
            if !JR.call(l_stringValidationUtil, :jm_isValidNotRequired, [JR.get(this, :ftp), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
                JR.call(l_stringBuffer, :jm_append, ["Ftp is invalid. Must be < " <> JR.str(JR.get(this, :MAXCHAR)) <> " and > 0 characters.<br>"])
            end
            if !JR.call(l_stringValidationUtil, :jm_isValidNotRequired, [JR.call(JR.get(this, :ftpPath), :jm_toString, []), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
                JR.call(l_stringBuffer, :jm_append, ["Ftp path is invalid. Must be < " <> JR.str(JR.get(this, :MAXCHAR)) <> " and > 0 characters.<br>"])
            end
            if !JR.call(l_stringValidationUtil, :jm_isValidNotRequired, [JR.get(this, :ftpUserName), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
                JR.call(l_stringBuffer, :jm_append, ["Ftp username is invalid. Must be < " <> JR.str(JR.get(this, :MAXCHAR)) <> " and > 0 characters.<br>"])
            end
            if !JR.call(l_stringValidationUtil, :jm_isValidNotRequired, [JR.get(this, :ftpPassword), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
                JR.call(l_stringBuffer, :jm_append, ["Ftp password is invalid. Must be < " <> JR.str(JR.get(this, :MAXCHAR)) <> " and > 0 characters.<br>"])
            end
            if !JR.call(l_stringValidationUtil, :jm_isValidNotRequired, [JR.get(this, :testFtp), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
                JR.call(l_stringBuffer, :jm_append, ["Test ftp is invalid. Must be < " <> JR.str(JR.get(this, :MAXCHAR)) <> " and > 0 characters.<br>"])
            end
            if !JR.call(l_stringValidationUtil, :jm_isValidNotRequired, [JR.call(JR.get(this, :testFtpPath), :jm_toString, []), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
                JR.call(l_stringBuffer, :jm_append, ["Test ftp Path is invalid. Must be < " <> JR.str(JR.get(this, :MAXCHAR)) <> " and > 0 characters.<br>"])
            end
            if !JR.call(l_stringValidationUtil, :jm_isValidNotRequired, [JR.get(this, :testFtpUserName), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
                JR.call(l_stringBuffer, :jm_append, ["Test ftp username is invalid. Must be < " <> JR.str(JR.get(this, :MAXCHAR)) <> " and > 0 characters.<br>"])
            end
            if !JR.call(l_stringValidationUtil, :jm_isValidNotRequired, [JR.get(this, :testFtpPassword), JR.get(this, :MINCHAR), JR.get(this, :MAXCHAR)]) do
                JR.call(l_stringBuffer, :jm_append, ["Test ftp password is invalid. Must be < " <> JR.str(JR.get(this, :MAXCHAR)) <> " and > 0 characters.<br>"])
            end
            throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Failed to generate validation error info", this, "validationInfo()", JR.lget(f, :e)])
            end
            throw({:jreturn, "Error Validating Form"})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getTestHtmlPath(this) do
    _ = this
    JR.add(URLGLOBALS.jm_getTestHtmlPath(), JR.call(this, :jm_getCurrentHostNamePath, []))
  end


  def jm_getCurrentHostName(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :location, JR.get(this, :EMPTY_STRING))
        if URLGLOBALS.jm_isTestingMode() do
            JR.lset(f, :location, JR.call(this, :jm_getTestHostName, []))
        else
            JR.lset(f, :location, JR.call(this, :jm_getHostName, []))
        end
        throw({:jreturn, JR.lget(f, :location)})
    end)
  end


  def jm_getCurrentHostNamePath(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :location, JR.get(this, :EMPTY_STRING))
        if URLGLOBALS.jm_isTestingMode() do
            JR.lset(f, :location, JR.call(this, :jm_getTestHostNamePath, []))
        else
            JR.lset(f, :location, JR.call(this, :jm_getHostNamePath, []))
        end
        throw({:jreturn, JR.lget(f, :location)})
    end)
  end


  def jm_getCurrentHomeHostName(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :location, JR.get(this, :EMPTY_STRING))
        if URLGLOBALS.jm_isTestingMode() do
            JR.lset(f, :location, JR.call(this, :jm_getTestHomeHostName, []))
        else
            JR.lset(f, :location, JR.call(this, :jm_getHomeHostName, []))
        end
        throw({:jreturn, JR.lget(f, :location)})
    end)
  end


  def jm_getCurrentHomeHostNamePath(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :location, JR.get(this, :EMPTY_STRING))
        if URLGLOBALS.jm_isTestingMode() do
            JR.lset(f, :location, JR.call(this, :jm_getTestHomeHostNamePath, []))
        else
            JR.lset(f, :location, JR.call(this, :jm_getHomeHostNamePath, []))
        end
        throw({:jreturn, JR.lget(f, :location)})
    end)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end


  def jm_getBasketName(this) do
    _ = this
    JR.get(this, :basketName)
  end


  def jm_getHomeHostName(this) do
    _ = this
    JR.get(this, :homeHostName)
  end


  def jm_getHomeHostNamePath(this) do
    _ = this
    JR.call(JR.get(this, :homeHostNamePath), :jm_toString, [])
  end


  def jm_getHostName(this) do
    _ = this
    JR.get(this, :hostName)
  end


  def jm_getHostNamePath(this) do
    _ = this
    JR.call(JR.get(this, :hostNamePath), :jm_toString, [])
  end


  def jm_getTestHomeHostName(this) do
    _ = this
    JR.get(this, :testHomeHostName)
  end


  def jm_getTestHomeHostNamePath(this) do
    _ = this
    JR.call(JR.get(this, :testHomeHostNamePath), :jm_toString, [])
  end


  def jm_getTestHostName(this) do
    _ = this
    JR.get(this, :testHostName)
  end


  def jm_getTestHostNamePath(this) do
    _ = this
    JR.call(JR.get(this, :testHostNamePath), :jm_toString, [])
  end


  def jm_getStaticPath(this) do
    _ = this
    JR.call(JR.get(this, :staticPath), :jm_toString, [])
  end


  def jm_getCategoryPath(this) do
    _ = this
    JR.call(JR.get(this, :categoryPath), :jm_toString, [])
  end


  def jm_getInventoryControl(this) do
    _ = this
    JR.get(this, :inventoryControl)
  end


  def jm_getSubStores(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_tokenizer = Tokenizer.jnew(JR.get(CommonSeps.jm_getInstance(), :SEMICOLON))
            l_subStoreVector = JR.call(l_tokenizer, :jm_getTokensFromString, [JR.get(this, :subStores), BasicArrayListD.jnew()])
            throw({:jreturn, l_subStoreVector})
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


  def jm_getTagLocation(this) do
    _ = this
    JR.get(this, :tagLocation)
  end


  def jm_getPackageLocation(this) do
    _ = this
    JR.get(this, :packageLocation)
  end


  def jm_getFtp(this) do
    _ = this
    JR.get(this, :ftp)
  end


  def jm_getFtpUserName(this) do
    _ = this
    JR.get(this, :ftpUserName)
  end


  def jm_getFtpPassword(this) do
    _ = this
    JR.get(this, :ftpPassword)
  end


  def jm_getTestFtp(this) do
    _ = this
    JR.get(this, :testFtp)
  end


  def jm_getTestFtpUserName(this) do
    _ = this
    JR.get(this, :testFtpUserName)
  end


  def jm_getTestFtpPassword(this) do
    _ = this
    JR.get(this, :testFtpPassword)
  end


  def jm_getFtpPath(this) do
    _ = this
    JR.call(JR.get(this, :ftpPath), :jm_toString, [])
  end


  def jm_getTestFtpPath(this) do
    _ = this
    JR.call(JR.get(this, :testFtpPath), :jm_toString, [])
  end


  def jm_getTimeCreated(this) do
    _ = this
    JR.get(this, :timeCreated)
  end


  def jm_getLastModified(this) do
    _ = this
    JR.get(this, :lastModified)
  end


  def jm_setName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :name, p_value)
    end)
  end


  def jm_setBasketName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :basketName, p_value)
    end)
  end


  def jm_setHomeHostName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :homeHostName, p_value)
    end)
  end


  def jm_setHomeHostNamePath(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :homeHostNamePath, AbPath.jnew(p_value, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)))
    end)
  end


  def jm_setHostName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :hostName, p_value)
    end)
  end


  def jm_setHostNamePath(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :hostNamePath, AbPath.jnew(p_value, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)))
    end)
  end


  def jm_setTestHomeHostName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :testHomeHostName, p_value)
    end)
  end


  def jm_setTestHomeHostNamePath(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :testHomeHostNamePath, AbPath.jnew(p_value, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)))
    end)
  end


  def jm_setTestHostName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :testHostName, p_value)
    end)
  end


  def jm_setTestHostNamePath(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :testHostNamePath, AbPath.jnew(p_value, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)))
    end)
  end


  def jm_setImagePath(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :imagePath, AbPath.jnew(p_value, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)))
    end)
  end


  def jm_setStaticPath(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :staticPath, AbPath.jnew(p_value, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)))
    end)
  end


  def jm_setCategoryPath(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :categoryPath, AbPath.jnew(p_value, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)))
    end)
  end


  def jm_setSubStores(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :subStores, p_value)
    end)
  end


  def jm_setTagLocation(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :tagLocation, p_value)
    end)
  end


  def jm_setPackageLocation(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :packageLocation, p_value)
    end)
  end


  def jm_setInventoryControl(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :inventoryControl, p_value)
    end)
  end


  def jm_getPackageLocation(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :packageLocation, p_value)
    end)
  end


  def jm_setFtp(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :ftp, p_value)
    end)
  end


  def jm_setFtpUserName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :ftpUserName, p_value)
    end)
  end


  def jm_setFtpPassword(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :ftpPassword, p_value)
    end)
  end


  def jm_setTestFtp(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :testFtp, p_value)
    end)
  end


  def jm_setTestFtpUserName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :testFtpUserName, p_value)
    end)
  end


  def jm_setTestFtpPassword(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :testFtpPassword, p_value)
    end)
  end


  def jm_setTimeCreated(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :timeCreated, p_value)
    end)
  end


  def jm_setLastModified(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :lastModified, p_value)
    end)
  end


  def jm_setFtpPath(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :ftpPath, AbPath.jnew(p_value, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)))
    end)
  end


  def jm_setTestFtpPath(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :testFtpPath, AbPath.jnew(p_value, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)))
    end)
  end


  def jm_createDirectories(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_storeAbPath = AbPath.jnew(JR.str(URLGLOBALS.jm_getWebappPath()) <> JR.str(JR.call(this, :jm_getCurrentHomeHostNamePath, [])), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        if !JR.call(JR.get(this, :directory), :jm_create, [l_storeAbPath]) do
            throw({:jreturn, false})
        end
        if !JR.call(JR.get(this, :directory), :jm_create, [AbPath.jnew(JR.add(l_storeAbPath, JR.call(this, :jm_getCategoryPath, [])), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))]) do
            throw({:jreturn, false})
        end
        if !JR.call(JR.get(this, :directory), :jm_create, [AbPath.jnew(JR.add(l_storeAbPath, JR.call(this, :jm_getStaticPath, [])), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))]) do
            throw({:jreturn, false})
        end
        throw({:jreturn, true})
    end)
  end


  def jm_install(this, p_current, p_total) when is_integer(p_current) and is_integer(p_total) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if !__MODULE__.jm_createDirectories(this) do
                throw({:jexception, JR.exception("Exception", "Unable to create store directories")})
            end
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
            JR.call(l_stringBuffer, :jm_append, [URLGLOBALS.jm_getMainPath()])
            JR.call(l_stringBuffer, :jm_append, [JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance(), :XSLPATH)])
            l_viewPath = JR.call(l_stringBuffer, :jm_toString, [])
            JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
            JR.call(l_stringBuffer, :jm_append, [l_viewPath])
            JR.call(l_stringBuffer, :jm_append, [JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance(), :INSTALLPATH)])
            l_fromDirectoryAbPath = AbPath.jnew(JR.call(l_stringBuffer, :jm_toString, []), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
            JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
            JR.call(l_stringBuffer, :jm_append, [l_viewPath])
            JR.call(l_stringBuffer, :jm_append, ["special"])
            JR.call(l_stringBuffer, :jm_append, [JR.get(AbPathData.jm_getInstance(), :SEPARATOR)])
            l_fromSpecialDirectoryAbPath = AbPath.jnew(JR.call(l_stringBuffer, :jm_toString, []), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
            JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
            JR.call(l_stringBuffer, :jm_append, [l_viewPath])
            JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getName, [])])
            JR.call(l_stringBuffer, :jm_append, [JR.get(AbPathData.jm_getInstance(), :SEPARATOR)])
            l_toDirectoryAbPath = AbPath.jnew(JR.call(l_stringBuffer, :jm_toString, []), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
            if (p_current == 0) do
                if !JR.call(JR.get(this, :directory), :jm_create, [l_toDirectoryAbPath]) do
                    throw({:jexception, JR.exception("Exception", "Unable to create store view directory: " <> JR.str(JR.call(l_toDirectoryAbPath, :jm_toString, [])))})
                end
            end
            l_viewTotal = div((JR.int32(p_total * 85)), 100)
            l_installTotal = div((JR.int32(p_total * 93)), 100)
            if (p_current < l_viewTotal) do
                l_file = AbFile.jm_createAbFileFromAbPath(l_fromSpecialDirectoryAbPath)
                if JR.call(l_file, :jm_isDirectory, []) do
                    l_halfViewTotal = div(l_viewTotal, 2)
                    if (p_current < l_halfViewTotal) do
                        __MODULE__.jm_installViews(this, l_fromSpecialDirectoryAbPath, l_toDirectoryAbPath, p_current, l_halfViewTotal)
                    else
                        if (p_current < l_viewTotal) do
                        __MODULE__.jm_installViews(this, l_fromDirectoryAbPath, l_toDirectoryAbPath, JR.int32(p_current - l_halfViewTotal), JR.int32(l_viewTotal - l_halfViewTotal))
                    end
                    end
                else
                    __MODULE__.jm_installViews(this, l_fromDirectoryAbPath, l_toDirectoryAbPath, p_current, l_viewTotal)
                end
            else
                if (p_current < l_installTotal) do
                __MODULE__.jm_installResources(this, l_fromDirectoryAbPath, JR.int32(p_current - l_viewTotal), JR.int32(l_installTotal - l_viewTotal))
            else
                __MODULE__.jm_installMedia(this, l_fromDirectoryAbPath, JR.int32(p_current - l_installTotal), JR.int32(p_total - l_installTotal))
            end
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "install()", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_installViews(this, p_fromDirectoryAbPath, p_toDirectoryAbPath, p_current, p_total) when is_integer(p_current) and is_integer(p_total) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(FileUtil.jm_getInstance(), :jm_copyDirectoryPortion, [p_fromDirectoryAbPath, p_toDirectoryAbPath, true, false, p_current, p_total])
    end)
  end


  def jm_installResources(this, p_fromDirectoryAbPath, p_current, p_total) when is_integer(p_current) and is_integer(p_total) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_fromDirectoryAbPath, :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(AbPathData.jm_getInstance(), :SEPARATOR)])
        JR.call(l_stringBuffer, :jm_append, ["Resources"])
        JR.call(l_stringBuffer, :jm_append, [JR.get(AbPathData.jm_getInstance(), :SEPARATOR)])
        l_installCategoryAbPath = AbPath.jnew(JR.call(l_stringBuffer, :jm_toString, []), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
        JR.call(l_stringBuffer, :jm_append, [URLGLOBALS.jm_getMainPath()])
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getCurrentHomeHostNamePath, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(AbPathData.jm_getInstance(), :SEPARATOR)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getCategoryPath, [])])
        l_categoryAbPath = AbPath.jnew(JR.call(l_stringBuffer, :jm_toString, []), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.call(FileUtil.jm_getInstance(), :jm_copyDirectoryPortion, [l_installCategoryAbPath, l_categoryAbPath, true, false, p_current, p_total])
    end)
  end


  def jm_installMedia(this, p_fromDirectoryAbPath, p_current, p_total) when is_integer(p_current) and is_integer(p_total) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_fromDirectoryAbPath, :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(AbPathData.jm_getInstance(), :SEPARATOR)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance(), :TEMPLATEPATH)])
        JR.call(l_stringBuffer, :jm_append, ["images"])
        JR.call(l_stringBuffer, :jm_append, [JR.get(AbPathData.jm_getInstance(), :SEPARATOR)])
        l_viewStoreImagesDirectoryAbPath = AbPath.jnew(JR.call(l_stringBuffer, :jm_toString, []), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        l_storeAbPath = AbPath.jnew(JR.str(URLGLOBALS.jm_getWebappPath()) <> JR.str(JR.call(this, :jm_getCurrentHomeHostNamePath, [])), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.call(FileUtil.jm_getInstance(), :jm_copyDirectoryPortion, [l_viewStoreImagesDirectoryAbPath, l_storeAbPath, true, false, p_current, p_total])
    end)
  end


  def jm_toVector(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_dataVector = BasicArrayListD.jnew()
        JR.call(l_dataVector, :jm_add, [JR.get(this, :name)])
        JR.call(l_dataVector, :jm_add, [JR.get(this, :homeHostName)])
        JR.call(l_dataVector, :jm_add, [JR.call(JR.get(this, :homeHostNamePath), :jm_toString, [])])
        JR.call(l_dataVector, :jm_add, [JR.get(this, :hostName)])
        JR.call(l_dataVector, :jm_add, [JR.call(JR.get(this, :hostNamePath), :jm_toString, [])])
        JR.call(l_dataVector, :jm_add, [JR.get(this, :testHomeHostName)])
        JR.call(l_dataVector, :jm_add, [JR.call(JR.get(this, :testHomeHostNamePath), :jm_toString, [])])
        JR.call(l_dataVector, :jm_add, [JR.get(this, :testHostName)])
        JR.call(l_dataVector, :jm_add, [JR.call(JR.get(this, :testHostNamePath), :jm_toString, [])])
        JR.call(l_dataVector, :jm_add, [JR.call(JR.get(this, :imagePath), :jm_toString, [])])
        JR.call(l_dataVector, :jm_add, [JR.call(JR.get(this, :staticPath), :jm_toString, [])])
        JR.call(l_dataVector, :jm_add, [JR.call(JR.get(this, :categoryPath), :jm_toString, [])])
        JR.call(l_dataVector, :jm_add, [JR.get(this, :inventoryControl)])
        l_contextConfigurationDomDocumentMapping = ContextConfigurationDomDocumentMapping.jnew(JR.call(this, :jm_getContextConfigurationInterface, []))
        JR.call(l_dataVector, :jm_add, [JR.call(l_contextConfigurationDomDocumentMapping, :jm_toDomDocumentString, [])])
        JR.call(l_dataVector, :jm_add, [JR.get(this, :subStores)])
        JR.call(l_dataVector, :jm_add, [JR.get(this, :tagLocation)])
        JR.call(l_dataVector, :jm_add, [JR.get(this, :packageLocation)])
        JR.call(l_dataVector, :jm_add, [JR.get(this, :ftp)])
        JR.call(l_dataVector, :jm_add, [JR.call(JR.get(this, :ftpPath), :jm_toString, [])])
        JR.call(l_dataVector, :jm_add, [JR.get(this, :ftpUserName)])
        JR.call(l_dataVector, :jm_add, [JR.get(this, :ftpPassword)])
        JR.call(l_dataVector, :jm_add, [JR.get(this, :testFtp)])
        JR.call(l_dataVector, :jm_add, [JR.call(JR.get(this, :testFtpPath), :jm_toString, [])])
        JR.call(l_dataVector, :jm_add, [JR.get(this, :testFtpUserName)])
        JR.call(l_dataVector, :jm_add, [JR.get(this, :testFtpPassword)])
        l_calendar = J.Calendar.jm_getInstance()
        l_time = JR.new_string(JR.call(JR.call(l_calendar, :jm_getTimeInMillis, []), :jm_toString, []))
        JR.call(l_dataVector, :jm_add, [l_time])
        JR.call(l_dataVector, :jm_add, [l_time])
        throw({:jreturn, l_dataVector})
    end)
  end


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_storeFrontData = StoreFrontData.jm_getInstance()
        l_dataHashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_dataHashMap, :jm_put, [JR.get(l_storeFrontData, :NAME), JR.get(this, :name)])
        JR.call(l_dataHashMap, :jm_put, [JR.get(l_storeFrontData, :HOMEHOSTNAME), JR.get(this, :homeHostName)])
        JR.call(l_dataHashMap, :jm_put, [JR.get(l_storeFrontData, :HOMEHOSTNAMEPATH), JR.call(JR.get(this, :homeHostNamePath), :jm_toString, [])])
        JR.call(l_dataHashMap, :jm_put, [JR.get(l_storeFrontData, :HOSTNAME), JR.get(this, :hostName)])
        JR.call(l_dataHashMap, :jm_put, [JR.get(l_storeFrontData, :HOSTNAMEPATH), JR.call(JR.get(this, :hostNamePath), :jm_toString, [])])
        JR.call(l_dataHashMap, :jm_put, [JR.get(l_storeFrontData, :TESTHOMEHOSTNAME), JR.get(this, :testHomeHostName)])
        JR.call(l_dataHashMap, :jm_put, [JR.get(l_storeFrontData, :TESTHOMEHOSTNAMEPATH), JR.call(JR.get(this, :testHomeHostNamePath), :jm_toString, [])])
        JR.call(l_dataHashMap, :jm_put, [JR.get(l_storeFrontData, :TESTHOSTNAME), JR.get(this, :testHostName)])
        JR.call(l_dataHashMap, :jm_put, [JR.get(l_storeFrontData, :TESTHOSTNAMEPATH), JR.call(JR.get(this, :testHostNamePath), :jm_toString, [])])
        JR.call(l_dataHashMap, :jm_put, [JR.get(l_storeFrontData, :IMAGEPATH), JR.call(JR.get(this, :imagePath), :jm_toString, [])])
        JR.call(l_dataHashMap, :jm_put, [JR.get(l_storeFrontData, :STATICPATH), JR.call(JR.get(this, :staticPath), :jm_toString, [])])
        JR.call(l_dataHashMap, :jm_put, [JR.get(l_storeFrontData, :CATEGORYPATH), JR.call(JR.get(this, :categoryPath), :jm_toString, [])])
        JR.call(l_dataHashMap, :jm_put, [JR.get(l_storeFrontData, :INVENTORYCONTROL), JR.get(this, :inventoryControl)])
        l_contextConfigurationDomDocumentMapping = ContextConfigurationDomDocumentMapping.jnew(JR.call(this, :jm_getContextConfigurationInterface, []))
        JR.call(l_dataHashMap, :jm_put, [JR.get(l_storeFrontData, :CONFIGURATION), JR.call(l_contextConfigurationDomDocumentMapping, :jm_toDomDocumentString, [])])
        JR.call(l_dataHashMap, :jm_put, [JR.get(l_storeFrontData, :SUBSTORES), JR.get(this, :subStores)])
        JR.call(l_dataHashMap, :jm_put, [JR.get(l_storeFrontData, :TAGLOCATION), JR.get(this, :tagLocation)])
        JR.call(l_dataHashMap, :jm_put, [JR.get(l_storeFrontData, :PACKAGELOCATION), JR.get(this, :packageLocation)])
        JR.call(l_dataHashMap, :jm_put, [JR.get(l_storeFrontData, :FTP), JR.get(this, :ftp)])
        JR.call(l_dataHashMap, :jm_put, [JR.get(l_storeFrontData, :FTPPATH), JR.call(JR.get(this, :ftpPath), :jm_toString, [])])
        JR.call(l_dataHashMap, :jm_put, [JR.get(l_storeFrontData, :FTPUSERNAME), JR.get(this, :ftpUserName)])
        JR.call(l_dataHashMap, :jm_put, [JR.get(l_storeFrontData, :FTPPASSWORD), JR.get(this, :ftpPassword)])
        JR.call(l_dataHashMap, :jm_put, [JR.get(l_storeFrontData, :TESTFTP), JR.get(this, :testFtp)])
        JR.call(l_dataHashMap, :jm_put, [JR.get(l_storeFrontData, :TESTFTPPATH), JR.call(JR.get(this, :testFtpPath), :jm_toString, [])])
        JR.call(l_dataHashMap, :jm_put, [JR.get(l_storeFrontData, :TESTFTPUSERNAME), JR.get(this, :testFtpUserName)])
        JR.call(l_dataHashMap, :jm_put, [JR.get(l_storeFrontData, :TESTFTPPASSWORD), JR.get(this, :testFtpPassword)])
        l_calendar = J.Calendar.jm_getInstance()
        l_time = JR.new_string(JR.call(JR.call(l_calendar, :jm_getTimeInMillis, []), :jm_toString, []))
        JR.call(l_dataHashMap, :jm_put, [JR.get(EntryData.jm_getInstance(), :LASTMODIFIED), l_time])
        throw({:jreturn, l_dataHashMap})
    end)
  end


  def jm_getKey(this) do
    _ = this
    JR.call(this, :jm_getName, [])
  end


  def jm_getContextConfigurationInterface(this) do
    _ = this
    JR.get(this, :contextConfigurationInterface)
  end


  def jm_setContextConfigurationInterface(this, p_contextConfigurationInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :contextConfigurationInterface, p_contextConfigurationInterface)
    end)
  end
end


