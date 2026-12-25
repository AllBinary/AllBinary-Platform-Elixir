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
# package org.allbinary.logic.io.file.directory

defmodule SubDirectory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(:jm_toString, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_search), do: AbFile
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(SubDirectory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :directory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :directory, Directory.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    SubDirectory.jstatic_instance()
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


  def jm_search(this, p_level, p_file) when is_integer(p_level) do
    _ = this
    JR.call(JR.get(this, :directory), :jm_search, [p_level, p_file, true])
  end

  def jm_search(this, p_searchValue, p_file) when (is_binary(p_searchValue) or is_nil(p_searchValue)) do
    _ = this
    JR.call(JR.get(this, :directory), :jm_search, [p_searchValue, p_file, true])
  end

  def jm_search(this, p_fileFilter, p_file) do
    _ = this
    JR.call(JR.get(this, :directory), :jm_search, [p_fileFilter, p_file, true])
  end


  def jm_search(this, p_file) do
    _ = this
    JR.call(JR.get(this, :directory), :jm_search, [p_file, true])
  end




  def jm_toString(p_files) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        l_NEW_LINE = JR.get(CommonSeps.jm_getInstance(), :NEW_LINE)
        l_size = JR.call(p_files, :jm_size, [])
        (jloop_n68618 = fn jloop_n68618, l_index ->
          if (l_index < l_size) do
            l_file = JR.call(p_files, :jm_get, [l_index])
            JR.call(l_stringBuffer, :jm_append, [JR.call(l_file, :jm_getPath, [])])
            JR.call(l_stringBuffer, :jm_append, [l_NEW_LINE])
            jloop_n68618.(jloop_n68618, JR.int32(l_index + 1))
          end
        end
        jloop_n68618.(jloop_n68618, 0))
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


