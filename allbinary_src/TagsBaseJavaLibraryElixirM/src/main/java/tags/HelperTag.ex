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
# package tags

defmodule HelperTag do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: PropertiesTag
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :tagHelperFactoryInterface, nil)
    JR.put(this, :anyType, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
    nil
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
      PropertiesTag.jinit(this)
      jinitfields(this)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAG)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        end
        JR.rput(this, :tagHelperFactoryInterface, p_tagHelperFactoryInterface)
    end)
  end


  def jm_setHelper(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :anyType) == nil) do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAG)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Creating TagHelper with: \n" <> JR.str(JR.call(JR.call(this, :jm_getPropertiesHashMap, []), :jm_toString, [])), this, "doStartTag"])
            end
            JR.rput(this, :anyType, JR.call(JR.get(this, :tagHelperFactoryInterface), :jm_getInstance, [JR.call(this, :jm_getPropertiesHashMap, []), JR.get(this, :pageContext)]))
        end
    end)
  end


  def jm_getHelper(this) do
    _ = this
    JR.get(this, :anyType)
  end


  def jm_doEndTag(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAG)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Tag Ended", this, "doEndTag"])
        end
        JR.rput(this, :anyType, nil)
        throw({:jreturn, JR.scall(PropertiesTag, :jm_doEndTag, [this])})
    end)
  end
end


