# Generated Code Do Not Modify
# package org.allbinary.business.advertisement

defmodule GameAdStateFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [GameAdStateFactoryInterface]
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getInstanceForApp), do: SoftwareInformation
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(GameAdStateFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :gameAdStateArray, nil)
    JR.put(this, :gameAdState, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :gameAdStateArray, JR.afrom([GameAdState.jnew(AppNameLicensingAdConfiguration.jnew())]))
        JR.rput(this, :gameAdState, JR.aget(JR.get(this, :gameAdStateArray), 0))
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GameAdStateFactory.jstatic_instance()
  end


  def jm_getCurrentInstance(this) do
    _ = this
    JR.get(this, :gameAdState)
  end


  def jm_getInstanceForApp(this, p_softwareInformation) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :gameAdState, JR.aget(JR.get(this, :gameAdStateArray), 0))
        throw({:jreturn, JR.aget(JR.get(this, :gameAdStateArray), 0)})
    end)
  end


  def jm_isEnabled(this) do
    _ = this
    false
  end
end


