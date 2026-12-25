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
# package org.allbinary.game.input.mapping

defmodule InputMapping do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addMapping), do: InputToGameKeyMapping
  def jparam_type(:jm_isMapped), do: JavaInput
  def jparam_type(:jm_getMappedInput), do: JavaInput
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :hashtable, nil)
    JR.put(this, :mappedList, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :hashtable, JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, []))
        JR.rput(this, :mappedList, BasicArrayListD.jnew())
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


  def jm_getTotalMapped(this) do
    _ = this
    JR.call(JR.get(this, :hashtable), :jm_size, [])
  end


  def jm_isDefaultNew(this) do
    _ = this
    false
  end


  def jm_getDefault(this) do
    _ = this
    InputToGameKeyMapping.jm_getNullInstance()
  end


  def jm_removeAll(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :hashtable), :jm_clear, [])
        JR.call(JR.get(this, :mappedList), :jm_clear, [])
    end)
  end


  def jm_remove(this, p_input, p_mappedToInput) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        l_stringUtil = StringUtil.jm_getInstance()
        JR.call(l_stringBuffer, :jm_append, [JR.get(CommonLabels.jm_getInstance(), :START_LABEL)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(l_stringUtil, :jm_toString, [p_input])])
        JR.call(l_stringBuffer, :jm_append, [" == "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(l_stringUtil, :jm_toString, [p_mappedToInput])])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "InputMapping::remove"])
        l_list = JR.call(this, :jm_getMappedInput, [p_input])
        if JR.call(l_list, :jm_contains, [p_mappedToInput]) do
            JR.call(l_list, :jm_remove, [p_mappedToInput])
            JR.call(JR.get(this, :mappedList), :jm_remove, [p_mappedToInput])
            JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
            JR.call(l_stringBuffer, :jm_append, ["Removed: "])
            JR.call(l_stringBuffer, :jm_append, [JR.call(l_stringUtil, :jm_toString, [p_input])])
            JR.call(l_stringBuffer, :jm_append, [" == "])
            JR.call(l_stringBuffer, :jm_append, [JR.call(l_stringUtil, :jm_toString, [p_mappedToInput])])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "InputMapping::remove"])
        else
            JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
            JR.call(l_stringBuffer, :jm_append, ["Not Deleted: "])
            JR.call(l_stringBuffer, :jm_append, [JR.call(l_stringUtil, :jm_toString, [p_input])])
            JR.call(l_stringBuffer, :jm_append, [" == "])
            JR.call(l_stringBuffer, :jm_append, [JR.call(l_stringUtil, :jm_toString, [p_mappedToInput])])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "InputMapping::remove"])
        end
    end)
  end


  def jm_addMapping(this, p_inputToGameKeyMapping) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED))})
    end)
  end


  def jm_add(this, p_input, p_mappedToInput) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_list = JR.call(this, :jm_getMappedInput, [p_input])
        if !JR.call(l_list, :jm_contains, [p_mappedToInput]) do
            JR.call(l_list, :jm_add, [p_mappedToInput])
            JR.call(JR.get(this, :mappedList), :jm_add, [p_mappedToInput])
        end
    end)
  end


  def jm_isMapped(this, p_input) do
    _ = this
    JR.call(JR.get(this, :mappedList), :jm_contains, [p_input])
  end


  def jm_getMappedInput(this, p_id) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_mappingInputCanBeNullList = JR.call(JR.get(this, :hashtable), :jm_get, [p_id])
        if (l_mappingInputCanBeNullList == nil) do
            l_list = BasicArrayListD.jnew()
            JR.call(JR.get(this, :hashtable), :jm_put, [p_id, l_list])
            throw({:jreturn, l_list})
        end
        throw({:jreturn, l_mappingInputCanBeNullList})
    end)
  end


  def jm_getHashtable(this) do
    _ = this
    JR.get(this, :hashtable)
  end
end


