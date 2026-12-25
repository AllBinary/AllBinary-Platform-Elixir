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
# package org.allbinary.business.user.commerce.inventory.item.group

defmodule BasicGroupItemData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_ITEM_ONE(), do: "BASICGROUPITEM_ONE"
  def jstatic_set_ITEM_ONE(value), do: JR.static_put(__MODULE__, :ITEM_ONE, value)
def jstatic_ITEM_TWO(), do: "BASICGROUPITEM_TWO"
  def jstatic_set_ITEM_TWO(value), do: JR.static_put(__MODULE__, :ITEM_TWO, value)
def jstatic_ITEM_THREE(), do: "BASICGROUPITEM_THREE"
  def jstatic_set_ITEM_THREE(value), do: JR.static_put(__MODULE__, :ITEM_THREE, value)
def jstatic_ITEM_FOUR(), do: "BASICGROUPITEM_FOUR"
  def jstatic_set_ITEM_FOUR(value), do: JR.static_put(__MODULE__, :ITEM_FOUR, value)
def jstatic_ITEM_FIVE(), do: "BASICGROUPITEM_FIVE"
  def jstatic_set_ITEM_FIVE(value), do: JR.static_put(__MODULE__, :ITEM_FIVE, value)
def jstatic_ITEM_SIX(), do: "BASICGROUPITEM_SIX"
  def jstatic_set_ITEM_SIX(value), do: JR.static_put(__MODULE__, :ITEM_SIX, value)
def jstatic_ITEM_SEVEN(), do: "BASICGROUPITEM_SEVEN"
  def jstatic_set_ITEM_SEVEN(value), do: JR.static_put(__MODULE__, :ITEM_SEVEN, value)
def jstatic_ITEM_EIGHT(), do: "BASICGROUPITEM_EIGHT"
  def jstatic_set_ITEM_EIGHT(value), do: JR.static_put(__MODULE__, :ITEM_EIGHT, value)
def jstatic_ITEM_NINE(), do: "BASICGROUPITEM_NINE"
  def jstatic_set_ITEM_NINE(value), do: JR.static_put(__MODULE__, :ITEM_NINE, value)
def jstatic_ITEM_TEN(), do: "BASICGROUPITEM_TEN"
  def jstatic_set_ITEM_TEN(value), do: JR.static_put(__MODULE__, :ITEM_TEN, value)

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
end


