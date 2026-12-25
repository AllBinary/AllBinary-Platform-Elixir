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
# package views.admin.inventory

defmodule DeleteFileValidationView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: InventoryItemView
  def jinterfaces(), do: [ValidationComponentInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toValidationInfoNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :id, nil)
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
        InventoryItemView.jinit(this, p_transformInfoInterface, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        DeleteFileValidationView.jinitfields(this)
        JR.call(this, :jm_getFormData, [])
    end)
  end


  def jm_getFormData(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.call(RequestParams.jnew(JR.get(this, :request)), :jm_toHashMap, [])
        if (l_hashMap == nil) do
            throw({:jexception, JR.exception("Exception", "No Request Params Found")})
        end
        JR.rput(this, :id, JR.call(l_hashMap, :jm_get, [JR.get(JR.get(this, :basicItemData), :ID)]))
    end)
  end


  def jm_isValid(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if ((JR.get(this, :id) == nil) || !JR.call(StringValidationUtil.jm_getInstance(), :jm_isNumber, [JR.get(this, :id)])) do
                throw({:jreturn, false})
            end
            JR.rput(this, :itemInterface, JR.call(JR.call(InventoryEntityFactory.jm_getInstance(), :jm_getInventoryEntityInstance, []), :jm_getItem, [JR.get(this, :id)]))
            if (JR.get(this, :itemInterface) == nil) do
                throw({:jreturn, false})
            end
            throw({:jreturn, true})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jreturn, false})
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


  def jm_validationInfo(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_stringBuffer = StringMaker.jnew()
            if ((JR.get(this, :id) == nil) || !JR.call(StringValidationUtil.jm_getInstance(), :jm_isNumber, [JR.get(this, :id)])) do
                JR.call(l_stringBuffer, :jm_append, ["Id is not valid.<br />"])
            end
            if (JR.call(JR.call(InventoryEntityFactory.jm_getInstance(), :jm_getInventoryEntityInstance, []), :jm_getItem, [JR.get(this, :id)]) == nil) do
                JR.call(l_stringBuffer, :jm_append, ["Item does not exist.<br />"])
            end
            throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jreturn, "Unkown Validation Error.<br />"})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getTransformInfoInterface(this) do
    _ = this
    JR.scall(InventoryItemView, :jm_getTransformInfoInterface, [this])
  end
end


