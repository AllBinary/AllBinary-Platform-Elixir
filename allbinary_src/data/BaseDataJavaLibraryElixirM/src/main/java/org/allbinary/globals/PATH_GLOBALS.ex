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

defmodule PATH_GLOBALS do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(PATH_GLOBALS.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :DATA_PATH, nil)
    JR.put(this, :INIT_PATH, nil)
    JR.put(this, :VIEWS_PATH, nil)
    JR.put(this, :LOG_PATH, nil)
    JR.put(this, :BACKUP_PATH, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    PATH_GLOBALS.jstatic_instance()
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
        l_abPathData = AbPathData.jm_getInstance()
        JR.call(l_stringBuffer, :jm_append, ["data"])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_abPathData, :SEPARATOR)])
        JR.rput(this, :DATA_PATH, JR.call(l_stringBuffer, :jm_toString, []))
        JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :DATA_PATH)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(CommonStrings.jm_getInstance(), :INIT)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_abPathData, :SEPARATOR)])
        JR.rput(this, :INIT_PATH, JR.call(l_stringBuffer, :jm_toString, []))
        JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :DATA_PATH)])
        JR.call(l_stringBuffer, :jm_append, ["log"])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_abPathData, :SEPARATOR)])
        JR.rput(this, :LOG_PATH, JR.call(l_stringBuffer, :jm_toString, []))
        JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :DATA_PATH)])
        JR.call(l_stringBuffer, :jm_append, ["backup"])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_abPathData, :SEPARATOR)])
        JR.rput(this, :BACKUP_PATH, JR.call(l_stringBuffer, :jm_toString, []))
        JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :INIT_PATH)])
        JR.call(l_stringBuffer, :jm_append, ["views"])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_abPathData, :SEPARATOR)])
        JR.rput(this, :VIEWS_PATH, JR.call(l_stringBuffer, :jm_toString, []))
    end)
  end
end


