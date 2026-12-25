# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql

defmodule SqlTypeStrings do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(SqlTypeStrings.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :CHAR_COLUMN, nil)
    JR.put(this, :INT_COLUMN, nil)
    JR.put(this, :MAX_SIZE, nil)
    JR.put(this, :SIXTY_SIZE, nil)
    JR.put(this, :NOT_NULL, nil)
    JR.put(this, :ONE_SIZE, nil)
    JR.put(this, :TWO_SIZE, nil)
    JR.put(this, :THREE_SIZE, nil)
    JR.put(this, :SIX_SIZE, nil)
    JR.put(this, :ELEVEN_SIZE, nil)
    JR.put(this, :TWELVE_SIZE, nil)
    JR.put(this, :ONE_KB_CHAR_COLUMN, nil)
    JR.put(this, :MAX_CHAR_COLUMN, nil)
    JR.put(this, :MAX_CHAR_COLUMN_NOT_NULL, nil)
    JR.put(this, :SIXTY_CHAR_COLUMN_NOT_NULL, nil)
    JR.put(this, :ONE_CHAR_COLUMN_NOT_NULL, nil)
    JR.put(this, :SIX_CHAR_COLUMN_NOT_NULL, nil)
    JR.put(this, :TWELVE_CHAR_COLUMN_NOT_NULL, nil)
    JR.put(this, :TWO_INT_NOT_NULL, nil)
    JR.put(this, :THREE_INT_NOT_NULL, nil)
    JR.put(this, :FOUR_INT_NOT_NULL, nil)
    JR.put(this, :MAX_INT_NOT_NULL, nil)
    JR.put(this, :MAX_INT_UNSIGNED, nil)
    JR.put(this, :MAX_INT_UNSIGNED_NOT_NULL, nil)
    JR.put(this, :MAX_BIG_INT_NOT_NULL, nil)
    JR.put(this, :MAX_BIG_INT_UNSIGNED, nil)
    JR.put(this, :MAX_BIG_INT_UNSIGNED_NOT_NULL, nil)
    JR.put(this, :MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL, nil)
    JR.put(this, :LONG_BLOB, nil)
    JR.put(this, :BLOB, nil)
    JR.put(this, :BLOB_NOT_NULL, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :CHAR_COLUMN, "VARCHAR")
        JR.rput(this, :INT_COLUMN, "VARCHAR")
        JR.rput(this, :MAX_SIZE, "(255)")
        JR.rput(this, :SIXTY_SIZE, "(60)")
        JR.rput(this, :NOT_NULL, "NOT NULL")
        JR.rput(this, :ONE_SIZE, "(1)")
        JR.rput(this, :TWO_SIZE, "(2)")
        JR.rput(this, :THREE_SIZE, "(3)")
        JR.rput(this, :SIX_SIZE, "(6)")
        JR.rput(this, :ELEVEN_SIZE, "(11)")
        JR.rput(this, :TWELVE_SIZE, "(12)")
        JR.rput(this, :ONE_KB_CHAR_COLUMN, JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)]), :jm_append, [JR.get(this, :CHAR_COLUMN)]), :jm_append, ["(1024)"]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :COMMA_SEP)]), :jm_toString, []))
        JR.rput(this, :MAX_CHAR_COLUMN, JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)]), :jm_append, [JR.get(this, :CHAR_COLUMN)]), :jm_append, [JR.get(this, :MAX_SIZE)]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :COMMA_SEP)]), :jm_toString, []))
        JR.rput(this, :MAX_CHAR_COLUMN_NOT_NULL, JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)]), :jm_append, [JR.get(this, :CHAR_COLUMN)]), :jm_append, [JR.get(this, :MAX_SIZE)]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)]), :jm_append, [JR.get(this, :NOT_NULL)]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :COMMA_SEP)]), :jm_toString, []))
        JR.rput(this, :SIXTY_CHAR_COLUMN_NOT_NULL, JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)]), :jm_append, [JR.get(this, :CHAR_COLUMN)]), :jm_append, [JR.get(this, :SIXTY_SIZE)]), :jm_append, [JR.get(this, :NOT_NULL)]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :COMMA_SEP)]), :jm_toString, []))
        JR.rput(this, :ONE_CHAR_COLUMN_NOT_NULL, JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)]), :jm_append, [JR.get(this, :CHAR_COLUMN)]), :jm_append, [JR.get(this, :ONE_SIZE)]), :jm_append, [JR.get(this, :NOT_NULL)]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :COMMA_SEP)]), :jm_toString, []))
        JR.rput(this, :SIX_CHAR_COLUMN_NOT_NULL, JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)]), :jm_append, [JR.get(this, :CHAR_COLUMN)]), :jm_append, [JR.get(this, :SIX_SIZE)]), :jm_append, [JR.get(this, :NOT_NULL)]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :COMMA_SEP)]), :jm_toString, []))
        JR.rput(this, :TWELVE_CHAR_COLUMN_NOT_NULL, JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)]), :jm_append, [JR.get(this, :CHAR_COLUMN)]), :jm_append, [JR.get(this, :TWELVE_SIZE)]), :jm_append, [JR.get(this, :NOT_NULL)]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :COMMA_SEP)]), :jm_toString, []))
        JR.rput(this, :TWO_INT_NOT_NULL, " INT(2) NOT NULL, ")
        JR.rput(this, :THREE_INT_NOT_NULL, " INT(3) NOT NULL, ")
        JR.rput(this, :FOUR_INT_NOT_NULL, " INT(4) NOT NULL, ")
        JR.rput(this, :MAX_INT_NOT_NULL, " INT(11) NOT NULL, ")
        JR.rput(this, :MAX_INT_UNSIGNED, " INT(11) UNSIGNED, ")
        JR.rput(this, :MAX_INT_UNSIGNED_NOT_NULL, " INT(11) UNSIGNED NOT NULL, ")
        JR.rput(this, :MAX_BIG_INT_NOT_NULL, " BIGINT(19) NOT NULL, ")
        JR.rput(this, :MAX_BIG_INT_UNSIGNED, " BIGINT(19) UNSIGNED, ")
        JR.rput(this, :MAX_BIG_INT_UNSIGNED_NOT_NULL, " BIGINT(19) UNSIGNED NOT NULL, ")
        JR.rput(this, :MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL, " BIGINT(19) UNSIGNED AUTO_INCREMENT NOT NULL,")
        JR.rput(this, :LONG_BLOB, " LONGBLOB, ")
        JR.rput(this, :BLOB, " BLOB, ")
        JR.rput(this, :BLOB_NOT_NULL, " BLOB NOT NULL, ")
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
    SqlTypeStrings.jstatic_instance()
  end
end


