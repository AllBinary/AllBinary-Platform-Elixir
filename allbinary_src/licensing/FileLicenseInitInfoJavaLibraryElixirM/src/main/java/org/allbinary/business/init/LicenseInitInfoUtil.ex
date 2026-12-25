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
# package org.allbinary.business.init

defmodule LicenseInitInfoUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setFilePath), do: String
  def jparam_type(:jm_write), do: LicenseInitInfo
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(LicenseInitInfoUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :INITFILENAME, nil)
    JR.put(this, :ABOUT, nil)
    JR.put(this, :PRIVACY_POLICY, nil)
    JR.put(this, :filePath, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :INITFILENAME, "licenseinitdata.dat")
        JR.rput(this, :ABOUT, "about")
        JR.rput(this, :PRIVACY_POLICY, "privacy_policy")
        JR.rput(this, :filePath, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    LicenseInitInfoUtil.jstatic_instance()
  end


  def jm_setFilePath(this, p_filePath) when (is_binary(p_filePath) or is_nil(p_filePath)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :filePath, p_filePath)
    end)
  end


  def jm_write(this, p_initData) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (JR.get(this, :filePath) == JR.get(JR.get(this, :stringUtil), :EMPTY_STRING)) do
            JR.rput(this, :filePath, JR.str(URLGLOBALS.jm_getMainPath()) <> JR.str(JR.get(PATH_GLOBALS.jm_getInstance(), :INIT_PATH)))
        end
        try do
            l_tsUtil = TsUtil.jm_getInstance()
            l_dataOutputStream = JR.call(DataOutputStreamFactory.jm_getInstance(), :jm_getInstance, [JR.get(this, :filePath), JR.get(this, :INITFILENAME)])
            l_licenseIdCrypted = JR.call(l_tsUtil, :jm_getByteArray, [JR.call(WeakCrypt.jnew(1), :jm_encrypt, [JR.call(p_initData, :jm_getLicenseId, [])])])
            JR.call(l_dataOutputStream, :jm_writeUTF, [DatabaseEncoder.jm_encode(l_licenseIdCrypted)])
            l_numberOfLicenseServers = JR.call(p_initData, :jm_getNumberOfServers, [])
            JR.call(l_dataOutputStream, :jm_writeInt, [l_numberOfLicenseServers])
            JR.lset(f, :licenseServerCrypted, nil)
            (jloop_n71717 = fn jloop_n71717, l_index ->
              if (l_index < l_numberOfLicenseServers) do
                JR.lset(f, :licenseServerCrypted, JR.call(l_tsUtil, :jm_getByteArray, [JR.call(WeakCrypt.jnew(3), :jm_encrypt, [JR.call(p_initData, :jm_getServer, [l_index])])]))
                JR.call(l_dataOutputStream, :jm_writeUTF, [DatabaseEncoder.jm_encode(JR.lget(f, :licenseServerCrypted))])
                jloop_n71717.(jloop_n71717, JR.int32(l_index + 1))
              end
            end
            jloop_n71717.(jloop_n71717, 0))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, ["Command Failed: " <> JR.str(JR.get(this, :INITFILENAME)), this, "write", JR.lget(f, :e)])
            JR.call(FileStreamFactory.jm_getInstance(), :jm_delete, [JR.get(this, :filePath), JR.get(this, :INITFILENAME)])
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_read(this) do
    _ = this
    JR.call(this, :jm_readAgain, [0])
  end


  def jm_readAgain(this, p_initializeCounter) when is_integer(p_initializeCounter) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_METHOD_NAME = "readAgain"
        if (JR.get(this, :filePath) == JR.get(JR.get(this, :stringUtil), :EMPTY_STRING)) do
            JR.rput(this, :filePath, JR.str(URLGLOBALS.jm_getMainPath()) <> JR.str(JR.get(PATH_GLOBALS.jm_getInstance(), :INIT_PATH)))
        end
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["LicenseInitInfo File: " <> JR.str(JR.get(this, :INITFILENAME)), this, l_METHOD_NAME])
            l_fileStreamFactory = FileStreamFactory.jm_getInstance()
            l_iFile = JR.call(l_fileStreamFactory, :jm_getFileInputStreamInstance, [JR.get(this, :filePath), JR.get(this, :INITFILENAME)])
            if (l_iFile != nil) do
                l_iData = AbDataInputStream.jnew(l_iFile)
                l_initInfo = LicenseInitInfo.jnew()
                JR.lset(f, :decodedByteArray, DatabaseEncoder.jm_decode(JR.call(l_iData, :jm_readUTF, [])))
                l_licenseIdDecoded = JR.new_string(JR.lget(f, :decodedByteArray))
                JR.call(l_initInfo, :jm_setLicenseId, [JR.call(WeakCrypt.jnew(1), :jm_decrypt, [l_licenseIdDecoded])])
                l_numberOfLicenseServers = JR.call(l_iData, :jm_readInt, [])
                l_NEXT_FILE = JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(CommonLabels.jm_getInstance(), :NEXT)]), :jm_append, [" License Server From File: "]), :jm_toString, [])
                JR.lset(f, :licenseServerDecoded, nil)
                (jloop_n73100 = fn jloop_n73100, l_index ->
                  if (l_index < l_numberOfLicenseServers) do
                    JR.lset(f, :decodedByteArray, DatabaseEncoder.jm_decode(JR.call(l_iData, :jm_readUTF, [])))
                    JR.lset(f, :licenseServerDecoded, JR.new_string(JR.lget(f, :decodedByteArray)))
                    JR.call(l_initInfo, :jm_setServer, [JR.call(WeakCrypt.jnew(3), :jm_decrypt, [JR.lget(f, :licenseServerDecoded)]), l_index])
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(l_NEXT_FILE) <> JR.str(JR.call(l_initInfo, :jm_getServer, [l_index])), this, l_METHOD_NAME])
                    jloop_n73100.(jloop_n73100, JR.int32(l_index + 1))
                  end
                end
                jloop_n73100.(jloop_n73100, 0))
                throw({:jreturn, l_initInfo})
            else
                throw({:jexception, JR.exception("Exception", "Could Not Load License InitInfo: " <> JR.str(JR.get(this, :INITFILENAME)))})
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            try do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Command Failed: " <> JR.str(JR.get(this, :INITFILENAME)), this, l_METHOD_NAME, JR.lget(f, :e)])
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "Exception", J.Exception) ->
                            JR.lset(f, :e2, jexception)
                JR.call(JR.get(this, :logUtil), :jm_put, ["LicenseInitInfo Read Retry: " <> JR.str(JR.get(this, :INITFILENAME)), this, "readAgain()", JR.lget(f, :e2)])
                        true -> throw({:jexception, jexception})
                    end
            end
            throw({:jexception, JR.exception("Exception", "LicenseInitInfo Read Error: " <> JR.str(JR.get(this, :INITFILENAME)))})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getFilePath(this) do
    _ = this
    JR.get(this, :filePath)
  end
end


