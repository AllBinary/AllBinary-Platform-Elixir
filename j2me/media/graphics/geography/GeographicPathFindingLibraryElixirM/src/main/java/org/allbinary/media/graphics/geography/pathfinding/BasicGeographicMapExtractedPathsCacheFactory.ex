# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding

defmodule BasicGeographicMapExtractedPathsCacheFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BaseBasicArrayListCache
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_release), do: BasicArrayList
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(BasicGeographicMapExtractedPathsCacheFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :maxConcurrentPaths, 0)
    JR.put(this, :maxPaths, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    BasicGeographicMapExtractedPathsCacheFactory.jstatic_instance()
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
      BaseBasicArrayListCache.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_init(this, p_maxConcurrentPaths, p_maxPaths) when is_integer(p_maxConcurrentPaths) and is_integer(p_maxPaths) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_maxConcurrentPaths != JR.get(this, :maxConcurrentPaths)) do
            (jloop_n66683 = fn jloop_n66683, l_index ->
              if (l_index >= JR.get(this, :maxConcurrentPaths)) do
                JR.call(JR.get(this, :list), :jm_add, [BasicArrayListS.jnew(p_maxPaths)])
                jloop_n66683.(jloop_n66683, JR.int32(l_index - 1))
              end
            end
            jloop_n66683.(jloop_n66683, p_maxConcurrentPaths))
            JR.put(this, :maxConcurrentPaths, p_maxConcurrentPaths)
        end
        JR.put(this, :maxPaths, p_maxPaths)
    end)
  end

  def jm_init(this, a1, a2), do: JR.scall(BaseBasicArrayListCache, :jm_init, [this, a1, a2])


  def jm_getPaths(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(JR.get(this, :list), :jm_size, []) > 0) do
            throw({:jreturn, JR.call(JR.get(this, :list), :jm_removeAt, [0])})
        else
            throw({:jreturn, BasicArrayListS.jnew(JR.get(this, :maxPaths))})
        end
    end)
  end


  def jm_release(this, p_list) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n67078 = fn jloop_n67078, l_index ->
          if (l_index >= 0) do
            JR.call(BasicGeographicMapExtractedPathCacheFactory.jm_getInstance(), :jm_release, [JR.call(p_list, :jm_get, [l_index])])
            jloop_n67078.(jloop_n67078, JR.int32(l_index - 1))
          end
        end
        jloop_n67078.(jloop_n67078, JR.int32(JR.call(p_list, :jm_size, []) - 1)))
        JR.call(p_list, :jm_clear, [])
        JR.call(JR.get(this, :list), :jm_add, [p_list])
    end)
  end
end


