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
# package views.generic.address.shipping

defmodule AddTaxValidationView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ShippingAddressView
  def jinterfaces(), do: [ValidationComponentInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toValidationInfoNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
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
        ShippingAddressView.jinit(this, p_transformInfoInterface)
        AddTaxValidationView.jinitfields(this)
    end)
  end


  def jm_isValid(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.rput(this, :streetAddress, StreetAddress.jnew(JR.call(this, :jm_getRequest, [])))
            l_storeFrontInterface = StoreFrontFactory.jm_getInstance(JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getStoreName, []))
            l_taxInterface = JR.call(TaxFactory.jm_getInstance(), :jm_getInstance, [JR.get(this, :abeClientInformation), l_storeFrontInterface])
            if (l_taxInterface == nil) do
                throw({:jreturn, false})
            end
            if (JR.call(l_taxInterface, :jm_isValid, [JR.get(this, :streetAddress), l_storeFrontInterface]) == false) do
                throw({:jreturn, false})
            end
            l_billingAddressesEntity = ShippingAddressesEntity.jnew(JR.call(JR.call(this, :jm_getWeblisketSession, []), :jm_getUserName, []))
            l_streetAddressList = JR.call(l_billingAddressesEntity, :jm_get, [])
            if (l_streetAddressList == nil) do
                throw({:jreturn, false})
            end
            l_size = JR.call(l_streetAddressList, :jm_size, [])
            (jloop_n76924 = fn jloop_n76924, l_index ->
              if (l_index < l_size) do
                l_aStreetAddress = JR.call(l_streetAddressList, :jm_get, [l_index])
                if (JR.call(JR.call(l_aStreetAddress, :jm_getName, []), :jm_compareTo, [ShippingAddressData.jstatic_TAX()]) == 0) do
                    throw({:jreturn, false})
                end
                jloop_n76924.(jloop_n76924, JR.int32(l_index + 1))
              end
            end
            jloop_n76924.(jloop_n76924, 0))
            throw({:jreturn, true})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEWERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Failed to validate", this, JR.get(JR.get(this, :commonStrings), :IS_VALID), JR.lget(f, :e)])
            end
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_validationInfo(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_stringBuffer = StringMaker.jnew()
            l_storeFrontInterface = StoreFrontFactory.jm_getInstance(JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getStoreName, []))
            l_taxInterface = JR.call(TaxFactory.jm_getInstance(), :jm_getInstance, [JR.get(this, :abeClientInformation), l_storeFrontInterface])
            if (l_taxInterface == nil) do
                JR.call(l_stringBuffer, :jm_append, ["Unable to Load Tax Component<br/>"])
            else
                if (JR.call(l_taxInterface, :jm_isValid, [JR.get(this, :streetAddress), l_storeFrontInterface]) == false) do
                    JR.call(l_stringBuffer, :jm_append, ["Unable to validate address with Tax Component<br/>"])
                end
            end
            l_billingAddressesEntity = ShippingAddressesEntity.jnew(JR.call(JR.call(this, :jm_getWeblisketSession, []), :jm_getUserName, []))
            l_streetAddressList = JR.call(l_billingAddressesEntity, :jm_get, [])
            l_size = JR.call(l_streetAddressList, :jm_size, [])
            (jloop_n77881 = fn jloop_n77881, l_index ->
              if (l_index < l_size) do
                l_aStreetAddress = JR.call(l_streetAddressList, :jm_get, [l_index])
                if (JR.call(JR.call(l_aStreetAddress, :jm_getName, []), :jm_compareTo, [ShippingAddressData.jstatic_TAX()]) == 0) do
                    JR.call(l_stringBuffer, :jm_append, ["Not a valid tax location<br/>"])
                end
                jloop_n77881.(jloop_n77881, JR.int32(l_index + 1))
              end
            end
            jloop_n77881.(jloop_n77881, 0))
            throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEWERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Failed to create validateInfo", this, "validationInfo()", JR.lget(f, :e)])
            end
            throw({:jreturn, "Error Creating ValidationInfo"})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_toValidationInfoDoc(this) do
    _ = this
    nil
  end


  def jm_toValidationInfoNode(this, p_document) do
    _ = this
    nil
  end


  def jm_getTransformInfoInterface(this) do
    _ = this
    JR.scall(ShippingAddressView, :jm_getTransformInfoInterface, [this])
  end
end


