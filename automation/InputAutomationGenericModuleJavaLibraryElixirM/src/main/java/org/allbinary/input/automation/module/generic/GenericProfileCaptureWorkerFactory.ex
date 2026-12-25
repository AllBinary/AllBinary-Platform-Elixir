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
# package org.allbinary.input.automation.module.generic

defmodule GenericProfileCaptureWorkerFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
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
        nil
    end)
  end


  def jm_getInstance(p_genericProfile) do
    JR.method(fn ->
      _ = nil
        l_vector = JR.call(p_genericProfile, :jm_getGenericProfileDataWorkerTypeVector, [])
        l_size = JR.call(l_vector, :jm_size, [])
        (jloop_n68214 = fn jloop_n68214, l_index ->
          if (l_index < l_size) do
            l_genericProfileDataWorkerType = JR.call(l_vector, :jm_get, [l_index])
            if (l_genericProfileDataWorkerType == GenericProfileDataWorkerType.jstatic_SCREEN_CAPTURE()) do
                throw({:jreturn, ScreenCaptureImagesWorker.jnew()})
            else
                if (l_genericProfileDataWorkerType == GenericProfileDataWorkerType.jstatic_SAVED_CAPTURE()) do
                throw({:jreturn, SavedCaptureImagesWorker.jnew(l_genericProfileDataWorkerType)})
            end
            end
            jloop_n68214.(jloop_n68214, JR.int32(l_index + 1))
          end
        end
        jloop_n68214.(jloop_n68214, 0))
        throw({:jexception, JR.exception("Exception", "No CaptureWorkerInterface specified in GenericProfile")})
    end)
  end
end


