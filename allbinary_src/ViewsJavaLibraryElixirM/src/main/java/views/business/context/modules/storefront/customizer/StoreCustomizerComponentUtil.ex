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
# package views.business.context.modules.storefront.customizer

defmodule StoreCustomizerComponentUtil do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(StoreCustomizerComponentUtil.jnew()) end)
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
    StoreCustomizerComponentUtil.jstatic_instance()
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
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_generate(this, p_abeClientInformation, p_transformInfoInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Generating Modified Views For: " <> JR.str(JR.call(p_transformInfoInterface, :jm_getName, [])), this, "generateModifiedViews()"])
        end
        l_customizerUtil = CustomizerUtil.jm_getInstance()
        l_allCustomizedViews = JR.call(l_customizerUtil, :jm_getTransformInfoObjectConfigGroupComponentNodes, [p_transformInfoInterface])
        l_size = JR.call(l_allCustomizedViews, :jm_size, [])
        (jloop_n70734 = fn jloop_n70734, l_index ->
          if (l_index < l_size) do
            l_nextTransformInfoInterface = JR.call(l_allCustomizedViews, :jm_get, [l_index])
            l_allViewsToBeModified = JR.call(l_customizerUtil, :jm_getTransformInfoObjectConfigComponentNodesToCustomize, [p_transformInfoInterface, l_nextTransformInfoInterface])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["View or component that was modified by a Customizer: " <> JR.str(JR.call(l_nextTransformInfoInterface, :jm_getName, [])), this, "generateModifiedViews()"])
            end
            __MODULE__.jm_generate(this, p_abeClientInformation, p_transformInfoInterface, l_allViewsToBeModified)
            jloop_n70734.(jloop_n70734, JR.int32(l_index + 1))
          end
        end
        jloop_n70734.(jloop_n70734, 0))
        throw({:jreturn, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)})
    end)
  end


  def jm_generate(this, p_abeClientInformation, p_transformInfoInterface, p_allViewsToBeModifiedVector) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_customizerUtil = CustomizerUtil.jm_getInstance()
        l_size = JR.call(p_allViewsToBeModifiedVector, :jm_size, [])
        (jloop_n71311 = fn jloop_n71311, l_index ->
          if (l_index < l_size) do
            l_nextTransformInfoInterface = JR.call(p_allViewsToBeModifiedVector, :jm_get, [l_index])
            l_specifiedTransformInfoInterface = JR.call(l_customizerUtil, :jm_getTransformInfoInterfaceToCustomize, [p_transformInfoInterface, l_nextTransformInfoInterface])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Retrieved: " <> JR.str(JR.call(l_specifiedTransformInfoInterface, :jm_getName, [])), this, "generateModifiedViews()"])
            end
            JR.call(TransformGeneratorUtil.jm_getInstance(), :jm_generate, [p_abeClientInformation, l_nextTransformInfoInterface, l_specifiedTransformInfoInterface])
            jloop_n71311.(jloop_n71311, JR.int32(l_index + 1))
          end
        end
        jloop_n71311.(jloop_n71311, 0))
    end)
  end
end


