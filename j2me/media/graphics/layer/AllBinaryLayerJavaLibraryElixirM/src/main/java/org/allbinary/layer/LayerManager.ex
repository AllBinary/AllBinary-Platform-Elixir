# Generated Code Do Not Modify
# package org.allbinary.layer

defmodule LayerManager do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_contains), do: AllBinaryLayer
  def jparam_type(:jm_update), do: AllBinaryLayer
  def jparam_type(:jm_insert), do: AllBinaryLayer
  def jparam_type(:jm_append), do: AllBinaryLayer
  def jparam_type(:jm_remove), do: AllBinaryLayer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :systemWrapper, nil)
    JR.put(this, :tsUtil, nil)
    JR.put(this, :layerManagerLogging, nil)
    JR.put(this, :list, nil)
    JR.put(this, :anyType, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :systemWrapper, ABSystemWrapper.jm_getInstance())
        JR.rput(this, :tsUtil, TsUtil.jm_getInstance())
        
        JR.rput(this, :list, BasicArrayListD.jnew())
        JR.rput(this, :anyType, SynchObject.jnew())
    nil
  end


  def jnew(p_layerManagerLogging) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_layerManagerLogging)
    this
  end

  def jinit(this, p_layerManagerLogging) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        JR.rput(this, :layerManagerLogging, p_layerManagerLogging)
    end)
  end


  def jm_contains(this, p_layerInterface) do
    _ = this
    JR.call(JR.get(this, :list), :jm_contains, [p_layerInterface])
  end


  def jm_update(this, p_layerInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_had = JR.call(JR.get(this, :list), :jm_remove, [p_layerInterface])
        if l_had do
            JR.lset(f, :nextLayerInterface, nil)
            l_size = JR.call(JR.get(this, :list), :jm_size, [])
            (jloop_n71640 = fn jloop_n71640, l_index ->
              if (l_index < l_size) do
                JR.lset(f, :nextLayerInterface, JR.call(JR.get(this, :list), :jm_get, [l_index]))
                if (JR.call(p_layerInterface, :jm_getZP, []) > JR.call(JR.lget(f, :nextLayerInterface), :jm_getZP, [])) do
                    JR.call(JR.get(this, :list), :jm_addAt, [l_index, p_layerInterface])
                    throw({:jreturn, nil})
                end
                jloop_n71640.(jloop_n71640, JR.int32(l_index + 1))
              end
            end
            jloop_n71640.(jloop_n71640, 0))
            JR.call(JR.get(this, :list), :jm_add, [p_layerInterface])
        end
    end)
  end


  def jm_insert(this, p_layerInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :nextLayerInterface, nil)
        l_size = JR.call(JR.get(this, :list), :jm_size, [])
        (jloop_n72042 = fn jloop_n72042, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :nextLayerInterface, JR.call(JR.get(this, :list), :jm_get, [l_index]))
            if (JR.call(p_layerInterface, :jm_getZP, []) > JR.call(JR.lget(f, :nextLayerInterface), :jm_getZP, [])) do
                JR.call(this, :jm_appendAt, [p_layerInterface, l_index])
                throw({:jreturn, nil})
            end
            jloop_n72042.(jloop_n72042, JR.int32(l_index + 1))
          end
        end
        jloop_n72042.(jloop_n72042, 0))
        JR.call(this, :jm_append, [p_layerInterface])
    end)
  end


  def jm_append(this, p_layerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :layerManagerLogging), :jm_append, [p_layerInterface])
        JR.call(JR.get(this, :list), :jm_add, [p_layerInterface])
    end)
  end


  def jm_appendAt(this, p_layerInterface, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :layerManagerLogging), :jm_appendAt, [p_layerInterface, p_index])
        JR.call(JR.get(this, :list), :jm_addAt, [p_index, p_layerInterface])
    end)
  end


  def jm_remove(this, p_layerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :anyType), fn ->
            JR.call(JR.get(this, :layerManagerLogging), :jm_remove, [p_layerInterface])
            l_result = JR.call(JR.get(this, :list), :jm_remove, [p_layerInterface])
            JR.call(JR.get(this, :layerManagerLogging), :jm_removeResult, [this, p_layerInterface, l_result])
        end)
    end)
  end


  def jm_getLayerAt(this, p_index) when is_integer(p_index) do
    _ = this
    JR.aget(JR.get(JR.get(this, :list), :objectArray), p_index)
  end


  def jm_getSize(this) do
    _ = this
    JR.call(JR.get(this, :list), :jm_size, [])
  end


  def jm_cleanup(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :anyType), fn ->
            JR.call(JR.get(this, :list), :jm_clear, [])
            JR.call(JR.get(this, :layerManagerLogging), :jm_clear, [])
            JR.call(JR.get(this, :tsUtil), :jm_gc, [])
            JR.call(JR.get(this, :tsUtil), :jm_gc, [])
        end)
    end)
  end


  def jm_paint(this, p_g, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.synchronized(JR.get(this, :anyType), fn ->
            JR.lset(f, :comp, nil)
            JR.lset(f, :index, JR.call(JR.get(this, :list), :jm_size, []))
            JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
                JR.lset(f, :comp, JR.aget(JR.get(JR.get(this, :list), :objectArray), JR.lget(f, :index)))
                if ((JR.lget(f, :comp) != nil) && JR.call(JR.lget(f, :comp), :jm_isVisible, [])) do
                    JR.call(JR.lget(f, :comp), :jm_paint, [p_g])
                end
            end)
        end)
    end)
  end
end


