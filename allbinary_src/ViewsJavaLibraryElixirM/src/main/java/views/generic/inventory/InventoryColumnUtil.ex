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
# package views.generic.inventory

defmodule InventoryColumnUtil do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(InventoryColumnUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :basicItemData, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :basicItemData, BasicItemData.jm_getInstance())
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
    InventoryColumnUtil.jstatic_instance()
  end


  def jm_getColumnWhereLike(this, p_inventoryEntity, p_category, p_column) when (is_binary(p_category) or is_nil(p_category)) and (is_binary(p_column) or is_nil(p_column)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Start Category: " <> JR.str(p_category), this, "getKeywords"])
        l_keywords = BasicArrayListD.jnew()
        l_vectorOfHashMaps = JR.call(p_inventoryEntity, :jm_getAllRows, [])
        l_size = JR.call(l_vectorOfHashMaps, :jm_size, [])
        (jloop_n71768 = fn jloop_n71768, l_index ->
          if (l_index < l_size) do
            l_hashMap = JR.call(l_vectorOfHashMaps, :jm_get, [l_index])
            l_categoryName = JR.call(l_hashMap, :jm_get, [JR.get(JR.get(this, :basicItemData), :CATEGORY)])
            if (!JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [l_categoryName]) && String.starts_with?(l_categoryName, p_category)) do
                JR.call(l_keywords, :jm_add, [JR.call(l_hashMap, :jm_get, [p_column])])
            end
            jloop_n71768.(jloop_n71768, JR.int32(l_index + 1))
          end
        end
        jloop_n71768.(jloop_n71768, 0))
        throw({:jreturn, l_keywords})
    end)
  end
end


