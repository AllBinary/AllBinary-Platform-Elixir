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
# package views.generic.basket

defmodule BasketView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: HttpStoreComponentView
  def jinterfaces(), do: [DomNodeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :request, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
    nil
  end


  def jnew(p_transformInfoInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_transformInfoInterface)
    this
  end

  def jinit(this, p_transformInfoInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        HttpStoreComponentView.jinit(this, p_transformInfoInterface)
        BasketView.jinitfields(this)
        JR.rput(this, :request, JR.call(JR.call(this, :jm_getPageContext, []), :jm_getRequest, []))
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_inventoryEntity = JR.call(InventoryEntityFactory.jm_getInstance(), :jm_getInventoryEntityInstance, [])
            l_basketInterface = JR.call(JR.call(JR.call(this, :jm_getWeblisketSession, []), :jm_getOrder, []), :jm_getBasket, [])
            l_basketNode = JR.call(p_document, :jm_createElement, [BasketData.jstatic_BASKET()])
            l_itemsAndNumberInBasket = JR.call(l_basketInterface, :jm_getItems, [])
            JR.lset(f, :numberOfResults, 1)
            l_items = JR.call(l_itemsAndNumberInBasket, :jm_keySet, [])
            l_productArray = JR.call(l_items, :jm_toArray, [])
            l_size = JR.alength(l_productArray)
            (jloop_n76534 = fn jloop_n76534, l_index ->
              if (l_index < l_size) do
                l_product = JR.new_string(JR.aget(l_productArray, l_index))
                l_itemInterface = JR.call(l_inventoryEntity, :jm_getItem, [l_product])
                if (l_itemInterface != nil) do
                    l_basicItemView = BasicItemView.jnew(l_itemInterface, BasicArrayListD.jnew())
                    l_node = JR.call(l_basicItemView, :jm_toXmlNode, [p_document])
                    l_numberInBasket = JR.call(JR.call(l_basketInterface, :jm_getNumberOf, [l_product]), :jm_toString, [])
                    JR.call(l_node, :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(p_document, BasketData.jstatic_ITEMTOTALINBASKET(), l_numberInBasket)])
                    l_itemPrice = JR.call(l_itemInterface, :jm_getPrice, [])
                    l_itemTotal = Money.jnew(l_itemPrice)
                    JR.call(l_itemTotal, :jm_multiply, [JR.call(JR.call(l_basketInterface, :jm_getNumberOf, [l_product]), :jm_intValue, [])])
                    JR.call(l_node, :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(p_document, BasketData.jstatic_ITEMTOTAL(), JR.call(l_itemTotal, :jm_toString, []))])
                    JR.call(l_basketNode, :jm_appendChild, [l_node])
                else
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Product Failed: " <> JR.str(l_product), this, "toXmlNode"])
                end
                JR.lpostinc(f, :numberOfResults, 1, :int32)
                jloop_n76534.(jloop_n76534, JR.int32(l_index + 1))
              end
            end
            jloop_n76534.(jloop_n76534, 0))
            l_totalNumberNode = JR.call(p_document, :jm_createElement, [SearchData.jstatic_TOTAL_NUMBER_ITEMS()])
            l_totalNumberTextNode = JR.call(p_document, :jm_createTextNode, [JR.call(JR.call(l_basketInterface, :jm_getNumberOfItems, []), :jm_toString, [])])
            JR.call(l_totalNumberNode, :jm_appendChild, [l_totalNumberTextNode])
            l_totalWeightNode = JR.call(p_document, :jm_createElement, [BasketData.jstatic_TOTALWEIGHT()])
            l_totalWeightTextNode = JR.call(p_document, :jm_createTextNode, [JR.call(JR.call(l_basketInterface, :jm_getTotalWeight, []), :jm_toString, [])])
            JR.call(l_totalWeightNode, :jm_appendChild, [l_totalWeightTextNode])
            l_subTotalNode = JR.call(p_document, :jm_createElement, [BasketData.jstatic_SUBTOTAL()])
            l_subTotalTextNode = JR.call(p_document, :jm_createTextNode, [JR.call(JR.call(l_basketInterface, :jm_getSubTotal, []), :jm_toString, [])])
            JR.call(l_subTotalNode, :jm_appendChild, [l_subTotalTextNode])
            JR.call(l_basketNode, :jm_appendChild, [l_totalNumberNode])
            JR.call(l_basketNode, :jm_appendChild, [l_totalWeightNode])
            JR.call(l_basketNode, :jm_appendChild, [l_subTotalNode])
            throw({:jreturn, l_basketNode})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :XSLLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, "toXmlNode", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_addDomNodeInterfaces(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_addDomNodeInterface, [this])
    end)
  end


  def jm_view(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(this, :jm_addDomNodeInterfaces, [])
            throw({:jreturn, JR.scall(HttpStoreComponentView, :jm_view, [this])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "view()", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


