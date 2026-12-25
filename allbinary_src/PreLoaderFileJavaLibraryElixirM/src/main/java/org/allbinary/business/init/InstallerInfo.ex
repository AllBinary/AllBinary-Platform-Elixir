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

defmodule InstallerInfo do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_setHasRead, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setUserName), do: String
  def jparam_type(:jm_setPassword), do: String
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)
def jstatic_INITFILENAME(), do: "installerdata.dat"
  def jstatic_set_INITFILENAME(value), do: JR.static_put(__MODULE__, :INITFILENAME, value)
def jstatic_PACKAGE(), do: JR.static_get(__MODULE__, :PACKAGE, fn -> nil end)
  def jstatic_set_PACKAGE(value), do: JR.static_put(__MODULE__, :PACKAGE, value)
def jstatic_userName(), do: JR.static_get(__MODULE__, :userName, fn -> nil end)
  def jstatic_set_userName(value), do: JR.static_put(__MODULE__, :userName, value)
def jstatic_password(), do: JR.static_get(__MODULE__, :password, fn -> nil end)
  def jstatic_set_password(value), do: JR.static_put(__MODULE__, :password, value)
def jstatic_hasRead(), do: JR.static_get(__MODULE__, :hasRead, fn -> false end)
  def jstatic_set_hasRead(value), do: JR.static_put(__MODULE__, :hasRead, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(InstallerInfo.jnew()) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :PACKAGE, fn -> jstatic_set_PACKAGE(JR.get(PATH_GLOBALS.jm_getInstance(), :INIT_PATH)) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :userName, fn -> jstatic_set_userName(JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :password, fn -> jstatic_set_password(JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)) end)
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


  def jm_write(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_FILEABPATH = AbPath.jnew(JR.str(URLGLOBALS.jm_getMainPath()) <> JR.str(InstallerInfo.jstatic_PACKAGE()), InstallerInfo.jstatic_INITFILENAME())
        try do
            l_newFile = AbFile.jm_createAbFileFromAbPath(l_FILEABPATH)
            JR.call(l_newFile, :jm_createNewFile, [])
            l_dataOutputStream = JR.call(DataOutputStreamFactory.jm_getInstance(), :jm_getInstanceForAbFile, [l_newFile])
            l_cryptedUserName = JR.call(JR.call(WeakCrypt.jnew(1), :jm_encrypt, [JR.call(this, :jm_getUserName, [])]), :jm_getBytes, [])
            l_cryptedPassword = JR.call(JR.call(WeakCrypt.jnew(2), :jm_encrypt, [JR.call(this, :jm_getPassword, [])]), :jm_getBytes, [])
            JR.call(l_dataOutputStream, :jm_writeUTF, [DatabaseEncoder.jm_encode(l_cryptedUserName)])
            JR.call(l_dataOutputStream, :jm_writeUTF, [DatabaseEncoder.jm_encode(l_cryptedPassword)])
            InstallerInfo.jstatic_set_hasRead(false)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PRELOADERERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Failed", this, "write"])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_read(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_FILEABPATH = AbPath.jnew(JR.str(URLGLOBALS.jm_getMainPath()) <> JR.str(InstallerInfo.jstatic_PACKAGE()), InstallerInfo.jstatic_INITFILENAME())
        try do
            l_file = AbFile.jm_createAbFileFromAbPath(l_FILEABPATH)
            if JR.call(l_file, :jm_isFile, []) do
                l_iFile = AbFileLocalInputStream.jnew(l_file)
                l_iData = AbDataInputStream.jnew(l_iFile)
                l_decryptedUserName = JR.new_string(DatabaseEncoder.jm_decode(JR.call(l_iData, :jm_readUTF, [])))
                l_decryptedPassword = JR.new_string(DatabaseEncoder.jm_decode(JR.call(l_iData, :jm_readUTF, [])))
                JR.call(this, :jm_setUserName, [JR.call(WeakCrypt.jnew(1), :jm_decrypt, [l_decryptedUserName])])
                JR.call(this, :jm_setPassword, [JR.call(WeakCrypt.jnew(2), :jm_decrypt, [l_decryptedPassword])])
            else
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PRELOADER)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Not a File - Failed Loading: " <> JR.str(JR.call(l_FILEABPATH, :jm_toString, [])), this, "read"])
                end
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PRELOADERERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Failed", this, "read"])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_setHasRead(p_value) when is_boolean(p_value) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        InstallerInfo.jstatic_set_hasRead(p_value)
    end)
  end


  def jm_setUserName(this, p_userName) when (is_binary(p_userName) or is_nil(p_userName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        InstallerInfo.jstatic_set_userName(p_userName)
    end)
  end


  def jm_setPassword(this, p_password) when (is_binary(p_password) or is_nil(p_password)) do
    JR.method(fn ->
      _ = this
      _ = nil
        InstallerInfo.jstatic_set_password(p_password)
    end)
  end


  def jm_updateIfNeeded(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !InstallerInfo.jstatic_hasRead() do
            InstallerInfo.jstatic_set_hasRead(true)
            __MODULE__.jm_read(this)
            if ((InstallerInfo.jstatic_userName() == nil) || (InstallerInfo.jstatic_password() == nil)) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PRELOADER)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Failed", this, "updateIfNeeded"])
                end
            end
        end
    end)
  end


  def jm_getUserName(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_updateIfNeeded(this)
        throw({:jreturn, InstallerInfo.jstatic_userName()})
    end)
  end


  def jm_getPassword(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_updateIfNeeded(this)
        throw({:jreturn, InstallerInfo.jstatic_password()})
    end)
  end


  def jm_isValid(this, p_userName, p_password) when (is_binary(p_userName) or is_nil(p_userName)) and (is_binary(p_password) or is_nil(p_password)) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_updateIfNeeded(this)
        if ((((InstallerInfo.jstatic_userName() != nil) && (JR.call(InstallerInfo.jstatic_userName(), :jm_compareTo, [p_userName]) == 0)) && (InstallerInfo.jstatic_password() != nil)) && (JR.call(InstallerInfo.jstatic_password(), :jm_compareTo, [p_password]) == 0)) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end


