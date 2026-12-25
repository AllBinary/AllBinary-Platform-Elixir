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
# package org.allbinary.logic.io.file.visitor

defmodule BooleanFileVisitor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [VisitorInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setFilterStringBasicArrayList), do: BasicArrayList
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :commonStrings, nil)
    JR.put(this, :filterStringBasicArrayList, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        
    nil
  end


  def jnew(p_filterStringBasicArrayList) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_filterStringBasicArrayList)
    this
  end

  def jinit(this, p_filterStringBasicArrayList) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setFilterStringBasicArrayList, [p_filterStringBasicArrayList])
        PreLogUtil.jm_put("Filter BasicArrayList: " <> JR.str(JR.call(JR.call(this, :jm_getFilterStringBasicArrayList, []), :jm_toString, [])), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR))
    end)
  end


  def jm_visit(this, p_anyType) do
    cond do
      JR.instance_of(p_anyType, AbFile) -> jm_visit__LAbFile_2(this, p_anyType)
      true -> jm_visit__LAny_2(this, p_anyType)
    end
  end

  # Java overload visit(AbFile file) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_visit__LAny_2(this, p_anyType) do
    _ = this
    JR.call(this, :jm_visit, [p_anyType])
  end

  def jm_visit__LAbFile_2(this, p_file) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_list = JR.call(this, :jm_getFilterStringBasicArrayList, [])
        l_size = JR.call(l_list, :jm_size, [])
        JR.lset(f, :nextFileFilterString, nil)
        (jloop_n68426 = fn jloop_n68426, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :nextFileFilterString, JR.call(l_list, :jm_get, [l_index]))
            if JR.call(JR.call(this, :jm_visit, [p_file, JR.lget(f, :nextFileFilterString)]), :jm_booleanValue, []) do
                throw({:jreturn, true})
            end
            jloop_n68426.(jloop_n68426, JR.int32(l_index + 1))
          end
        end
        jloop_n68426.(jloop_n68426, 0))
        throw({:jreturn, false})
    end)
  end



  def jm_getFilterStringBasicArrayList(this) do
    _ = this
    JR.get(this, :filterStringBasicArrayList)
  end


  def jm_setFilterStringBasicArrayList(this, p_filterStringBasicArrayList) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :filterStringBasicArrayList, p_filterStringBasicArrayList)
    end)
  end


  def jm_visit(this, p_file, p_fileNameString) when (is_binary(p_fileNameString) or is_nil(p_fileNameString)) do
    _ = this
    false
  end
end


