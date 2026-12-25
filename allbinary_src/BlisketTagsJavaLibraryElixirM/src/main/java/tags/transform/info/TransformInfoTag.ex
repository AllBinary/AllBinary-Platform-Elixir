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
# package tags.transform.info

defmodule TransformInfoTag do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ModifyTag
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setName), do: String
  def jparam_type(:jm_setStoreName), do: String
  def jparam_type(:jm_setObjectFile), do: String
  def jparam_type(:jm_setObject), do: String
  def jparam_type(:jm_setTemplateFile), do: String
  def jparam_type(:jm_setTemplate), do: String
  def jparam_type(:jm_setDataFile), do: String
  def jparam_type(:jm_setData), do: String
  def jparam_type(:jm_setObjectConfigFile), do: String
  def jparam_type(:jm_setObjectConfig), do: String
  def jparam_type(:jm_setType), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :name, nil)
    JR.put(this, :storeName, nil)
    JR.put(this, :objectFile, nil)
    JR.put(this, :anyType, nil)
    JR.put(this, :objectConfigFile, nil)
    JR.put(this, :objectConfig, nil)
    JR.put(this, :templateFile, nil)
    JR.put(this, :template, nil)
    JR.put(this, :dataFile, nil)
    JR.put(this, :data, nil)
    JR.put(this, :type, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
        
        
        
        
        
        
        
        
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
        ModifyTag.jinit(this, TransformInfoRequestHelperFactory.jnew())
        TransformInfoTag.jinitfields(this)
    end)
  end


  def jnew(p_tagHelperFactoryInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_tagHelperFactoryInterface)
    this
  end

  def jinit(this, p_tagHelperFactoryInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        ModifyTag.jinit(this, p_tagHelperFactoryInterface)
        TransformInfoTag.jinitfields(this)
    end)
  end


  def jm_setName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :name, p_value)
        JR.call(JR.call(this, :jm_getPropertiesHashMap, []), :jm_put, [JR.get(TransformInfoData.jm_getInstance(), :NAME), JR.get(this, :name)])
    end)
  end

  def jm_setName(this, a1), do: JR.scall(ModifyTag, :jm_setName, [this, a1])


  def jm_setStoreName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :storeName, p_value)
        JR.call(JR.call(this, :jm_getPropertiesHashMap, []), :jm_put, [JR.get(StoreFrontData.jm_getInstance(), :NAME), JR.get(this, :storeName)])
    end)
  end

  def jm_setStoreName(this, a1), do: JR.scall(ModifyTag, :jm_setStoreName, [this, a1])


  def jm_setObjectFile(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :objectFile, p_value)
        JR.call(JR.call(this, :jm_getPropertiesHashMap, []), :jm_put, [JR.get(TransformInfoData.jm_getInstance(), :OBJECTFILENAME), JR.get(this, :objectFile)])
    end)
  end

  def jm_setObjectFile(this, a1), do: JR.scall(ModifyTag, :jm_setObjectFile, [this, a1])


  def jm_setObject(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :anyType, p_value)
        JR.call(JR.call(this, :jm_getPropertiesHashMap, []), :jm_put, [JR.get(TransformInfoData.jm_getInstance(), :OBJECT), JR.get(this, :anyType)])
    end)
  end

  def jm_setObject(this, a1), do: JR.scall(ModifyTag, :jm_setObject, [this, a1])


  def jm_setTemplateFile(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :templateFile, p_value)
        JR.call(JR.call(this, :jm_getPropertiesHashMap, []), :jm_put, [JR.get(TransformInfoData.jm_getInstance(), :TEMPLATEFILENAME), JR.get(this, :templateFile)])
    end)
  end

  def jm_setTemplateFile(this, a1), do: JR.scall(ModifyTag, :jm_setTemplateFile, [this, a1])


  def jm_setTemplate(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :template, p_value)
        JR.call(JR.call(this, :jm_getPropertiesHashMap, []), :jm_put, [JR.get(TransformInfoData.jm_getInstance(), :TEMPLATE), JR.get(this, :template)])
    end)
  end

  def jm_setTemplate(this, a1), do: JR.scall(ModifyTag, :jm_setTemplate, [this, a1])


  def jm_setDataFile(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :dataFile, p_value)
        JR.call(JR.call(this, :jm_getPropertiesHashMap, []), :jm_put, [JR.get(TransformInfoData.jm_getInstance(), :DATAFILENAME), JR.get(this, :dataFile)])
    end)
  end

  def jm_setDataFile(this, a1), do: JR.scall(ModifyTag, :jm_setDataFile, [this, a1])


  def jm_setData(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :data, p_value)
        JR.call(JR.call(this, :jm_getPropertiesHashMap, []), :jm_put, [JR.get(TransformInfoData.jm_getInstance(), :DATA), JR.get(this, :data)])
    end)
  end

  def jm_setData(this, a1), do: JR.scall(ModifyTag, :jm_setData, [this, a1])


  def jm_setObjectConfigFile(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :objectConfigFile, p_value)
        JR.call(JR.call(this, :jm_getPropertiesHashMap, []), :jm_put, [JR.get(TransformInfoData.jm_getInstance(), :OBJECTCONFIGFILENAME), JR.get(this, :objectConfigFile)])
    end)
  end

  def jm_setObjectConfigFile(this, a1), do: JR.scall(ModifyTag, :jm_setObjectConfigFile, [this, a1])


  def jm_setObjectConfig(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :objectConfig, p_value)
        JR.call(JR.call(this, :jm_getPropertiesHashMap, []), :jm_put, [JR.get(TransformInfoData.jm_getInstance(), :OBJECTCONFIG), JR.get(this, :objectConfig)])
    end)
  end

  def jm_setObjectConfig(this, a1), do: JR.scall(ModifyTag, :jm_setObjectConfig, [this, a1])


  def jm_setType(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :type, p_value)
        JR.call(JR.call(this, :jm_getPropertiesHashMap, []), :jm_put, [JR.get(OutputTypeData.jm_getInstance(), :NAME), JR.get(this, :type)])
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAG)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["TransformInfoTag type set: " <> JR.str(JR.get(this, :type)), this, "setType"])
        end
    end)
  end

  def jm_setType(this, a1), do: JR.scall(ModifyTag, :jm_setType, [this, a1])


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end


  def jm_getObjectFile(this) do
    _ = this
    JR.get(this, :objectFile)
  end


  def jm_doStartTag(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            throw({:jreturn, JR.scall(ModifyTag, :jm_doStartTag, [this])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            AbResponseHandler.jm_sendJspTagRedirect(JR.get(this, :pageContext), JR.lget(f, :e))
            throw({:jreturn, ModifyTag.jstatic_SKIP_BODY()})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


