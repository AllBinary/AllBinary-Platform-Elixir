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
# package workflows.template.data

defmodule BasicWorkFlow do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [WorkFlowInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :abeClientInformation, nil)
    JR.put(this, :validationDomNodeInterface, nil)
    JR.put(this, :propertiesHashMap, nil)
    JR.put(this, :pageContext, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :abeClientInformation, ServiceClientInformationInterfaceFactory.jm_getInstance())
        
        
        
    nil
  end


  def jnew(p_propertiesHashMap, p_pageContext) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_propertiesHashMap, p_pageContext)
    this
  end

  def jinit(this, p_propertiesHashMap, p_pageContext) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :WORKFLOW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Properties: " <> JR.str(JR.call(p_propertiesHashMap, :jm_toString, [])), this, "BasicWorkFlow()"])
        end
        JR.rput(this, :propertiesHashMap, p_propertiesHashMap)
        JR.rput(this, :pageContext, p_pageContext)
        JR.rput(this, :validationDomNodeInterface, JR.call(TransformFactory.jm_getInstance(), :jm_getInstance, [JR.get(this, :abeClientInformation), p_propertiesHashMap, p_pageContext]))
    end)
  end


  def jm_getName(this) do
    _ = this
    JR.call(JR.call(this, :jm_getPropertiesHashMap, []), :jm_get, [JR.get(WorkFlowData.jm_getInstance(), :NAME)])
  end


  def jm_getPropertiesHashMap(this) do
    _ = this
    JR.get(this, :propertiesHashMap)
  end


  def jm_getPageContext(this) do
    _ = this
    JR.get(this, :pageContext)
  end


  def jm_process(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :WORKFLOW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
        end
        if JR.call(JR.call(JR.get(this, :validationDomNodeInterface), :jm_isValid, []), :jm_booleanValue, []) do
            JR.call(JR.call(JR.get(this, :pageContext), :jm_getOut, []), :jm_print, [JR.call(JR.get(this, :validationDomNodeInterface), :jm_view, [])])
            throw({:jreturn, JR.box_integer(TagSupport.jstatic_EVAL_BODY_INCLUDE(), 32)})
        else
            JR.call(JR.call(JR.get(this, :pageContext), :jm_getOut, []), :jm_print, [JR.call(JR.get(this, :validationDomNodeInterface), :jm_validationInfo, [])])
            throw({:jreturn, JR.box_integer(TagSupport.jstatic_SKIP_BODY(), 32)})
        end
    end)
  end
end


