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
# package org.allbinary.input.motion.button

defmodule TouchButtonLocationHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :totalColumns, 0)
    JR.put(this, :totalRows, 0)
    JR.put(this, :columnsRemainder, 0)
    JR.put(this, :rowsRemainder, 0)
    JR.put(this, :columnsRemainderHalf, 0)
    JR.put(this, :rowsRemainderHalf, 0)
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
        l_buttonSize = JR.get(CommonButtons.jm_getInstance(), :STANDARD_BUTTON_SIZE)
        l_displayInfo = DisplayInfoSingleton.jm_getInstance()
        JR.put(this, :totalColumns, JR.jroundf(JR.fdiv(JR.i2f(JR.call(l_displayInfo, :jm_getLastWidth, [])), JR.i2f(l_buttonSize))))
        JR.put(this, :totalRows, JR.jroundf(JR.fdiv(JR.i2f(JR.call(l_displayInfo, :jm_getLastHeight, [])), JR.i2f(l_buttonSize))))
        JR.put(this, :columnsRemainder, rem(JR.call(l_displayInfo, :jm_getLastWidth, []), l_buttonSize))
        JR.put(this, :columnsRemainderHalf, (Bitwise.bsr(JR.get(this, :columnsRemainder), 1)))
        JR.put(this, :rowsRemainder, rem(JR.call(l_displayInfo, :jm_getLastHeight, []), l_buttonSize))
        JR.put(this, :rowsRemainderHalf, (Bitwise.bsr(JR.get(this, :rowsRemainder), 1)))
    end)
  end


  def jm_getTotalColumns(this) do
    _ = this
    JR.get(this, :totalColumns)
  end


  def jm_getTotalRows(this) do
    _ = this
    JR.get(this, :totalRows)
  end


  def jm_getColumnsRemainder(this) do
    _ = this
    JR.get(this, :columnsRemainder)
  end


  def jm_getRowsRemainder(this) do
    _ = this
    JR.get(this, :rowsRemainder)
  end


  def jm_getColumnsRemainderHalf(this) do
    _ = this
    JR.get(this, :columnsRemainderHalf)
  end


  def jm_getRowsRemainderHalf(this) do
    _ = this
    JR.get(this, :rowsRemainderHalf)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["totalColumns: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.get(this, :totalColumns)])
        JR.call(l_stringBuffer, :jm_append, [" totalRows: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.get(this, :totalRows)])
        JR.call(l_stringBuffer, :jm_append, [" columnsRemainder: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.get(this, :columnsRemainder)])
        JR.call(l_stringBuffer, :jm_append, [" rowsRemainder: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.get(this, :rowsRemainder)])
        JR.call(l_stringBuffer, :jm_append, [" columnsRemainderHalf: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.get(this, :columnsRemainderHalf)])
        JR.call(l_stringBuffer, :jm_append, [" rowsRemainderHalf: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.get(this, :rowsRemainderHalf)])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


