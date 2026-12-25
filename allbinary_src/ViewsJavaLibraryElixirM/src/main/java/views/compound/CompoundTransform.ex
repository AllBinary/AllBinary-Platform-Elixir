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
# package views.compound

defmodule CompoundTransform do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AbTransformer
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :abeClientInformation, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :abeClientInformation, ServiceClientInformationInterfaceFactory.jm_getInstance())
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
        AbTransformer.jinit(this, p_transformInfoInterface)
        CompoundTransform.jinitfields(this)
        JR.call(this, :jm_setURIResolver, [StoreUriResolver.jnew(JR.call(this, :jm_getTransformInfoInterface, []), JR.call(this, :jm_getURIResolver, []))])
        l_objectConfig = CompoundContextTransformInfoObjectConfig.jnew(JR.get(this, :abeClientInformation), JR.call(this, :jm_getTransformInfoInterface, []), JR.call(JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getObjectConfigInterface, []), :jm_toXmlDoc, []))
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["\nObjectConfig: \n" <> JR.str(JR.call(l_objectConfig, :jm_toString, [])), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        end
        l_templateInputStream = JR.call(l_objectConfig, :jm_createInputStream, [])
        JR.call(this, :jm_setInputStream, [l_templateInputStream])
    end)
  end
end


