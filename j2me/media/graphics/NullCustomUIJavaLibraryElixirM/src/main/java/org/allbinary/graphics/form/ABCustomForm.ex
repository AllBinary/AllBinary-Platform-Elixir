# Generated Code Do Not Modify
# package org.allbinary.graphics.form

defmodule ABCustomForm do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CustomScreen
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_append), do: ABCustomItem
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
    nil
  end


  def jnew(p_title, p_items, p_backgroundBasicColor, p_foregroundBasicColor) when (is_binary(p_title) or is_nil(p_title)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_title, p_items, p_backgroundBasicColor, p_foregroundBasicColor)
    this
  end

  def jinit(this, p_title, p_items, p_backgroundBasicColor, p_foregroundBasicColor) when (is_binary(p_title) or is_nil(p_title)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      CustomScreen.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_getAllitems(this) do
    _ = this
    JR.anew(0, nil)
  end


  def jm_size(this) do
    _ = this
    0
  end


  def jm_setSelectedIndex(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_setSelectedIndex(this, a1), do: JR.scall(CustomScreen, :jm_setSelectedIndex, [this, a1])


  def jm_getSelectedIndex(this) do
    _ = this
    0
  end


  def jm_deleteAll(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_delete(this, p_itemNum) when is_integer(p_itemNum) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_delete(this, a1), do: JR.scall(CustomScreen, :jm_delete, [this, a1])


  def jm_append(this, p_item) do
    _ = this
    -1
  end


  def jm_insert(this, p_itemNum, p_item) when is_integer(p_itemNum) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_insert(this, a1, a2), do: JR.scall(CustomScreen, :jm_insert, [this, a1, a2])


  def jm_set(this, p_itemNum, p_item) when is_integer(p_itemNum) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_set(this, a1, a2), do: JR.scall(CustomScreen, :jm_set, [this, a1, a2])


  def jm_get(this, p_itemNum) when is_integer(p_itemNum) do
    _ = this
    ABCustomItem.jm_getNullInstance()
  end

  def jm_get(this, a1), do: JR.scall(CustomScreen, :jm_get, [this, a1])


  def jm_getWidth(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getTitle(this) do
    _ = this
    JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)
  end
end


