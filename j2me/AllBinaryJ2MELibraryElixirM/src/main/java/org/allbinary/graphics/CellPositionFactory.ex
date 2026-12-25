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
# package org.allbinary.graphics

defmodule CellPositionFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_SINGLETON(), do: JR.static_get(__MODULE__, :SINGLETON, fn -> nil end)
  def jstatic_set_SINGLETON(value), do: JR.static_put(__MODULE__, :SINGLETON, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SINGLETON, fn -> jstatic_set_SINGLETON(CellPositionFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :NONE, nil)
    JR.put(this, :cellPositionArray, nil)
    JR.put(this, :columns, 0)
    JR.put(this, :rows, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :NONE, CellPosition.jnew(-1, -1, -1, -1))
        JR.rput(this, :cellPositionArray, JR.anew_of(0, fn -> JR.anew(0, nil) end))
        
        
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    CellPositionFactory.jstatic_SINGLETON()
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


  def jm_init(this, p_columns, p_rows) when is_integer(p_columns) and is_integer(p_rows) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_commonStrings = CommonStrings.jm_getInstance()
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["Init: columns: "])
        JR.call(l_stringBuffer, :jm_appendint, [p_columns])
        JR.call(l_stringBuffer, :jm_append, [" rows: "])
        JR.call(l_stringBuffer, :jm_appendint, [p_rows])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, JR.get(l_commonStrings, :INIT)])
        JR.rput(this, :cellPositionArray, JR.anew_of(p_columns, fn -> JR.anew(p_rows, nil) end))
        JR.put(this, :columns, p_columns)
        JR.put(this, :rows, p_rows)
        (jloop_n68188 = fn jloop_n68188, l_column ->
          if (l_column < p_columns) do
            (jloop_n68196 = fn jloop_n68196, l_row ->
              if (l_row < p_rows) do
                JR.call(this, :jm_createInstance, [l_column, l_row])
                jloop_n68196.(jloop_n68196, JR.int32(l_row + 1))
              end
            end
            jloop_n68196.(jloop_n68196, 0))
            jloop_n68188.(jloop_n68188, JR.int32(l_column + 1))
          end
        end
        jloop_n68188.(jloop_n68188, 0))
    end)
  end


  def jm_getInstanceColRow(this, p_i_column, p_i_row) when is_integer(p_i_column) and is_integer(p_i_row) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            throw({:jreturn, JR.aget(JR.aget(JR.get(this, :cellPositionArray), p_i_column), p_i_row)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["columns: "]), :jm_appendint, [JR.call(this, :jm_getColumns, [])]), :jm_append, [" rows: "]), :jm_appendint, [JR.call(this, :jm_getRows, [])]), :jm_append, [" col: "]), :jm_appendint, [p_i_column]), :jm_append, [" row: "]), :jm_appendint, [p_i_row]), :jm_toString, []), this, JR.get(l_commonStrings, :GET_INSTANCE), JR.lget(f, :e)])
            throw({:jreturn, JR.get(this, :NONE)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_createInstance(this, p_i_column, p_i_row) when is_integer(p_i_column) and is_integer(p_i_row) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :cellPositionCanBeNull, JR.aget(JR.aget(JR.get(this, :cellPositionArray), p_i_column), p_i_row))
        if (JR.lget(f, :cellPositionCanBeNull) == nil) do
            JR.lset(f, :cellPositionCanBeNull, CellPosition.jnew(p_i_column, p_i_row, JR.get(this, :columns), JR.get(this, :rows)))
            JR.aset(JR.aget(JR.get(this, :cellPositionArray), p_i_column), p_i_row, JR.lget(f, :cellPositionCanBeNull))
        end
        throw({:jreturn, JR.lget(f, :cellPositionCanBeNull)})
    end)
  end


  def jm_getColumns(this) do
    _ = this
    JR.get(this, :columns)
  end


  def jm_getRows(this) do
    _ = this
    JR.get(this, :rows)
  end
end


