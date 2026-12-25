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
# package org.allbinary.input.automation.osgi

defmodule DesktopBundle do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_DESKTOP_SYMBOLIC_NAME(), do: "org.knopflerfish.bundle.desktop"
  def jstatic_set_DESKTOP_SYMBOLIC_NAME(value), do: JR.static_put(__MODULE__, :DESKTOP_SYMBOLIC_NAME, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :bundle, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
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
      JObject.jinit(this)
      jinitfields(this)
        l_bundleContext = InputAutomationBundleActivator.jm_getBundleContext()
        if (l_bundleContext != nil) do
            l_bundleArray = JR.call(l_bundleContext, :jm_getBundles, [])
            (jloop_n67292 = fn jloop_n67292, l_index ->
              if (l_index < JR.alength(l_bundleArray)) do
                l_bundle = JR.aget(l_bundleArray, l_index)
                l_symbolicName = JR.call(l_bundle, :jm_getSymbolicName, [])
                if (JR.call(l_symbolicName, :jm_compareTo, [DesktopBundle.jstatic_DESKTOP_SYMBOLIC_NAME()]) == 0) do
                    JR.rput(this, :bundle, l_bundle)
                end
                jloop_n67292.(jloop_n67292, JR.int32(l_index + 1))
              end
            end
            jloop_n67292.(jloop_n67292, 0))
        else
            l_textJDialog = BasicTextJDialog.jnew("BundlContext is Null")
            JR.call(l_textJDialog, :jm_setVisible, [true])
        end
    end)
  end


  def jm_start(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :bundle), :jm_start, [])
    end)
  end
end


