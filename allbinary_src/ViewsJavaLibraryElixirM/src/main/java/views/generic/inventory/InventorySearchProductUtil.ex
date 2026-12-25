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

defmodule InventorySearchProductUtil do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(InventorySearchProductUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :ITEM_NOT_FOUND, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :ITEM_NOT_FOUND, "Item Not Found.")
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
    InventorySearchProductUtil.jstatic_instance()
  end


  def jm_getProduct(this, p_abeClientInformation, p_searchRequest, p_product) when (is_binary(p_product) or is_nil(p_product)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_inventoryEntityInterface = JR.call(InventoryEntityFactory.jm_getInstance(), :jm_getInventoryEntityInstance, [])
            l_itemInterface = JR.call(l_inventoryEntityInterface, :jm_getItem, [p_product])
            if (l_itemInterface != nil) do
                l_viewDocumentInterface = TransformStoreDocumentFactory.jm_getInstance(p_searchRequest)
                JR.call(JR.call(l_viewDocumentInterface, :jm_getBaseNode, []), :jm_appendChild, [JR.call(BasicItemView.jnew(l_itemInterface, BasicArrayListD.jnew()), :jm_toXmlNode, [JR.call(l_viewDocumentInterface, :jm_getDoc, [])])])
                l_success = XmlDocumentHelper.jm_toString(JR.call(l_viewDocumentInterface, :jm_getDoc, []))
                l_outputStr = JR.call(StoreTransformer.jnew(p_abeClientInformation, TransformInfoHttpSearch.jnew(p_searchRequest)), :jm_translate, [l_success])
                throw({:jreturn, l_outputStr})
            else
                throw({:jreturn, JR.get(this, :ITEM_NOT_FOUND)})
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PRODUCTSEARCHLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, "getProduct", JR.lget(f, :e)])
            end
            throw({:jexception, JR.exception("Exception", "Failed to getProduct")})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


