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
# package org.allbinary.business.context.modules.storefronts

defmodule BasicStoreFront do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [BasicStoreFrontInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :name, nil)
    JR.put(this, :userName, nil)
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
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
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
        nil
    end)
  end


  def jnew(p_storeHashMap) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_storeHashMap)
    this
  end

  def jinit(this, p_storeHashMap) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        l_storeFrontData = StoreFrontData.jm_getInstance()
        JR.rput(this, :name, JR.call(p_storeHashMap, :jm_get, [JR.get(l_storeFrontData, :NAME)]))
        JR.rput(this, :userName, JR.call(p_storeHashMap, :jm_get, [UserData.jstatic_USERNAME()]))
        JR.rput(this, :basketName, JR.call(p_storeHashMap, :jm_get, [JR.get(l_storeFrontData, :NAME)]))
        JR.rput(this, :homeHostName, JR.call(p_storeHashMap, :jm_get, [JR.get(l_storeFrontData, :HOMEHOSTNAME)]))
        JR.rput(this, :homeHostNamePath, JR.call(p_storeHashMap, :jm_get, [JR.get(l_storeFrontData, :HOMEHOSTNAMEPATH)]))
        JR.rput(this, :hostName, JR.call(p_storeHashMap, :jm_get, [JR.get(l_storeFrontData, :HOSTNAME)]))
        JR.rput(this, :hostNamePath, JR.call(p_storeHashMap, :jm_get, [JR.get(l_storeFrontData, :HOSTNAMEPATH)]))
        JR.rput(this, :testHomeHostName, JR.call(p_storeHashMap, :jm_get, [JR.get(l_storeFrontData, :TESTHOMEHOSTNAME)]))
        JR.rput(this, :testHomeHostNamePath, JR.call(p_storeHashMap, :jm_get, [JR.get(l_storeFrontData, :TESTHOMEHOSTNAMEPATH)]))
        JR.rput(this, :testHostName, JR.call(p_storeHashMap, :jm_get, [JR.get(l_storeFrontData, :TESTHOSTNAME)]))
        JR.rput(this, :testHostNamePath, JR.call(p_storeHashMap, :jm_get, [JR.get(l_storeFrontData, :TESTHOSTNAMEPATH)]))
        JR.rput(this, :imagePath, JR.call(p_storeHashMap, :jm_get, [JR.get(l_storeFrontData, :IMAGEPATH)]))
        JR.rput(this, :staticPath, JR.call(p_storeHashMap, :jm_get, [JR.get(l_storeFrontData, :STATICPATH)]))
        JR.rput(this, :categoryPath, JR.call(p_storeHashMap, :jm_get, [JR.get(l_storeFrontData, :CATEGORYPATH)]))
        JR.rput(this, :inventoryControl, JR.call(p_storeHashMap, :jm_get, [JR.get(l_storeFrontData, :INVENTORYCONTROL)]))
        JR.rput(this, :subStores, JR.call(p_storeHashMap, :jm_get, [JR.get(l_storeFrontData, :SUBSTORES)]))
        JR.rput(this, :tagLocation, JR.call(p_storeHashMap, :jm_get, [JR.get(l_storeFrontData, :TAGLOCATION)]))
        JR.rput(this, :packageLocation, JR.call(p_storeHashMap, :jm_get, [JR.get(l_storeFrontData, :PACKAGELOCATION)]))
        JR.rput(this, :ftp, JR.call(p_storeHashMap, :jm_get, [JR.get(l_storeFrontData, :FTP)]))
        JR.rput(this, :ftpPath, JR.call(p_storeHashMap, :jm_get, [JR.get(l_storeFrontData, :FTPPATH)]))
        JR.rput(this, :ftpUserName, JR.call(p_storeHashMap, :jm_get, [JR.get(l_storeFrontData, :FTPUSERNAME)]))
        JR.rput(this, :ftpPassword, JR.call(p_storeHashMap, :jm_get, [JR.get(l_storeFrontData, :FTPPASSWORD)]))
        JR.rput(this, :testFtp, JR.call(p_storeHashMap, :jm_get, [JR.get(l_storeFrontData, :TESTFTP)]))
        JR.rput(this, :testFtpPath, JR.call(p_storeHashMap, :jm_get, [JR.get(l_storeFrontData, :TESTFTPPATH)]))
        JR.rput(this, :testFtpUserName, JR.call(p_storeHashMap, :jm_get, [JR.get(l_storeFrontData, :TESTFTPUSERNAME)]))
        JR.rput(this, :testFtpPassword, JR.call(p_storeHashMap, :jm_get, [JR.get(l_storeFrontData, :TESTFTPPASSWORD)]))
        JR.rput(this, :timeCreated, JR.call(p_storeHashMap, :jm_get, [JR.get(EntryData.jm_getInstance(), :TIMECREATED)]))
        JR.rput(this, :lastModified, JR.call(p_storeHashMap, :jm_get, [JR.get(EntryData.jm_getInstance(), :LASTMODIFIED)]))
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
        JR.lset(f, :location, nil)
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
        JR.lset(f, :location, nil)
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
        JR.lset(f, :location, nil)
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
        JR.lset(f, :location, nil)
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


  def jm_getUserName(this) do
    _ = this
    JR.get(this, :userName)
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
    JR.get(this, :homeHostNamePath)
  end


  def jm_getHostName(this) do
    _ = this
    JR.get(this, :hostName)
  end


  def jm_getHostNamePath(this) do
    _ = this
    JR.get(this, :hostNamePath)
  end


  def jm_getTestHomeHostName(this) do
    _ = this
    JR.get(this, :testHomeHostName)
  end


  def jm_getTestHomeHostNamePath(this) do
    _ = this
    JR.get(this, :testHomeHostNamePath)
  end


  def jm_getTestHostName(this) do
    _ = this
    JR.get(this, :testHostName)
  end


  def jm_getTestHostNamePath(this) do
    _ = this
    JR.get(this, :testHostNamePath)
  end


  def jm_getStaticPath(this) do
    _ = this
    JR.get(this, :staticPath)
  end


  def jm_getCategoryPath(this) do
    _ = this
    JR.get(this, :categoryPath)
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
    JR.get(this, :ftpPath)
  end


  def jm_getTestFtpPath(this) do
    _ = this
    JR.get(this, :testFtpPath)
  end


  def jm_getTimeCreated(this) do
    _ = this
    JR.get(this, :timeCreated)
  end


  def jm_getLastModified(this) do
    _ = this
    JR.get(this, :lastModified)
  end
end


