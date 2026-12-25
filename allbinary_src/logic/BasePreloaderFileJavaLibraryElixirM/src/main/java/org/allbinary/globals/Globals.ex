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
# package org.allbinary.globals

defmodule Globals do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(Globals.jnew()) end)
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


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    Globals.jstatic_instance()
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


  def jm_init(this, p_classLoader, p_pathString) when (is_binary(p_pathString) or is_nil(p_pathString)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_commonStrings = CommonStrings.jm_getInstance()
        l_appUrlGlobals = AppUrlGlobals.jnew()
        JR.call(l_appUrlGlobals, :jm_setWebappPath, [p_pathString])
        URLGLOBALS.jm_init(l_appUrlGlobals)
        WebappClassLoaderInfo.jm_setLoader(p_classLoader)
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["Setting Up AllBinary System Configuration Args: "])
        JR.call(l_stringBuffer, :jm_append, [p_pathString])
        JR.call(l_stringBuffer, :jm_append, [" ClassLoader: "])
        JR.call(l_stringBuffer, :jm_append, [JR.class_name(p_classLoader)])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, JR.get(l_commonStrings, :INIT)])
        l_stringValidationUtil = StringValidationUtil.jm_getInstance()
        if JR.call(l_stringValidationUtil, :jm_isEmpty, [p_pathString]) do
            JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
            JR.call(l_stringBuffer, :jm_append, ["No Path Provided. Using Process Path: "])
            JR.call(l_stringBuffer, :jm_append, [p_pathString])
            JR.call(l_stringBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)])
            JR.call(l_stringBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :EQUALS)])
            JR.call(l_stringBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)])
            JR.call(l_stringBuffer, :jm_append, [URLGLOBALS.jm_getWebappPath()])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, JR.get(l_commonStrings, :INIT)])
        end
        JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
        JR.call(l_stringBuffer, :jm_append, ["Webapp Path Set To: "])
        JR.call(l_stringBuffer, :jm_append, [URLGLOBALS.jm_getWebappPath()])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, JR.get(l_commonStrings, :INIT)])
    end)
  end
end


