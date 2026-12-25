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
# package org.allbinary.business.init.db

defmodule DbInitInfo do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: DbConnectionInfo
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :commonStrings, nil)
    JR.put(this, :directory, nil)
    JR.put(this, :httpData, nil)
    JR.put(this, :GET_URL, nil)
    JR.put(this, :PACKAGE, nil)
    JR.put(this, :initFileName, nil)
    JR.put(this, :hasRead, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :directory, Directory.jm_getInstance())
        JR.rput(this, :httpData, HttpData.jm_getInstance())
        JR.rput(this, :GET_URL, "getUrl")
        JR.rput(this, :PACKAGE, JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance(), :DBINITPATH))
        
        JR.put(this, :hasRead, false)
    nil
  end


  def jnew(p_initFileName, p_read) when (is_binary(p_initFileName) or is_nil(p_initFileName)) and is_boolean(p_read) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_initFileName, p_read)
    this
  end

  def jinit(this, p_initFileName, p_read) when (is_binary(p_initFileName) or is_nil(p_initFileName)) and is_boolean(p_read) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        DbConnectionInfo.jinit(this)
        DbInitInfo.jinitfields(this)
        JR.rput(this, :initFileName, p_initFileName)
        if p_read do
            __MODULE__.jm_updateIfNeeded(this)
        else
            JR.call(this, :jm_setHasRead, [true])
        end
    end)
  end


  def jm_getUrl(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_url = JR.scall(DbConnectionInfo, :jm_getUrl, [this])
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PRELOADER)]) do
            PreLogUtil.jm_put(JR.str(JR.get(JR.get(this, :httpData), :URL_LABEL)) <> JR.str(l_url), this, JR.get(this, :GET_URL))
        end
        throw({:jreturn, l_url})
    end)
  end


  def jm_write(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_PATH = AbPath.jnew(JR.str(URLGLOBALS.jm_getWebappPath()) <> JR.str(JR.get(this, :PACKAGE)), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.call(JR.get(this, :directory), :jm_create, [l_PATH])
        l_FILEABPATH = AbPath.jnew(JR.str(URLGLOBALS.jm_getWebappPath()) <> JR.str(JR.get(this, :PACKAGE)), JR.get(this, :initFileName))
        try do
            l_newFile = AbFile.jm_createAbFileFromAbPath(l_FILEABPATH)
            JR.call(l_newFile, :jm_createNewFile, [])
            l_dataOutputStream = JR.call(DataOutputStreamFactory.jm_getInstance(), :jm_getInstanceForAbFile, [l_newFile])
            try do
                l_cryptedJdbcDriver = JR.call(JR.call(WeakCrypt.jnew(1), :jm_encrypt, [JR.call(this, :jm_getJdbcDriver, [])]), :jm_getBytes, [])
                l_cryptedName = JR.call(JR.call(WeakCrypt.jnew(2), :jm_encrypt, [JR.call(this, :jm_getName, [])]), :jm_getBytes, [])
                l_cryptedUserName = JR.call(JR.call(WeakCrypt.jnew(3), :jm_encrypt, [JR.call(this, :jm_getUserName, [])]), :jm_getBytes, [])
                l_cryptedPassword = JR.call(JR.call(WeakCrypt.jnew(4), :jm_encrypt, [JR.call(this, :jm_getPassword, [])]), :jm_getBytes, [])
                l_cryptedSchema = JR.call(JR.call(WeakCrypt.jnew(5), :jm_encrypt, [JR.call(this, :jm_getSchema, [])]), :jm_getBytes, [])
                l_cryptedServer = JR.call(JR.call(WeakCrypt.jnew(6), :jm_encrypt, [JR.call(this, :jm_getServer, [])]), :jm_getBytes, [])
                l_cryptedPort = JR.call(JR.call(WeakCrypt.jnew(7), :jm_encrypt, [JR.call(this, :jm_getPort, [])]), :jm_getBytes, [])
                JR.call(l_dataOutputStream, :jm_writeUTF, [DatabaseEncoder.jm_encode(l_cryptedJdbcDriver)])
                JR.call(l_dataOutputStream, :jm_writeUTF, [DatabaseEncoder.jm_encode(l_cryptedName)])
                JR.call(l_dataOutputStream, :jm_writeUTF, [DatabaseEncoder.jm_encode(l_cryptedUserName)])
                JR.call(l_dataOutputStream, :jm_writeUTF, [DatabaseEncoder.jm_encode(l_cryptedPassword)])
                JR.call(l_dataOutputStream, :jm_writeUTF, [DatabaseEncoder.jm_encode(l_cryptedSchema)])
                JR.call(l_dataOutputStream, :jm_writeUTF, [DatabaseEncoder.jm_encode(l_cryptedServer)])
                JR.call(l_dataOutputStream, :jm_writeUTF, [DatabaseEncoder.jm_encode(l_cryptedPort)])
                JR.put(this, :hasRead, false)
            after
                JR.call(StreamUtil.jm_getInstance(), :jm_close, [l_dataOutputStream])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PRELOADERERROR)]) do
                PreLogUtil.jm_putOE("Failed Write: " <> JR.str(JR.call(l_FILEABPATH, :jm_toString, [])), this, "write", JR.lget(f, :e))
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_load(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_FILEABPATH = AbPath.jnew(JR.str(URLGLOBALS.jm_getWebappPath()) <> JR.str(JR.get(this, :PACKAGE)), JR.get(this, :initFileName))
        try do
            l_file = AbFile.jm_createAbFileFromAbPath(l_FILEABPATH)
            if JR.call(l_file, :jm_isFile, []) do
                l_iFile = AbFileInputStream.jm_createFromAbFile(l_file)
                l_iData = AbDataInputStream.jnew(l_iFile)
                try do
                    l_decryptedJdbcDriver = JR.new_string(DatabaseEncoder.jm_decode(JR.call(l_iData, :jm_readUTF, [])))
                    l_decryptedName = JR.new_string(DatabaseEncoder.jm_decode(JR.call(l_iData, :jm_readUTF, [])))
                    l_decryptedUserName = JR.new_string(DatabaseEncoder.jm_decode(JR.call(l_iData, :jm_readUTF, [])))
                    l_decryptedPassword = JR.new_string(DatabaseEncoder.jm_decode(JR.call(l_iData, :jm_readUTF, [])))
                    l_decryptedSchema = JR.new_string(DatabaseEncoder.jm_decode(JR.call(l_iData, :jm_readUTF, [])))
                    l_decryptedServer = JR.new_string(DatabaseEncoder.jm_decode(JR.call(l_iData, :jm_readUTF, [])))
                    l_decryptedPort = JR.new_string(DatabaseEncoder.jm_decode(JR.call(l_iData, :jm_readUTF, [])))
                    JR.call(this, :jm_setJdbcDriver, [JR.call(WeakCrypt.jnew(1), :jm_decrypt, [l_decryptedJdbcDriver])])
                    JR.call(this, :jm_setName, [JR.call(WeakCrypt.jnew(2), :jm_decrypt, [l_decryptedName])])
                    JR.call(this, :jm_setUserName, [JR.call(WeakCrypt.jnew(3), :jm_decrypt, [l_decryptedUserName])])
                    JR.call(this, :jm_setPassword, [JR.call(WeakCrypt.jnew(4), :jm_decrypt, [l_decryptedPassword])])
                    JR.call(this, :jm_setSchema, [JR.call(WeakCrypt.jnew(5), :jm_decrypt, [l_decryptedSchema])])
                    JR.call(this, :jm_setServer, [JR.call(WeakCrypt.jnew(6), :jm_decrypt, [l_decryptedServer])])
                    JR.call(this, :jm_setPort, [JR.call(WeakCrypt.jnew(7), :jm_decrypt, [l_decryptedPort])])
                    l_stringUtil = StringUtil.jm_getInstance()
                after
                    JR.call(StreamUtil.jm_getInstance(), :jm_close, [l_iData])
                end
            else
                JR.put(this, :hasRead, false)
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PRELOADER)]) do
                    PreLogUtil.jm_put("Not a File - Failed Loading: " <> JR.str(JR.call(l_FILEABPATH, :jm_toString, [])), this, JR.get(JR.get(this, :commonStrings), :LOAD))
                end
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PRELOADERERROR)]) do
                PreLogUtil.jm_putOE("Failed Loading: " <> JR.str(JR.call(l_FILEABPATH, :jm_toString, [])), this, JR.get(JR.get(this, :commonStrings), :LOAD), JR.lget(f, :e))
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_setHasRead(this, p_value) when is_boolean(p_value) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :hasRead, p_value)
    end)
  end

  def jm_setHasRead(this, a1), do: JR.scall(DbConnectionInfo, :jm_setHasRead, [this, a1])


  def jm_updateIfNeeded(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if !JR.get(this, :hasRead) do
                JR.put(this, :hasRead, true)
                __MODULE__.jm_load(this)
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PRELOADERERROR)]) do
                PreLogUtil.jm_putOE(JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "updateIfNeeded", JR.lget(f, :e))
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getName(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_updateIfNeeded(this)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PRELOADER)]) do
            PreLogUtil.jm_put("Name: " <> JR.str(JR.scall(DbConnectionInfo, :jm_getName, [this])), this, "getName")
        end
        throw({:jreturn, JR.scall(DbConnectionInfo, :jm_getName, [this])})
    end)
  end


  def jm_getUserName(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_updateIfNeeded(this)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PRELOADER)]) do
            PreLogUtil.jm_put("Name: " <> JR.str(JR.scall(DbConnectionInfo, :jm_getUserName, [this])), this, "getUserName")
        end
        throw({:jreturn, JR.scall(DbConnectionInfo, :jm_getUserName, [this])})
    end)
  end


  def jm_getPassword(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_updateIfNeeded(this)
        throw({:jreturn, JR.scall(DbConnectionInfo, :jm_getPassword, [this])})
    end)
  end


  def jm_getSchema(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_updateIfNeeded(this)
        throw({:jreturn, JR.scall(DbConnectionInfo, :jm_getSchema, [this])})
    end)
  end


  def jm_getServer(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_updateIfNeeded(this)
        throw({:jreturn, JR.scall(DbConnectionInfo, :jm_getServer, [this])})
    end)
  end


  def jm_getPort(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_updateIfNeeded(this)
        throw({:jreturn, JR.scall(DbConnectionInfo, :jm_getPort, [this])})
    end)
  end
end


