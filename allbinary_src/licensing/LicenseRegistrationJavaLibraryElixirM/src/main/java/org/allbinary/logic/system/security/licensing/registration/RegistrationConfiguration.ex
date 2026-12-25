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
# package org.allbinary.logic.system.security.licensing.registration

defmodule RegistrationConfiguration do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setRegistrationCode), do: String
  def jparam_type(_), do: nil

def jstatic_SINGLETON(), do: JR.static_get(__MODULE__, :SINGLETON, fn -> nil end)
  def jstatic_set_SINGLETON(value), do: JR.static_put(__MODULE__, :SINGLETON, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SINGLETON, fn -> jstatic_set_SINGLETON(RegistrationConfiguration.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :registrationCode, nil)
    JR.put(this, :NAME, nil)
    JR.put(this, :FILE, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :registrationCode, "No Registration Code")
        JR.rput(this, :NAME, "registrationid")
        JR.rput(this, :FILE, "Registration.dat")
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
        try do
            if JR.call(FileFactory.jm_getInstance(), :jm_isFile, [JR.get(this, :FILE)]) do
                __MODULE__.jm_read(this)
            else
                JR.call(this, :jm_write, [])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :CONSTRUCTOR), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    RegistrationConfiguration.jstatic_SINGLETON()
  end


  def jm_read(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_fileInputStreamFactory = FileStreamFactory.jm_getInstance()
        l_fileInputStream = JR.call(l_fileInputStreamFactory, :jm_getFileInputStreamInstance, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), JR.get(this, :FILE)])
        l_dataInputStream = DataInputStream.jnew(l_fileInputStream)
        JR.call(this, :jm_setRegistrationCode, [JR.call(l_dataInputStream, :jm_readUTF, [])])
        PreLogUtil.jm_put(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Read Configuration: "]), :jm_append, [JR.call(this, :jm_toString, [])]), :jm_toString, []), this, "read")
    end)
  end


  def jm_write(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :dataOutputStream, nil)
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Write Configuration: "]), :jm_append, [JR.call(this, :jm_toString, [])]), :jm_toString, []), this, "write"])
            l_fileInputStreamFactory = FileStreamFactory.jm_getInstance()
            l_fileOutputStream = JR.call(l_fileInputStreamFactory, :jm_getFileOutputStreamInstance, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), JR.get(this, :FILE)])
            JR.lset(f, :dataOutputStream, AbDataOutputStream.jnew(l_fileOutputStream))
            JR.call(JR.lget(f, :dataOutputStream), :jm_writeUTF, [JR.call(this, :jm_getRegistrationCode, [])])
            JR.call(JR.lget(f, :dataOutputStream), :jm_flush, [])
        after
            JR.call(StreamUtil.jm_getInstance(), :jm_close, [JR.lget(f, :dataOutputStream)])
        end
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Registration Code: "]), :jm_append, [JR.call(this, :jm_getRegistrationCode, [])]), :jm_toString, [])})
    end)
  end


  def jm_setRegistrationCode(this, p_registrationCode) when (is_binary(p_registrationCode) or is_nil(p_registrationCode)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :registrationCode, p_registrationCode)
    end)
  end


  def jm_getRegistrationCode(this) do
    _ = this
    JR.get(this, :registrationCode)
  end
end


