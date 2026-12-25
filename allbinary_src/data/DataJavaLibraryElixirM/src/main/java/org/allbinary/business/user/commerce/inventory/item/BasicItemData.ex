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
# package org.allbinary.business.user.commerce.inventory.item

defmodule BasicItemData do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(BasicItemData.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :ITEM, nil)
    JR.put(this, :TOTAL, nil)
    JR.put(this, :ID, nil)
    JR.put(this, :NUMBER, nil)
    JR.put(this, :INBASKETS, nil)
    JR.put(this, :WEIGHT, nil)
    JR.put(this, :NEWORUSED, nil)
    JR.put(this, :SUMMARY, nil)
    JR.put(this, :DISTRIBUTOR, nil)
    JR.put(this, :IDUSEDBYDISTRIBUTOR, nil)
    JR.put(this, :PRODUCEDBY, nil)
    JR.put(this, :PRODUCTIONDATE, nil)
    JR.put(this, :STARTPRODUCTIONDATE, nil)
    JR.put(this, :DESCRIPTION, nil)
    JR.put(this, :KEYWORDS, nil)
    JR.put(this, :CATEGORY, nil)
    JR.put(this, :TYPE, nil)
    JR.put(this, :IMAGE, nil)
    JR.put(this, :SMALLIMAGE, nil)
    JR.put(this, :MEDIUMIMAGE, nil)
    JR.put(this, :LARGEIMAGE, nil)
    JR.put(this, :PRICE, nil)
    JR.put(this, :COMMENT, nil)
    JR.put(this, :CUSTOMS, nil)
    JR.put(this, :DOWNLOADS, nil)
    JR.put(this, :GROUPS, nil)
    JR.put(this, :OPTIONS, nil)
    JR.put(this, :PERMISSIONS, nil)
    JR.put(this, :SPECIALS, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :ITEM, "BASICITEM")
        JR.rput(this, :TOTAL, "BASICITEM_TOTAL")
        JR.rput(this, :ID, "BASICITEM_ID")
        JR.rput(this, :NUMBER, "BASICITEM_NUMBER")
        JR.rput(this, :INBASKETS, "BASICITEM_IN_BASKETS")
        JR.rput(this, :WEIGHT, "BASICITEM_WEIGHT")
        JR.rput(this, :NEWORUSED, "BASICITEM_NEW_OR_USED")
        JR.rput(this, :SUMMARY, "BASICITEM_SUMMARY")
        JR.rput(this, :DISTRIBUTOR, "BASICITEM_DISTRIBUTOR")
        JR.rput(this, :IDUSEDBYDISTRIBUTOR, "BASICITEM_IDUSEDBYDISTRIBUTOR")
        JR.rput(this, :PRODUCEDBY, "BASICITEM_PRODUCEDBY")
        JR.rput(this, :PRODUCTIONDATE, "BASICITEM_PRODUCTIONDATE")
        JR.rput(this, :STARTPRODUCTIONDATE, "BASICITEM_STARTPRODUCTIONDATE")
        JR.rput(this, :DESCRIPTION, "BASICITEM_DESCRIPTION")
        JR.rput(this, :KEYWORDS, "BASICITEM_KEYWORDS")
        JR.rput(this, :CATEGORY, "BASICITEM_CATEGORY")
        JR.rput(this, :TYPE, "BASICITEM_TYPE")
        JR.rput(this, :IMAGE, "BASICITEM_IMG")
        JR.rput(this, :SMALLIMAGE, "BASICITEM_SMALL_IMG")
        JR.rput(this, :MEDIUMIMAGE, "BASICITEM_MEDIUM_IMG")
        JR.rput(this, :LARGEIMAGE, "BASICITEM_LARGE_IMG")
        JR.rput(this, :PRICE, "BASICITEM_PRICE")
        JR.rput(this, :COMMENT, "BASICITEM_COMMENT")
        JR.rput(this, :CUSTOMS, "BASICITEM_CUSTOMS")
        JR.rput(this, :DOWNLOADS, "BASICITEM_DOWNLOADS")
        JR.rput(this, :GROUPS, "BASICITEM_GROUPS")
        JR.rput(this, :OPTIONS, "BASICITEM_OPTIONS")
        JR.rput(this, :PERMISSIONS, "BASICITEM_PERMISSIONS")
        JR.rput(this, :SPECIALS, "BASICITEM_SPECIALS")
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
    BasicItemData.jstatic_instance()
  end
end


