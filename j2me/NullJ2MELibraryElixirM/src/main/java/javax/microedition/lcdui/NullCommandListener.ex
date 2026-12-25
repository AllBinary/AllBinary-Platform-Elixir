# Generated Code Do Not Modify
# package javax.microedition.lcdui

defmodule NullCommandListener do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [CommandListener]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NULL_COMMAND_LISTENER(), do: JR.static_get(__MODULE__, :NULL_COMMAND_LISTENER, fn -> nil end)
  def jstatic_set_NULL_COMMAND_LISTENER(value), do: JR.static_put(__MODULE__, :NULL_COMMAND_LISTENER, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_COMMAND_LISTENER, fn -> jstatic_set_NULL_COMMAND_LISTENER(NullCommandListener.jnew()) end)
    end)
    nil
  end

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
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_commandAction(this, p_c, p_d) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


