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
# package tags.generic.address.shipping

defmodule ShippingAddressTag do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: StoreValidationTransformTag
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :value, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      StoreValidationTransformTag.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_doStartTag(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if (JR.call(this, :jm_getCommand, []) != nil) do
                if (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [GLOBALS2.jstatic_VIEW()]) == 0) do
                    JR.call(this, :jm_setName, ["Basic Shipping Address View"])
                    JR.call(this, :jm_setObjectFile, ["views.generic.address.shipping.ViewShippingAddressesView"])
                else
                    if (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [GLOBALS2.jstatic_EDIT()]) == 0) do
                    JR.call(this, :jm_setName, ["Basic Shipping Address View"])
                    JR.call(this, :jm_setObjectFile, ["views.generic.address.shipping.EditShippingAddressesView"])
                else
                    if (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [GLOBALS2.jstatic_NEW()]) == 0) do
                    JR.call(this, :jm_setName, ["Basic Shipping Address View"])
                    JR.call(this, :jm_setObjectFile, ["views.generic.address.shipping.NewShippingAddressesView"])
                else
                    if (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [JR.get(JR.get(this, :commonStrings), :INSERT)]) == 0) do
                    JR.call(this, :jm_setName, ["Basic Shipping Address View"])
                    JR.call(this, :jm_setObjectFile, ["views.generic.address.shipping.AddShippingAddressesView"])
                else
                    if (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [JR.get(JR.get(this, :commonStrings), :DELETE)]) == 0) do
                    JR.call(this, :jm_setName, ["Basic Shipping Address View"])
                    JR.call(this, :jm_setObjectFile, ["views.generic.address.shipping.DeleteShippingAddressesView"])
                else
                    if (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [ShippingAddressData.jstatic_SELECT()]) == 0) do
                    JR.call(this, :jm_setName, ["Basic Shipping Address View"])
                    JR.call(this, :jm_setObjectFile, ["views.generic.address.shipping.SelectShippingAddressesView"])
                else
                    if (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [ShippingAddressData.jstatic_SETTOBILLINGADDRESS()]) == 0) do
                    JR.call(this, :jm_setName, ["Basic Shipping Address View"])
                    JR.call(this, :jm_setObjectFile, ["views.generic.address.shipping.SetShippingAddressesView"])
                else
                    throw({:jexception, JR.exception("Exception", "No Such View Command: " <> JR.str(JR.call(this, :jm_getCommand, [])))})
                end
                end
                end
                end
                end
                end
                end
                throw({:jreturn, JR.scall(StoreValidationTransformTag, :jm_doStartTag, [this])})
            end
            throw({:jexception, JR.exception("Exception", "Command Null")})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "LicensingException", LicensingException) ->
                        JR.lset(f, :e, jexception)
            AbResponseHandler.jm_sendJspTagLicensingRedirect(JR.get(this, :pageContext), JR.lget(f, :e))
            throw({:jreturn, StoreValidationTransformTag.jstatic_SKIP_BODY()})
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            AbResponseHandler.jm_sendJspTagRedirect(JR.get(this, :pageContext), JR.lget(f, :e))
            throw({:jreturn, StoreValidationTransformTag.jstatic_SKIP_BODY()})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


