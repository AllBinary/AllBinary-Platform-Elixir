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
# package org.allbinary.image.gui.ImageToolJFrame

defmodule ImageToolJFrame_Anon_onFiles_1 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [Comparator]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_extractIndexNumberIfAnyFromFileName), do: String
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


  def jm_compare(this, p_file1, p_file2) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_fileNameIndexValue1 = __MODULE__.jm_extractIndexNumberIfAnyFromFileName(this, JR.call(p_file1, :jm_getName, []))
        l_fileNameIndexValue2 = __MODULE__.jm_extractIndexNumberIfAnyFromFileName(this, JR.call(p_file2, :jm_getName, []))
        throw({:jreturn, JR.int32(l_fileNameIndexValue1 - l_fileNameIndexValue2)})
    end)
  end


  def jm_extractIndexNumberIfAnyFromFileName(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :i, 0)
        try do
            l_start = JR.int32(JR.call(p_name, :jm_lastIndexOf, [?_]) + 1)
            l_end = JR.call(p_name, :jm_lastIndexOf, [?.])
            l_number = JR.substring(p_name, l_start, l_end)
            JR.lset(f, :i, JR.parse_integer(l_number, 10, 32))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.lset(f, :i, 0)
                    true -> throw({:jexception, jexception})
                end
        end
        throw({:jreturn, JR.lget(f, :i)})
    end)
  end
end


