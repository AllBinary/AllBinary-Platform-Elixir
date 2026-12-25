# Generated Code Do Not Modify
# package org.allbinary.game.input

defmodule AndroidGameKey do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JavaInput
  def jstatic_method?(:jm_getString, 1), do: true
  def jstatic_method?(_, _), do: false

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


  def jnew(p_keyCode, p_name) when is_integer(p_keyCode) and (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_keyCode, p_name)
    this
  end

  def jinit(this, p_keyCode, p_name) when is_integer(p_keyCode) and (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        JavaInput.jinit(this, p_keyCode, p_name)
        AndroidGameKey.jinitfields(this)
        l_inputFactory = InputFactory.jm_getInstance()
        JR.aset(JR.get(l_inputFactory, :inputIntegerArray), JR.call(this, :jm_getId, []), this)
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, "AndroidGameKey: " <> JR.str(JR.scall(JavaInput, :jm_toString, [this]))})
    end)
  end


  def jm_getString(p_keyCode) when is_integer(p_keyCode) do
    JR.method(fn ->
      _ = nil
        l_input = JR.call(InputFactory.jm_getInstance(), :jm_getInstanceById, [p_keyCode])
        if (l_input != nil) do
            throw({:jreturn, JR.call(l_input, :jm_getName, [])})
        else
            throw({:jreturn, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)})
        end
    end)
  end

  def jm_getString(a1), do: JR.scall(JavaInput, :jm_getString, [a1])
end


