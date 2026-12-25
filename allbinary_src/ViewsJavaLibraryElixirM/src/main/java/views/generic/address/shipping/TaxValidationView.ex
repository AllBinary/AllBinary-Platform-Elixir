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

defmodule TaxValidationView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ShippingAddressView
  def jinterfaces(), do: [ValidationComponentInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toValidationInfoNode), do: Document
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
        TaxValidationView.jinitfields(this)
    end)
  end


  def jm_isValid(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_billingAddressesEntity = ShippingAddressesEntity.jnew(JR.call(JR.call(this, :jm_getWeblisketSession, []), :jm_getUserName, []))
        l_streetAddressList = JR.call(l_billingAddressesEntity, :jm_get, [])
        if (l_streetAddressList == nil) do
            throw({:jreturn, false})
        end
        l_size = JR.call(l_streetAddressList, :jm_size, [])
        (jloop_n73808 = fn jloop_n73808, l_index ->
          if (l_index < l_size) do
            l_aStreetAddress = JR.call(l_streetAddressList, :jm_get, [l_index])
            if (JR.call(JR.call(l_aStreetAddress, :jm_getName, []), :jm_compareTo, [ShippingAddressData.jstatic_TAX()]) == 0) do
                JR.rput(this, :streetAddress, l_aStreetAddress)
                throw({:jreturn, true})
            end
            jloop_n73808.(jloop_n73808, JR.int32(l_index + 1))
          end
        end
        jloop_n73808.(jloop_n73808, 0))
        throw({:jreturn, false})
    end)
  end


  def jm_validationInfo(this) do
    _ = this
    JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)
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


