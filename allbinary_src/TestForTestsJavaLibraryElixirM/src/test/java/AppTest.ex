# Generated Code Do Not Modify

defmodule AppTest do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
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

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_testAddition(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        Assertions.jm_assertEquals(2, JR.int32(1 + 1))
    end)
  end


  def jm_testStringEquality(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_expected = "Hello World!"
        l_actual = "Hello World!"
        Assertions.jm_assertEquals(l_expected, l_actual)
    end)
  end


  def jm_testBooleanAssertions(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        Assertions.jm_assertTrue(true)
        Assertions.jm_assertFalse(false)
    end)
  end
end


