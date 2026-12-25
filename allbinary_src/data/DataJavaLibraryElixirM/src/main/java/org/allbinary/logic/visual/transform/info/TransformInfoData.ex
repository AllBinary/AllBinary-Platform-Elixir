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
# package org.allbinary.logic.visual.transform.info

defmodule TransformInfoData do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(TransformInfoData.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :PARENT, nil)
    JR.put(this, :MAPPED, nil)
    JR.put(this, :NAME, nil)
    JR.put(this, :DESCRIPTION, nil)
    JR.put(this, :CATEGORY, nil)
    JR.put(this, :OBJECTFILENAME, nil)
    JR.put(this, :OBJECT, nil)
    JR.put(this, :OBJECTCONFIGFILENAME, nil)
    JR.put(this, :OBJECTCONFIG, nil)
    JR.put(this, :TEMPLATEFILENAME, nil)
    JR.put(this, :TEMPLATE, nil)
    JR.put(this, :DATAFILENAME, nil)
    JR.put(this, :DATA, nil)
    JR.put(this, :LABEL, nil)
    JR.put(this, :OWNER, nil)
    JR.put(this, :PARTIAL, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :PARENT, "TRANSFORM_INFO_PARENT")
        JR.rput(this, :MAPPED, "TRANSFORM_INFO_MAPPED")
        JR.rput(this, :NAME, "TRANSFORM_INFO_NAME")
        JR.rput(this, :DESCRIPTION, "TRANSFORM_INFO_DESCRIPTION")
        JR.rput(this, :CATEGORY, "TRANSFORM_INFO_CATEGORY")
        JR.rput(this, :OBJECTFILENAME, "TRANSFORM_INFO_OBJECTFILENAME")
        JR.rput(this, :OBJECT, "TRANSFORM_INFO_OBJECT")
        JR.rput(this, :OBJECTCONFIGFILENAME, "TRANSFORM_INFO_OBJECTCONFIGFILENAME")
        JR.rput(this, :OBJECTCONFIG, "TRANSFORM_INFO_OBJECTCONFIG")
        JR.rput(this, :TEMPLATEFILENAME, "TRANSFORM_INFO_TEMPLATEFILENAME")
        JR.rput(this, :TEMPLATE, "TRANSFORM_INFO_TEMPLATE")
        JR.rput(this, :DATAFILENAME, "TRANSFORM_INFO_DATAFILENAME")
        JR.rput(this, :DATA, "TRANSFORM_INFO_DATA")
        JR.rput(this, :LABEL, "TRANSFORM_INFO_LABEL")
        JR.rput(this, :OWNER, "OWNER_" <> JR.str(JR.get(this, :NAME)))
        JR.rput(this, :PARTIAL, "PARTIAL_" <> JR.str(JR.get(this, :NAME)))
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    TransformInfoData.jstatic_instance()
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
end


