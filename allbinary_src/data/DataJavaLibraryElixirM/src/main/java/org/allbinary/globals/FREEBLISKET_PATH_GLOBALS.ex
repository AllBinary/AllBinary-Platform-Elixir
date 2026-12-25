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

defmodule FREEBLISKET_PATH_GLOBALS do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(FREEBLISKET_PATH_GLOBALS.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :INSTALLPATH, nil)
    JR.put(this, :XSLPATH, nil)
    JR.put(this, :TEMPLATEPATH, nil)
    JR.put(this, :STYLEPATH, nil)
    JR.put(this, :THEMEPATH, nil)
    JR.put(this, :DBINITPATH, nil)
    JR.put(this, :LINEDATAPATH, nil)
    JR.put(this, :CONFIGURATIONPATH, nil)
    JR.put(this, :USERCONFIGURATIONPATH, nil)
    JR.put(this, :CONTEXTCONFIGURATIONPATH, nil)
    JR.put(this, :LICENSEERRORPAGE, nil)
    JR.put(this, :ERRORPAGE, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        JR.rput(this, :TEMPLATEPATH, "template" <> JR.str(JR.get(AbPathData.jm_getInstance(), :SEPARATOR)))
        JR.rput(this, :STYLEPATH, JR.str(JR.get(this, :TEMPLATEPATH)) <> "style" <> JR.str(JR.get(AbPathData.jm_getInstance(), :SEPARATOR)))
        JR.rput(this, :THEMEPATH, JR.str(JR.get(this, :STYLEPATH)) <> "theme" <> JR.str(JR.get(AbPathData.jm_getInstance(), :SEPARATOR)))
        JR.rput(this, :DBINITPATH, JR.str(JR.get(PATH_GLOBALS.jm_getInstance(), :INIT_PATH)) <> "db" <> JR.str(JR.get(AbPathData.jm_getInstance(), :SEPARATOR)))
        JR.rput(this, :LINEDATAPATH, JR.str(JR.get(PATH_GLOBALS.jm_getInstance(), :INIT_PATH)) <> "lineData" <> JR.str(JR.get(AbPathData.jm_getInstance(), :SEPARATOR)))
        
        
        
        JR.rput(this, :LICENSEERRORPAGE, "LicensingError.jsp")
        JR.rput(this, :ERRORPAGE, "Error.jsp")
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    FREEBLISKET_PATH_GLOBALS.jstatic_instance()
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
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["install"])
        JR.call(l_stringBuffer, :jm_append, [JR.get(AbPathData.jm_getInstance(), :SEPARATOR)])
        JR.rput(this, :INSTALLPATH, JR.call(l_stringBuffer, :jm_toString, []))
        JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(PATH_GLOBALS.jm_getInstance(), :INIT_PATH)])
        JR.call(l_stringBuffer, :jm_append, ["views"])
        JR.call(l_stringBuffer, :jm_append, [JR.get(AbPathData.jm_getInstance(), :SEPARATOR)])
        JR.rput(this, :XSLPATH, JR.call(l_stringBuffer, :jm_toString, []))
        JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :XSLPATH)])
        JR.call(l_stringBuffer, :jm_append, ["configuration"])
        JR.call(l_stringBuffer, :jm_append, [JR.get(AbPathData.jm_getInstance(), :SEPARATOR)])
        JR.rput(this, :CONFIGURATIONPATH, JR.call(l_stringBuffer, :jm_toString, []))
        JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :CONFIGURATIONPATH)])
        JR.call(l_stringBuffer, :jm_append, ["user"])
        JR.call(l_stringBuffer, :jm_append, [JR.get(AbPathData.jm_getInstance(), :SEPARATOR)])
        JR.rput(this, :USERCONFIGURATIONPATH, JR.call(l_stringBuffer, :jm_toString, []))
        JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :CONFIGURATIONPATH)])
        JR.call(l_stringBuffer, :jm_append, ["context"])
        JR.call(l_stringBuffer, :jm_append, [JR.get(AbPathData.jm_getInstance(), :SEPARATOR)])
        JR.rput(this, :CONTEXTCONFIGURATIONPATH, JR.call(l_stringBuffer, :jm_toString, []))
        JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
    end)
  end
end


