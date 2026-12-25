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
# package admin.taghelpers

defmodule InventoryItemViewParentTagHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getInventoryItemView), do: HelperTag
  def jparam_type(:jm_getDownloadableInventoryItemView), do: HelperTag
  def jparam_type(:jm_getRequestMapInterface), do: HelperTag
  def jparam_type(:jm_checkForValidationViewHelper), do: JObject
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(InventoryItemViewParentTagHelper.jnew()) end)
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


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    InventoryItemViewParentTagHelper.jstatic_instance()
  end


  def jm_getInventoryItemView(this, p_inventoryTag) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_inventoryTag != nil) do
            JR.call(this, :jm_checkForValidationViewHelper, [JR.call(p_inventoryTag, :jm_getHelper, [])])
            l_validationViewHelper = JR.call(p_inventoryTag, :jm_getHelper, [])
            l_viewObject = JR.call(l_validationViewHelper, :jm_getViewObject, [])
            if (JR.call(l_viewObject, :jm_getTypeId, []) != InventoryItemView.jstatic_TYPE_ID()) do
                l_stringBuffer = StringMaker.jnew()
                JR.call(l_stringBuffer, :jm_append, ["Must have "])
                JR.call(l_stringBuffer, :jm_append, ["InventoryItemView and not: "])
                JR.call(l_stringBuffer, :jm_append, [JR.class_name(JR.call(p_inventoryTag, :jm_getHelper, []))])
                throw({:jexception, JR.exception("Exception", JR.call(l_stringBuffer, :jm_toString, []))})
            end
            throw({:jreturn, l_viewObject})
        else
            throw({:jexception, JR.exception("Exception", "Must have parent tag.")})
        end
    end)
  end


  def jm_getDownloadableInventoryItemView(this, p_inventoryTag) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_inventoryTag != nil) do
            JR.call(this, :jm_checkForValidationViewHelper, [JR.call(p_inventoryTag, :jm_getHelper, [])])
            l_validationViewHelper = JR.call(p_inventoryTag, :jm_getHelper, [])
            l_viewObject = JR.call(l_validationViewHelper, :jm_getViewObject, [])
            if (JR.call(l_viewObject, :jm_getTypeId, []) != DownloadableInventoryItemView.jstatic_TYPE_ID()) do
                l_stringBuffer = StringMaker.jnew()
                JR.call(l_stringBuffer, :jm_append, ["Must have "])
                JR.call(l_stringBuffer, :jm_append, ["DownloadableInventoryItemView and not: "])
                JR.call(l_stringBuffer, :jm_append, [JR.class_name(JR.call(p_inventoryTag, :jm_getHelper, []))])
                throw({:jexception, JR.exception("Exception", JR.call(l_stringBuffer, :jm_toString, []))})
            end
            throw({:jreturn, l_viewObject})
        else
            throw({:jexception, JR.exception("Exception", "Must have parent tag.")})
        end
    end)
  end


  def jm_getRequestMapInterface(this, p_inventoryTag) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_inventoryTag != nil) do
            JR.call(this, :jm_checkForValidationViewHelper, [JR.call(p_inventoryTag, :jm_getHelper, [])])
            l_validationViewHelper = JR.call(p_inventoryTag, :jm_getHelper, [])
            l_viewObject = JR.call(l_validationViewHelper, :jm_getViewObject, [])
            if ((JR.call(l_viewObject, :jm_getTypeId, []) != InventoryItemView.jstatic_TYPE_ID()) && (JR.call(l_viewObject, :jm_getTypeId, []) != DownloadableInventoryItemView.jstatic_TYPE_ID())) do
                l_stringBuffer = StringMaker.jnew()
                JR.call(l_stringBuffer, :jm_append, ["Must have "])
                JR.call(l_stringBuffer, :jm_append, ["specific TYPE_ID and not: "])
                JR.call(l_stringBuffer, :jm_append, [JR.class_name(JR.call(p_inventoryTag, :jm_getHelper, []))])
                throw({:jexception, JR.exception("Exception", JR.call(l_stringBuffer, :jm_toString, []))})
            end
            throw({:jreturn, l_viewObject})
        else
            throw({:jexception, JR.exception("Exception", "Must have parent tag.")})
        end
    end)
  end


  def jm_checkForValidationViewHelper(this, p_helperObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !(JR.instance_of(p_helperObject, ValidationViewHelper)) do
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, ["Must have "])
            JR.call(l_stringBuffer, :jm_append, ["ValidationViewHelper"])
            JR.call(l_stringBuffer, :jm_append, ["and not: "])
            JR.call(l_stringBuffer, :jm_append, [JR.class_name(p_helperObject)])
            throw({:jexception, JR.exception("Exception", JR.call(l_stringBuffer, :jm_toString, []))})
        end
    end)
  end
end


