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
# package views.generic.inventory

defmodule InventorySearchLoopInfo do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :lastPage, 0)
    JR.put(this, :currentPage, 0)
    JR.put(this, :numberOfResultsOnCurrentPage, 0)
    JR.put(this, :numberOfResults, 0)
    JR.put(this, :CURRENT, nil)
    JR.put(this, :NUM, nil)
    JR.put(this, :LAST, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :lastPage, -1)
        JR.put(this, :currentPage, -1)
        JR.put(this, :numberOfResultsOnCurrentPage, 0)
        JR.put(this, :numberOfResults, 0)
        JR.rput(this, :CURRENT, "current: ")
        JR.rput(this, :NUM, " num: ")
        JR.rput(this, :LAST, " last: ")
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :CURRENT)])
        JR.call(l_stringBuffer, :jm_appendint, [JR.get(this, :currentPage)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :NUM)])
        JR.call(l_stringBuffer, :jm_appendint, [JR.get(this, :numberOfResults)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :LAST)])
        JR.call(l_stringBuffer, :jm_appendint, [JR.get(this, :lastPage)])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


