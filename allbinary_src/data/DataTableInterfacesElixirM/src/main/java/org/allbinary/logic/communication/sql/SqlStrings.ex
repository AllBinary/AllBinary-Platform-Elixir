# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql

defmodule SqlStrings do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(SqlStrings.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :CREATE_DATABASE, nil)
    JR.put(this, :DROP_TABLE, nil)
    JR.put(this, :CREATE_TABLE, nil)
    JR.put(this, :START, nil)
    JR.put(this, :SELECT, nil)
    JR.put(this, :FROM, nil)
    JR.put(this, :SELECT_ALL, nil)
    JR.put(this, :WHERE, nil)
    JR.put(this, :AND, nil)
    JR.put(this, :UPDATE, nil)
    JR.put(this, :SET, nil)
    JR.put(this, :SELECT_ALL_FROM, nil)
    JR.put(this, :DELETE, nil)
    JR.put(this, :LIKE_QUOTE, nil)
    JR.put(this, :INSERT_INTO, nil)
    JR.put(this, :VALUES, nil)
    JR.put(this, :ORDER_BY, nil)
    JR.put(this, :COUNT, nil)
    JR.put(this, :ASC, nil)
    JR.put(this, :DESC, nil)
    JR.put(this, :PRIMARY_KEY, nil)
    JR.put(this, :END, nil)
    JR.put(this, :EQUAL_QUOTE, nil)
    JR.put(this, :CLOSE_QUOTE, nil)
    JR.put(this, :EQUAL_QUOTE_NO_SPACE, nil)
    JR.put(this, :ESCAPE, nil)
    JR.put(this, :DOUBLE_ESCAPE, nil)
    JR.put(this, :MORE_THAN_QUOTE, nil)
    JR.put(this, :LESS_THAN_QUOTE, nil)
    JR.put(this, :SINGLE_QUOTE_COMMA_SEP, nil)
    JR.put(this, :ID, nil)
    JR.put(this, :SQL_STATEMENT_LABEL, nil)
    JR.put(this, :COLUMN_VALUE, nil)
    JR.put(this, :CREATE_RETURN, nil)
    JR.put(this, :FIELD_VALUE, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :CREATE_DATABASE, "CREATE DATABASE ")
        JR.rput(this, :DROP_TABLE, "DROP TABLE ")
        JR.rput(this, :CREATE_TABLE, "CREATE TABLE ")
        JR.rput(this, :START, " (")
        JR.rput(this, :SELECT, "SELECT ")
        JR.rput(this, :FROM, " FROM ")
        JR.rput(this, :SELECT_ALL, "SELECT *")
        JR.rput(this, :WHERE, " WHERE ")
        JR.rput(this, :AND, " AND ")
        JR.rput(this, :UPDATE, "UPDATE ")
        JR.rput(this, :SET, " SET ")
        JR.rput(this, :SELECT_ALL_FROM, JR.str(JR.get(this, :SELECT_ALL)) <> JR.str(JR.get(this, :FROM)))
        JR.rput(this, :DELETE, "DELETE")
        JR.rput(this, :LIKE_QUOTE, " LIKE \"")
        JR.rput(this, :INSERT_INTO, "INSERT INTO ")
        JR.rput(this, :VALUES, " VALUES ('")
        JR.rput(this, :ORDER_BY, "ORDER BY")
        JR.rput(this, :COUNT, "COUNT(")
        JR.rput(this, :ASC, "ASC")
        JR.rput(this, :DESC, "DESC")
        JR.rput(this, :PRIMARY_KEY, "PRIMARY KEY(")
        JR.rput(this, :END, ") )")
        JR.rput(this, :EQUAL_QUOTE, " = \"")
        JR.rput(this, :CLOSE_QUOTE, JR.get(CommonSeps.jm_getInstance(), :QUOTE))
        JR.rput(this, :EQUAL_QUOTE_NO_SPACE, "=\"")
        JR.rput(this, :ESCAPE, "\\")
        JR.rput(this, :DOUBLE_ESCAPE, "\\\\")
        JR.rput(this, :MORE_THAN_QUOTE, " > \"")
        JR.rput(this, :LESS_THAN_QUOTE, " < \"")
        JR.rput(this, :SINGLE_QUOTE_COMMA_SEP, "','")
        JR.rput(this, :ID, "ID")
        JR.rput(this, :SQL_STATEMENT_LABEL, "SQL Statement: ")
        JR.rput(this, :COLUMN_VALUE, "\nColumn Value: ")
        JR.rput(this, :CREATE_RETURN, " Created Successfully")
        JR.rput(this, :FIELD_VALUE, "\nField Value: ")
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


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    SqlStrings.jstatic_instance()
  end
end


