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
# package org.allbinary.osgi.service

defmodule OSGIServiceUtil do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(OSGIServiceUtil.jnew()) end)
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
    OSGIServiceUtil.jstatic_instance()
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


  def jm_getServicesObjectVector(this, p_bundleContext, p_serviceReferences) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_vector = BasicArrayListD.jnew()
        if (p_serviceReferences != nil) do
            l_size = JR.alength(p_serviceReferences)
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Service References: " <> JR.str(l_size), this, "getServicesObjectVector"])
            (jloop_n68869 = fn jloop_n68869, l_index ->
              if (l_index < l_size) do
                l_serviceReference = JR.aget(p_serviceReferences, l_index)
                if (l_serviceReference != nil) do
                    l_osgiServiceInterface = JR.call(p_bundleContext, :jm_getService, [l_serviceReference])
                    if (l_osgiServiceInterface == nil) do
                        throw({:jexception, JR.exception("Exception", "No Service For Reference")})
                    end
                    JR.call(l_vector, :jm_add, [l_osgiServiceInterface])
                end
                jloop_n68869.(jloop_n68869, JR.int32(l_index + 1))
              end
            end
            jloop_n68869.(jloop_n68869, 0))
        end
        throw({:jreturn, l_vector})
    end)
  end
end


