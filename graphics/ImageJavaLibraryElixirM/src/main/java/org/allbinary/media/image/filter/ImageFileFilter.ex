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
# package org.allbinary.media.image.filter

#TWB - replace with file visitor version
defmodule ImageFileFilter do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: FileFilter
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_accept), do: J.File
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    nil
  end

  def jinit(this) do
    FileFilter.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_accept(this, p_f) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(p_f, :jm_isDirectory, []) do
            throw({:jreturn, true})
        end
        l_s = JR.call(p_f, :jm_getName, [])
        l_i = JR.call(l_s, :jm_lastIndexOf, [?.])
        if ((l_i > 0) && (l_i < JR.int32(JR.string_length(l_s) - 1))) do
            l_ext = String.downcase(JR.substring(l_s, JR.int32(l_i + 1)))
            if ((l_ext == "jpg") || (l_ext == "jpeg")) do
                throw({:jreturn, true})
            end
        end
        throw({:jreturn, false})
    end)
  end


  def jm_getDescription(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, "Accepts .jpg and .jpeg files"})
    end)
  end
end


