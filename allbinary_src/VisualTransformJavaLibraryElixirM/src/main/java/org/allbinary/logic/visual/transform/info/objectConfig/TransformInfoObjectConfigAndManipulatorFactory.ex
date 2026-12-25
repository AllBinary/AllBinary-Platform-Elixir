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
# package org.allbinary.logic.visual.transform.info.objectConfig

defmodule TransformInfoObjectConfigAndManipulatorFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: TransformInfoObjectConfigAndManipulatorFactoryBase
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(TransformInfoObjectConfigAndManipulatorFactory.jnew()) end)
    end)
    nil
  end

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


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    TransformInfoObjectConfigAndManipulatorFactory.jstatic_instance()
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
      TransformInfoObjectConfigAndManipulatorFactoryBase.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_getInstance(this, p_abeClientInformation, p_transformInfoInterface, p_objectConfigFileAbPath) do
    cond do
      JR.instance_of(p_objectConfigFileAbPath, AbPath) -> jm_getInstance__LAbeClientInformationInterface_2LTransformInfoInterface_2LAbPath_2(this, p_abeClientInformation, p_transformInfoInterface, p_objectConfigFileAbPath)
      true -> jm_getInstance__LAbeClientInformationInterface_2LTransformInfoInterface_2LDocument_2(this, p_abeClientInformation, p_transformInfoInterface, p_objectConfigFileAbPath)
    end
  end

  # Java overload getInstance(AbeClientInformationInterface abeClientInformation, TransformInfoInterface transformInfoInterface, Document document) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_getInstance__LAbeClientInformationInterface_2LTransformInfoInterface_2LAbPath_2(this, p_abeClientInformation, p_transformInfoInterface, p_objectConfigFileAbPath) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_data = JR.call(CryptFileReader.jnew(JR.get(TransformInfoObjectConfigData.jm_getInstance(), :UNCRYPTED_EXTENSION), JR.get(TransformInfoObjectConfigData.jm_getInstance(), :ENCRYPTED_EXTENSION)), :jm_get, [p_objectConfigFileAbPath])
            throw({:jreturn, JR.call(this, :jm_getInstance, [p_abeClientInformation, p_transformInfoInterface, DomDocumentHelper.jm_create(l_data)])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEWERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Could Not Load Object Config", TransformInfoObjectConfigAndManipulatorFactory.jm_getInstance(), JR.get(JR.get(this, :commonStrings), :GET_INSTANCE), JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_getInstance__LAbeClientInformationInterface_2LTransformInfoInterface_2LDocument_2(this, p_abeClientInformation, p_transformInfoInterface, p_document) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_stringValidationUtil = StringValidationUtil.jm_getInstance()
            if ((p_transformInfoInterface != nil) && !JR.call(l_stringValidationUtil, :jm_isEmpty, [JR.call(p_transformInfoInterface, :jm_getStoreName, [])])) do
                throw({:jreturn, GenericStoreTransformInfoObjectConfig.jnew(p_abeClientInformation, p_transformInfoInterface, p_document)})
            else
                throw({:jreturn, TransformInfoObjectConfig.jnew(p_transformInfoInterface, p_document)})
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.lset(f, :error, "Failed To Get Instance: ")
            if (p_transformInfoInterface != nil) do
                JR.lset(f, :error, JR.str(JR.lget(f, :error)) <> JR.str(JR.call(p_transformInfoInterface, :jm_getName, [])))
            end
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERFACTORYERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), TransformInfoObjectConfigAndManipulatorFactory.jm_getInstance(), "getInstance(document)", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getInstance(this, p_abeClientInformation, p_transformInfoInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_stringValidationUtil = StringValidationUtil.jm_getInstance()
            if ((p_transformInfoInterface != nil) && !JR.call(l_stringValidationUtil, :jm_isEmpty, [JR.call(p_transformInfoInterface, :jm_getStoreName, [])])) do
                throw({:jreturn, GenericStoreTransformInfoObjectConfig.jnew(p_abeClientInformation, p_transformInfoInterface)})
            else
                throw({:jreturn, TransformInfoObjectConfig.jnew(p_transformInfoInterface)})
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.lset(f, :error, "Failed To Get Instance: ")
            if (p_transformInfoInterface != nil) do
                JR.lset(f, :error, JR.str(JR.lget(f, :error)) <> JR.str(JR.call(p_transformInfoInterface, :jm_getName, [])))
            end
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERFACTORYERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), TransformInfoObjectConfigAndManipulatorFactory.jm_getInstance(), JR.get(JR.get(this, :commonStrings), :GET_INSTANCE), JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

end


