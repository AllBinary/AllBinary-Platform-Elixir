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
# package org.allbinary.logic.io

defmodule CloudStreamUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getFile), do: AbFile
  def jparam_type(:jm_getFileAnyWhere), do: AbFile
  def jparam_type(:jm_getFileLocal), do: AbFile
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(CloudStreamUtil.jnew()) end)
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
    CloudStreamUtil.jstatic_instance()
  end


  def jm_getFile(this, p_file) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_inputStream = AbFileInputStream.jm_createFromAbFile(p_file)
        l_available = JR.call(l_inputStream, :jm_available, [])
        if (l_available > 0) do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Cloud File Bytes: " <> JR.str(l_available), this, "processRequest()"])
            end
        end
        throw({:jreturn, l_inputStream})
    end)
  end


  def jm_getFileAnyWhere(this, p_file) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :inputStream, AbFileLocalInputStream.jnew(p_file))
        JR.lset(f, :available, JR.call(JR.lget(f, :inputStream), :jm_available, []))
        if (JR.lget(f, :available) > 0) do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Local File Bytes: " <> JR.str(JR.lget(f, :available)), this, "processRequest()"])
            end
        else
            JR.lset(f, :inputStream, AbFileInputStream.jm_createFromAbFile(p_file))
            JR.lset(f, :available, JR.call(JR.lget(f, :inputStream), :jm_available, []))
            if (JR.lget(f, :available) > 0) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEWERROR)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Cloud File Bytes: " <> JR.str(JR.lget(f, :available)), this, "processRequest()"])
                end
            end
        end
        throw({:jreturn, JR.lget(f, :inputStream)})
    end)
  end


  def jm_getFileLocal(this, p_file) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_inputStream = AbFileLocalInputStream.jnew(p_file)
        l_available = JR.call(l_inputStream, :jm_available, [])
        if (l_available > 0) do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Local File Bytes: " <> JR.str(l_available), this, "processRequest()"])
            end
        end
        throw({:jreturn, l_inputStream})
    end)
  end
end


