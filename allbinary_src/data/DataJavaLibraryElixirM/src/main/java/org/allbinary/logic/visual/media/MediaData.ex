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
# package org.allbinary.logic.visual.media

defmodule MediaData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_get, 1), do: true
  def jstatic_method?(:jm_getDefault, 0), do: true
  def jstatic_method?(:jm_toHashMap, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isConvertableTo), do: MediaData
  def jparam_type(_), do: nil

def jstatic_hashMap(), do: JR.static_get(__MODULE__, :hashMap, fn -> nil end)
  def jstatic_set_hashMap(value), do: JR.static_put(__MODULE__, :hashMap, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :hashMap, fn -> jstatic_set_hashMap(JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :name, nil)
    JR.put(this, :type, nil)
    JR.put(this, :extension, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_a_Name) when (is_binary(p_a_Name) or is_nil(p_a_Name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_a_Name)
    this
  end

  def jinit(this, p_a_Name) when (is_binary(p_a_Name) or is_nil(p_a_Name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :name, p_a_Name)
        JR.rput(this, :extension, "." <> JR.str(JR.get(this, :name)))
        JR.rput(this, :type, JR.get(MediaTypeData.jm_getInstance(), :NOT_RESIZABLE_MEDIA))
        JR.call(MediaData.jstatic_hashMap(), :jm_put, [p_a_Name, this])
    end)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end


  def jm_getType(this) do
    _ = this
    JR.get(this, :type)
  end


  def jm_getExtension(this) do
    _ = this
    JR.get(this, :extension)
  end


  def jm_isConvertableTo(this, p_mediaData) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((this == JR.get(MediaDataFactory.jm_getInstance(), :GIF)) && (p_mediaData == JR.get(MediaDataFactory.jm_getInstance(), :JPG))) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_toString(this) do
    _ = this
    JR.call(this, :jm_getName, [])
  end


  def jm_get(p_a_Name) when (is_binary(p_a_Name) or is_nil(p_a_Name)) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        l_mediaData = JR.call(MediaData.jstatic_hashMap(), :jm_get, [p_a_Name])
        if (l_mediaData != nil) do
            throw({:jreturn, l_mediaData})
        else
            throw({:jexception, JR.exception("Exception", "No Such MediaData")})
        end
    end)
  end


  def jm_getDefault() do
    JR.class_init(__MODULE__)
    JR.get(MediaDataFactory.jm_getInstance(), :JPG)
  end


  def jm_toHashMap() do
    JR.class_init(__MODULE__)
    MediaData.jstatic_hashMap()
  end
end


