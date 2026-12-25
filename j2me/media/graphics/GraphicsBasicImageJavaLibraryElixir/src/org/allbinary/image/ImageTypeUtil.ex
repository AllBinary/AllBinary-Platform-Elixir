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
# package org.allbinary.image

defmodule ImageTypeUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isSupported), do: String
  def jparam_type(_), do: nil

def jstatic_SINGLETON(), do: JR.static_get(__MODULE__, :SINGLETON, fn -> nil end)
  def jstatic_set_SINGLETON(value), do: JR.static_put(__MODULE__, :SINGLETON, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SINGLETON, fn -> jstatic_set_SINGLETON(ImageTypeUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :PNG, nil)
    JR.put(this, :JPG, nil)
    JR.put(this, :GIF, nil)
    JR.put(this, :list, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :PNG, "png")
        JR.rput(this, :JPG, "jpg")
        JR.rput(this, :GIF, "gif")
        JR.rput(this, :list, BasicArrayListD.jnew())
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
        JR.call(JR.get(this, :list), :jm_add, [JR.get(this, :JPG)])
        JR.call(JR.get(this, :list), :jm_add, [JR.get(this, :GIF)])
        JR.call(JR.get(this, :list), :jm_add, [JR.get(this, :PNG)])
    end)
  end


  def jm_isSupported(this, p_mediaFileType) when (is_binary(p_mediaFileType) or is_nil(p_mediaFileType)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :mediaFileType, p_mediaFileType)
        JR.lset(f, :mediaFileType, String.downcase(JR.lget(f, :mediaFileType)))
        (jloop_n66654 = fn jloop_n66654, l_index ->
          if (l_index >= 0) do
            l_name = JR.aget(JR.get(JR.get(this, :list), :objectArray), l_index)
            if (JR.call(JR.lget(f, :mediaFileType), :jm_compareTo, [l_name]) == 0) do
                throw({:jreturn, true})
            end
            jloop_n66654.(jloop_n66654, JR.int32(l_index - 1))
          end
        end
        jloop_n66654.(jloop_n66654, JR.int32(JR.call(JR.get(this, :list), :jm_size, []) - 1)))
        throw({:jreturn, false})
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    ImageTypeUtil.jstatic_SINGLETON()
  end
end


