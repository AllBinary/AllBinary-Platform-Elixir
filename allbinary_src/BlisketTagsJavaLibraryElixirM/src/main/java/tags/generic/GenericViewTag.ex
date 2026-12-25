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
# package tags.generic

defmodule GenericViewTag do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: TransformTag
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setOutput), do: String
  def jparam_type(:jm_setFile), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :output, nil)
    JR.put(this, :file, nil)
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
      TransformTag.jinit(this)
      jinitfields(this)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAG)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        end
    end)
  end


  def jm_setOutput(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :output, p_value)
        JR.call(JR.call(this, :jm_getPropertiesHashMap, []), :jm_put, [JR.get(InputOutputTypeData.jm_getInstance(), :NAME), JR.get(this, :output)])
    end)
  end

  def jm_setOutput(this, a1), do: JR.scall(TransformTag, :jm_setOutput, [this, a1])


  def jm_setFile(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :file, p_value)
        JR.call(JR.call(this, :jm_getPropertiesHashMap, []), :jm_put, [JR.get(InputOutputTypeData.jm_getInstance(), :FILE), JR.get(this, :file)])
    end)
  end

  def jm_setFile(this, a1), do: JR.scall(TransformTag, :jm_setFile, [this, a1])
end


