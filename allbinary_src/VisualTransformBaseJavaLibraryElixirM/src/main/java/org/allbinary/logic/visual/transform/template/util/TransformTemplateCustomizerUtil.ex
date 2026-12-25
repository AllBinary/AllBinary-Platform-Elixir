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
# package org.allbinary.logic.visual.transform.template.util

defmodule TransformTemplateCustomizerUtil do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(TransformTemplateCustomizerUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :CUSTOMIZER_NAME, nil)
    JR.put(this, :BODY_VIEWNAMEKEY, nil)
    JR.put(this, :TITLE_VIEWNAMEKEY, nil)
    JR.put(this, :GLOBALS_NEW, nil)
    JR.put(this, :GLOBALS_INSERT, nil)
    JR.put(this, :GLOBALS_DELETE, nil)
    JR.put(this, :GLOBALS_EDIT, nil)
    JR.put(this, :GLOBALS_UPDATE, nil)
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
    TransformTemplateCustomizerUtil.jstatic_instance()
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
        l_commonStrings = CommonStrings.jm_getInstance()
        l_SPACE = JR.get(CommonSeps.jm_getInstance(), :SPACE)
        JR.rput(this, :CUSTOMIZER_NAME, JR.str(l_SPACE) <> JR.str(CustomizerTransformInfoData.jstatic_NAME()))
        JR.rput(this, :BODY_VIEWNAMEKEY, JR.str(l_SPACE) <> JR.str(JR.get(BodyData.jm_getInstance(), :VIEWNAMEKEY)))
        JR.rput(this, :TITLE_VIEWNAMEKEY, JR.str(l_SPACE) <> JR.str(JR.get(TitleData.jm_getInstance(), :VIEWNAMEKEY)))
        JR.rput(this, :GLOBALS_NEW, JR.str(GLOBALS2.jstatic_NEW()) <> JR.str(l_SPACE))
        JR.rput(this, :GLOBALS_INSERT, JR.str(JR.get(l_commonStrings, :INSERT)) <> JR.str(l_SPACE))
        JR.rput(this, :GLOBALS_DELETE, JR.str(JR.get(l_commonStrings, :DELETE)) <> JR.str(l_SPACE))
        JR.rput(this, :GLOBALS_EDIT, JR.str(GLOBALS2.jstatic_EDIT()) <> JR.str(l_SPACE))
        JR.rput(this, :GLOBALS_UPDATE, JR.str(JR.get(l_commonStrings, :UPDATE)) <> JR.str(l_SPACE))
    end)
  end


  def jm_getPageNameHack(this, p_viewName, p_storeName) when (is_binary(p_viewName) or is_nil(p_viewName)) and (is_binary(p_storeName) or is_nil(p_storeName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_SPACE = JR.get(CommonSeps.jm_getInstance(), :SPACE)
        l_ONE_EMPTY_STRING_ARRAY = JR.get(StringUtil.jm_getInstance(), :ONE_EMPTY_STRING_ARRAY)
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_hashMap, :jm_put, [JR.afrom([JR.str(p_viewName) <> JR.str(l_SPACE)]), l_ONE_EMPTY_STRING_ARRAY])
        JR.call(l_hashMap, :jm_put, [JR.afrom([JR.str(p_storeName) <> JR.str(l_SPACE)]), l_ONE_EMPTY_STRING_ARRAY])
        JR.call(l_hashMap, :jm_put, [JR.afrom([JR.get(this, :CUSTOMIZER_NAME)]), l_ONE_EMPTY_STRING_ARRAY])
        JR.call(l_hashMap, :jm_put, [JR.afrom([JR.get(this, :BODY_VIEWNAMEKEY)]), l_ONE_EMPTY_STRING_ARRAY])
        JR.call(l_hashMap, :jm_put, [JR.afrom([JR.get(this, :TITLE_VIEWNAMEKEY)]), l_ONE_EMPTY_STRING_ARRAY])
        JR.call(l_hashMap, :jm_put, [JR.afrom([JR.get(this, :GLOBALS_NEW)]), l_ONE_EMPTY_STRING_ARRAY])
        JR.call(l_hashMap, :jm_put, [JR.afrom([JR.get(this, :GLOBALS_INSERT)]), l_ONE_EMPTY_STRING_ARRAY])
        JR.call(l_hashMap, :jm_put, [JR.afrom([JR.get(this, :GLOBALS_DELETE)]), l_ONE_EMPTY_STRING_ARRAY])
        JR.call(l_hashMap, :jm_put, [JR.afrom([JR.get(this, :GLOBALS_EDIT)]), l_ONE_EMPTY_STRING_ARRAY])
        JR.call(l_hashMap, :jm_put, [JR.afrom([JR.get(this, :GLOBALS_UPDATE)]), l_ONE_EMPTY_STRING_ARRAY])
        l_replace = nil
        l_rootViewName = JR.call(l_replace, :jm_all, [p_viewName])
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["RootViewName for ObjectConfig: " <> JR.str(l_rootViewName), this, "getPageNameHack"])
        end
        throw({:jreturn, l_rootViewName})
    end)
  end
end


