# Generated Code Do Not Modify
# package javax.microedition.khronos.opengles

defmodule GL10 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [GL]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_glLoadMatrixf), do: FloatBuffer
  def jparam_type(:jm_glMultMatrixf), do: FloatBuffer
  def jparam_type(_), do: nil

def jstatic_GL_ADD(), do: 260
  def jstatic_set_GL_ADD(value), do: JR.static_put(__MODULE__, :GL_ADD, value)
def jstatic_GL_ALIASED_LINE_WIDTH_RANGE(), do: 33902
  def jstatic_set_GL_ALIASED_LINE_WIDTH_RANGE(value), do: JR.static_put(__MODULE__, :GL_ALIASED_LINE_WIDTH_RANGE, value)
def jstatic_GL_ALIASED_POINT_SIZE_RANGE(), do: 33901
  def jstatic_set_GL_ALIASED_POINT_SIZE_RANGE(value), do: JR.static_put(__MODULE__, :GL_ALIASED_POINT_SIZE_RANGE, value)
def jstatic_GL_ALPHA(), do: 6406
  def jstatic_set_GL_ALPHA(value), do: JR.static_put(__MODULE__, :GL_ALPHA, value)
def jstatic_GL_ALPHA_BITS(), do: 3413
  def jstatic_set_GL_ALPHA_BITS(value), do: JR.static_put(__MODULE__, :GL_ALPHA_BITS, value)
def jstatic_GL_ALPHA_TEST(), do: 3008
  def jstatic_set_GL_ALPHA_TEST(value), do: JR.static_put(__MODULE__, :GL_ALPHA_TEST, value)
def jstatic_GL_ALWAYS(), do: 519
  def jstatic_set_GL_ALWAYS(value), do: JR.static_put(__MODULE__, :GL_ALWAYS, value)
def jstatic_GL_AMBIENT(), do: 4608
  def jstatic_set_GL_AMBIENT(value), do: JR.static_put(__MODULE__, :GL_AMBIENT, value)
def jstatic_GL_AMBIENT_AND_DIFFUSE(), do: 5634
  def jstatic_set_GL_AMBIENT_AND_DIFFUSE(value), do: JR.static_put(__MODULE__, :GL_AMBIENT_AND_DIFFUSE, value)
def jstatic_GL_AND(), do: 5377
  def jstatic_set_GL_AND(value), do: JR.static_put(__MODULE__, :GL_AND, value)
def jstatic_GL_AND_INVERTED(), do: 5380
  def jstatic_set_GL_AND_INVERTED(value), do: JR.static_put(__MODULE__, :GL_AND_INVERTED, value)
def jstatic_GL_AND_REVERSE(), do: 5378
  def jstatic_set_GL_AND_REVERSE(value), do: JR.static_put(__MODULE__, :GL_AND_REVERSE, value)
def jstatic_GL_BACK(), do: 1029
  def jstatic_set_GL_BACK(value), do: JR.static_put(__MODULE__, :GL_BACK, value)
def jstatic_GL_BLEND(), do: 3042
  def jstatic_set_GL_BLEND(value), do: JR.static_put(__MODULE__, :GL_BLEND, value)
def jstatic_GL_BLUE_BITS(), do: 3412
  def jstatic_set_GL_BLUE_BITS(value), do: JR.static_put(__MODULE__, :GL_BLUE_BITS, value)
def jstatic_GL_BYTE(), do: 5120
  def jstatic_set_GL_BYTE(value), do: JR.static_put(__MODULE__, :GL_BYTE, value)
def jstatic_GL_CCW(), do: 2305
  def jstatic_set_GL_CCW(value), do: JR.static_put(__MODULE__, :GL_CCW, value)
def jstatic_GL_CLAMP_TO_EDGE(), do: 33071
  def jstatic_set_GL_CLAMP_TO_EDGE(value), do: JR.static_put(__MODULE__, :GL_CLAMP_TO_EDGE, value)
def jstatic_GL_CLEAR(), do: 5376
  def jstatic_set_GL_CLEAR(value), do: JR.static_put(__MODULE__, :GL_CLEAR, value)
def jstatic_GL_COLOR_ARRAY(), do: 32886
  def jstatic_set_GL_COLOR_ARRAY(value), do: JR.static_put(__MODULE__, :GL_COLOR_ARRAY, value)
def jstatic_GL_COLOR_BUFFER_BIT(), do: 16384
  def jstatic_set_GL_COLOR_BUFFER_BIT(value), do: JR.static_put(__MODULE__, :GL_COLOR_BUFFER_BIT, value)
def jstatic_GL_COLOR_LOGIC_OP(), do: 3058
  def jstatic_set_GL_COLOR_LOGIC_OP(value), do: JR.static_put(__MODULE__, :GL_COLOR_LOGIC_OP, value)
def jstatic_GL_COLOR_MATERIAL(), do: 2903
  def jstatic_set_GL_COLOR_MATERIAL(value), do: JR.static_put(__MODULE__, :GL_COLOR_MATERIAL, value)
def jstatic_GL_COMPRESSED_TEXTURE_FORMATS(), do: 34467
  def jstatic_set_GL_COMPRESSED_TEXTURE_FORMATS(value), do: JR.static_put(__MODULE__, :GL_COMPRESSED_TEXTURE_FORMATS, value)
def jstatic_GL_CONSTANT_ATTENUATION(), do: 4615
  def jstatic_set_GL_CONSTANT_ATTENUATION(value), do: JR.static_put(__MODULE__, :GL_CONSTANT_ATTENUATION, value)
def jstatic_GL_COPY(), do: 5379
  def jstatic_set_GL_COPY(value), do: JR.static_put(__MODULE__, :GL_COPY, value)
def jstatic_GL_COPY_INVERTED(), do: 5388
  def jstatic_set_GL_COPY_INVERTED(value), do: JR.static_put(__MODULE__, :GL_COPY_INVERTED, value)
def jstatic_GL_CULL_FACE(), do: 2884
  def jstatic_set_GL_CULL_FACE(value), do: JR.static_put(__MODULE__, :GL_CULL_FACE, value)
def jstatic_GL_CW(), do: 2304
  def jstatic_set_GL_CW(value), do: JR.static_put(__MODULE__, :GL_CW, value)
def jstatic_GL_DECAL(), do: 8449
  def jstatic_set_GL_DECAL(value), do: JR.static_put(__MODULE__, :GL_DECAL, value)
def jstatic_GL_DECR(), do: 7683
  def jstatic_set_GL_DECR(value), do: JR.static_put(__MODULE__, :GL_DECR, value)
def jstatic_GL_DEPTH_BITS(), do: 3414
  def jstatic_set_GL_DEPTH_BITS(value), do: JR.static_put(__MODULE__, :GL_DEPTH_BITS, value)
def jstatic_GL_DEPTH_BUFFER_BIT(), do: 256
  def jstatic_set_GL_DEPTH_BUFFER_BIT(value), do: JR.static_put(__MODULE__, :GL_DEPTH_BUFFER_BIT, value)
def jstatic_GL_DEPTH_TEST(), do: 2929
  def jstatic_set_GL_DEPTH_TEST(value), do: JR.static_put(__MODULE__, :GL_DEPTH_TEST, value)
def jstatic_GL_DIFFUSE(), do: 4609
  def jstatic_set_GL_DIFFUSE(value), do: JR.static_put(__MODULE__, :GL_DIFFUSE, value)
def jstatic_GL_DITHER(), do: 3024
  def jstatic_set_GL_DITHER(value), do: JR.static_put(__MODULE__, :GL_DITHER, value)
def jstatic_GL_DONT_CARE(), do: 4352
  def jstatic_set_GL_DONT_CARE(value), do: JR.static_put(__MODULE__, :GL_DONT_CARE, value)
def jstatic_GL_DST_ALPHA(), do: 772
  def jstatic_set_GL_DST_ALPHA(value), do: JR.static_put(__MODULE__, :GL_DST_ALPHA, value)
def jstatic_GL_DST_COLOR(), do: 774
  def jstatic_set_GL_DST_COLOR(value), do: JR.static_put(__MODULE__, :GL_DST_COLOR, value)
def jstatic_GL_EMISSION(), do: 5632
  def jstatic_set_GL_EMISSION(value), do: JR.static_put(__MODULE__, :GL_EMISSION, value)
def jstatic_GL_EQUAL(), do: 514
  def jstatic_set_GL_EQUAL(value), do: JR.static_put(__MODULE__, :GL_EQUAL, value)
def jstatic_GL_EQUIV(), do: 5385
  def jstatic_set_GL_EQUIV(value), do: JR.static_put(__MODULE__, :GL_EQUIV, value)
def jstatic_GL_EXP(), do: 2048
  def jstatic_set_GL_EXP(value), do: JR.static_put(__MODULE__, :GL_EXP, value)
def jstatic_GL_EXP2(), do: 2049
  def jstatic_set_GL_EXP2(value), do: JR.static_put(__MODULE__, :GL_EXP2, value)
def jstatic_GL_EXTENSIONS(), do: 7939
  def jstatic_set_GL_EXTENSIONS(value), do: JR.static_put(__MODULE__, :GL_EXTENSIONS, value)
def jstatic_GL_FALSE(), do: 0
  def jstatic_set_GL_FALSE(value), do: JR.static_put(__MODULE__, :GL_FALSE, value)
def jstatic_GL_FASTEST(), do: 4353
  def jstatic_set_GL_FASTEST(value), do: JR.static_put(__MODULE__, :GL_FASTEST, value)
def jstatic_GL_FIXED(), do: 5132
  def jstatic_set_GL_FIXED(value), do: JR.static_put(__MODULE__, :GL_FIXED, value)
def jstatic_GL_FLAT(), do: 7424
  def jstatic_set_GL_FLAT(value), do: JR.static_put(__MODULE__, :GL_FLAT, value)
def jstatic_GL_FLOAT(), do: 5126
  def jstatic_set_GL_FLOAT(value), do: JR.static_put(__MODULE__, :GL_FLOAT, value)
def jstatic_GL_FOG(), do: 2912
  def jstatic_set_GL_FOG(value), do: JR.static_put(__MODULE__, :GL_FOG, value)
def jstatic_GL_FOG_COLOR(), do: 2918
  def jstatic_set_GL_FOG_COLOR(value), do: JR.static_put(__MODULE__, :GL_FOG_COLOR, value)
def jstatic_GL_FOG_DENSITY(), do: 2914
  def jstatic_set_GL_FOG_DENSITY(value), do: JR.static_put(__MODULE__, :GL_FOG_DENSITY, value)
def jstatic_GL_FOG_END(), do: 2916
  def jstatic_set_GL_FOG_END(value), do: JR.static_put(__MODULE__, :GL_FOG_END, value)
def jstatic_GL_FOG_HINT(), do: 3156
  def jstatic_set_GL_FOG_HINT(value), do: JR.static_put(__MODULE__, :GL_FOG_HINT, value)
def jstatic_GL_FOG_MODE(), do: 2917
  def jstatic_set_GL_FOG_MODE(value), do: JR.static_put(__MODULE__, :GL_FOG_MODE, value)
def jstatic_GL_FOG_START(), do: 2915
  def jstatic_set_GL_FOG_START(value), do: JR.static_put(__MODULE__, :GL_FOG_START, value)
def jstatic_GL_FRONT(), do: 1028
  def jstatic_set_GL_FRONT(value), do: JR.static_put(__MODULE__, :GL_FRONT, value)
def jstatic_GL_FRONT_AND_BACK(), do: 1032
  def jstatic_set_GL_FRONT_AND_BACK(value), do: JR.static_put(__MODULE__, :GL_FRONT_AND_BACK, value)
def jstatic_GL_GEQUAL(), do: 518
  def jstatic_set_GL_GEQUAL(value), do: JR.static_put(__MODULE__, :GL_GEQUAL, value)
def jstatic_GL_GREATER(), do: 516
  def jstatic_set_GL_GREATER(value), do: JR.static_put(__MODULE__, :GL_GREATER, value)
def jstatic_GL_GREEN_BITS(), do: 3411
  def jstatic_set_GL_GREEN_BITS(value), do: JR.static_put(__MODULE__, :GL_GREEN_BITS, value)
def jstatic_GL_IMPLEMENTATION_COLOR_READ_FORMAT_OES(), do: 35739
  def jstatic_set_GL_IMPLEMENTATION_COLOR_READ_FORMAT_OES(value), do: JR.static_put(__MODULE__, :GL_IMPLEMENTATION_COLOR_READ_FORMAT_OES, value)
def jstatic_GL_IMPLEMENTATION_COLOR_READ_TYPE_OES(), do: 35738
  def jstatic_set_GL_IMPLEMENTATION_COLOR_READ_TYPE_OES(value), do: JR.static_put(__MODULE__, :GL_IMPLEMENTATION_COLOR_READ_TYPE_OES, value)
def jstatic_GL_INCR(), do: 7682
  def jstatic_set_GL_INCR(value), do: JR.static_put(__MODULE__, :GL_INCR, value)
def jstatic_GL_INVALID_ENUM(), do: 1280
  def jstatic_set_GL_INVALID_ENUM(value), do: JR.static_put(__MODULE__, :GL_INVALID_ENUM, value)
def jstatic_GL_INVALID_OPERATION(), do: 1282
  def jstatic_set_GL_INVALID_OPERATION(value), do: JR.static_put(__MODULE__, :GL_INVALID_OPERATION, value)
def jstatic_GL_INVALID_VALUE(), do: 1281
  def jstatic_set_GL_INVALID_VALUE(value), do: JR.static_put(__MODULE__, :GL_INVALID_VALUE, value)
def jstatic_GL_INVERT(), do: 5386
  def jstatic_set_GL_INVERT(value), do: JR.static_put(__MODULE__, :GL_INVERT, value)
def jstatic_GL_KEEP(), do: 7680
  def jstatic_set_GL_KEEP(value), do: JR.static_put(__MODULE__, :GL_KEEP, value)
def jstatic_GL_LEQUAL(), do: 515
  def jstatic_set_GL_LEQUAL(value), do: JR.static_put(__MODULE__, :GL_LEQUAL, value)
def jstatic_GL_LESS(), do: 513
  def jstatic_set_GL_LESS(value), do: JR.static_put(__MODULE__, :GL_LESS, value)
def jstatic_GL_LIGHT_MODEL_AMBIENT(), do: 2899
  def jstatic_set_GL_LIGHT_MODEL_AMBIENT(value), do: JR.static_put(__MODULE__, :GL_LIGHT_MODEL_AMBIENT, value)
def jstatic_GL_LIGHT_MODEL_TWO_SIDE(), do: 2898
  def jstatic_set_GL_LIGHT_MODEL_TWO_SIDE(value), do: JR.static_put(__MODULE__, :GL_LIGHT_MODEL_TWO_SIDE, value)
def jstatic_GL_LIGHT0(), do: 16384
  def jstatic_set_GL_LIGHT0(value), do: JR.static_put(__MODULE__, :GL_LIGHT0, value)
def jstatic_GL_LIGHT1(), do: 16385
  def jstatic_set_GL_LIGHT1(value), do: JR.static_put(__MODULE__, :GL_LIGHT1, value)
def jstatic_GL_LIGHT2(), do: 16386
  def jstatic_set_GL_LIGHT2(value), do: JR.static_put(__MODULE__, :GL_LIGHT2, value)
def jstatic_GL_LIGHT3(), do: 16387
  def jstatic_set_GL_LIGHT3(value), do: JR.static_put(__MODULE__, :GL_LIGHT3, value)
def jstatic_GL_LIGHT4(), do: 16388
  def jstatic_set_GL_LIGHT4(value), do: JR.static_put(__MODULE__, :GL_LIGHT4, value)
def jstatic_GL_LIGHT5(), do: 16389
  def jstatic_set_GL_LIGHT5(value), do: JR.static_put(__MODULE__, :GL_LIGHT5, value)
def jstatic_GL_LIGHT6(), do: 16390
  def jstatic_set_GL_LIGHT6(value), do: JR.static_put(__MODULE__, :GL_LIGHT6, value)
def jstatic_GL_LIGHT7(), do: 16391
  def jstatic_set_GL_LIGHT7(value), do: JR.static_put(__MODULE__, :GL_LIGHT7, value)
def jstatic_GL_LIGHTING(), do: 2896
  def jstatic_set_GL_LIGHTING(value), do: JR.static_put(__MODULE__, :GL_LIGHTING, value)
def jstatic_GL_LINE_LOOP(), do: 2
  def jstatic_set_GL_LINE_LOOP(value), do: JR.static_put(__MODULE__, :GL_LINE_LOOP, value)
def jstatic_GL_LINE_SMOOTH(), do: 2848
  def jstatic_set_GL_LINE_SMOOTH(value), do: JR.static_put(__MODULE__, :GL_LINE_SMOOTH, value)
def jstatic_GL_LINE_SMOOTH_HINT(), do: 3154
  def jstatic_set_GL_LINE_SMOOTH_HINT(value), do: JR.static_put(__MODULE__, :GL_LINE_SMOOTH_HINT, value)
def jstatic_GL_LINE_STRIP(), do: 3
  def jstatic_set_GL_LINE_STRIP(value), do: JR.static_put(__MODULE__, :GL_LINE_STRIP, value)
def jstatic_GL_LINEAR(), do: 9729
  def jstatic_set_GL_LINEAR(value), do: JR.static_put(__MODULE__, :GL_LINEAR, value)
def jstatic_GL_LINEAR_ATTENUATION(), do: 4616
  def jstatic_set_GL_LINEAR_ATTENUATION(value), do: JR.static_put(__MODULE__, :GL_LINEAR_ATTENUATION, value)
def jstatic_GL_LINEAR_MIPMAP_LINEAR(), do: 9987
  def jstatic_set_GL_LINEAR_MIPMAP_LINEAR(value), do: JR.static_put(__MODULE__, :GL_LINEAR_MIPMAP_LINEAR, value)
def jstatic_GL_LINEAR_MIPMAP_NEAREST(), do: 9985
  def jstatic_set_GL_LINEAR_MIPMAP_NEAREST(value), do: JR.static_put(__MODULE__, :GL_LINEAR_MIPMAP_NEAREST, value)
def jstatic_GL_LINES(), do: 1
  def jstatic_set_GL_LINES(value), do: JR.static_put(__MODULE__, :GL_LINES, value)
def jstatic_GL_LUMINANCE(), do: 6409
  def jstatic_set_GL_LUMINANCE(value), do: JR.static_put(__MODULE__, :GL_LUMINANCE, value)
def jstatic_GL_LUMINANCE_ALPHA(), do: 6410
  def jstatic_set_GL_LUMINANCE_ALPHA(value), do: JR.static_put(__MODULE__, :GL_LUMINANCE_ALPHA, value)
def jstatic_GL_MAX_ELEMENTS_INDICES(), do: 33001
  def jstatic_set_GL_MAX_ELEMENTS_INDICES(value), do: JR.static_put(__MODULE__, :GL_MAX_ELEMENTS_INDICES, value)
def jstatic_GL_MAX_ELEMENTS_VERTICES(), do: 33000
  def jstatic_set_GL_MAX_ELEMENTS_VERTICES(value), do: JR.static_put(__MODULE__, :GL_MAX_ELEMENTS_VERTICES, value)
def jstatic_GL_MAX_LIGHTS(), do: 3377
  def jstatic_set_GL_MAX_LIGHTS(value), do: JR.static_put(__MODULE__, :GL_MAX_LIGHTS, value)
def jstatic_GL_MAX_MODELVIEW_STACK_DEPTH(), do: 3382
  def jstatic_set_GL_MAX_MODELVIEW_STACK_DEPTH(value), do: JR.static_put(__MODULE__, :GL_MAX_MODELVIEW_STACK_DEPTH, value)
def jstatic_GL_MAX_PROJECTION_STACK_DEPTH(), do: 3384
  def jstatic_set_GL_MAX_PROJECTION_STACK_DEPTH(value), do: JR.static_put(__MODULE__, :GL_MAX_PROJECTION_STACK_DEPTH, value)
def jstatic_GL_MAX_TEXTURE_SIZE(), do: 3379
  def jstatic_set_GL_MAX_TEXTURE_SIZE(value), do: JR.static_put(__MODULE__, :GL_MAX_TEXTURE_SIZE, value)
def jstatic_GL_MAX_TEXTURE_STACK_DEPTH(), do: 3385
  def jstatic_set_GL_MAX_TEXTURE_STACK_DEPTH(value), do: JR.static_put(__MODULE__, :GL_MAX_TEXTURE_STACK_DEPTH, value)
def jstatic_GL_MAX_TEXTURE_UNITS(), do: 34018
  def jstatic_set_GL_MAX_TEXTURE_UNITS(value), do: JR.static_put(__MODULE__, :GL_MAX_TEXTURE_UNITS, value)
def jstatic_GL_MAX_VIEWPORT_DIMS(), do: 3386
  def jstatic_set_GL_MAX_VIEWPORT_DIMS(value), do: JR.static_put(__MODULE__, :GL_MAX_VIEWPORT_DIMS, value)
def jstatic_GL_MODELVIEW(), do: 5888
  def jstatic_set_GL_MODELVIEW(value), do: JR.static_put(__MODULE__, :GL_MODELVIEW, value)
def jstatic_GL_MODULATE(), do: 8448
  def jstatic_set_GL_MODULATE(value), do: JR.static_put(__MODULE__, :GL_MODULATE, value)
def jstatic_GL_MULTISAMPLE(), do: 32925
  def jstatic_set_GL_MULTISAMPLE(value), do: JR.static_put(__MODULE__, :GL_MULTISAMPLE, value)
def jstatic_GL_NAND(), do: 5390
  def jstatic_set_GL_NAND(value), do: JR.static_put(__MODULE__, :GL_NAND, value)
def jstatic_GL_NEAREST(), do: 9728
  def jstatic_set_GL_NEAREST(value), do: JR.static_put(__MODULE__, :GL_NEAREST, value)
def jstatic_GL_NEAREST_MIPMAP_LINEAR(), do: 9986
  def jstatic_set_GL_NEAREST_MIPMAP_LINEAR(value), do: JR.static_put(__MODULE__, :GL_NEAREST_MIPMAP_LINEAR, value)
def jstatic_GL_NEAREST_MIPMAP_NEAREST(), do: 9984
  def jstatic_set_GL_NEAREST_MIPMAP_NEAREST(value), do: JR.static_put(__MODULE__, :GL_NEAREST_MIPMAP_NEAREST, value)
def jstatic_GL_NEVER(), do: 512
  def jstatic_set_GL_NEVER(value), do: JR.static_put(__MODULE__, :GL_NEVER, value)
def jstatic_GL_NICEST(), do: 4354
  def jstatic_set_GL_NICEST(value), do: JR.static_put(__MODULE__, :GL_NICEST, value)
def jstatic_GL_NO_ERROR(), do: 0
  def jstatic_set_GL_NO_ERROR(value), do: JR.static_put(__MODULE__, :GL_NO_ERROR, value)
def jstatic_GL_NOOP(), do: 5381
  def jstatic_set_GL_NOOP(value), do: JR.static_put(__MODULE__, :GL_NOOP, value)
def jstatic_GL_NOR(), do: 5384
  def jstatic_set_GL_NOR(value), do: JR.static_put(__MODULE__, :GL_NOR, value)
def jstatic_GL_NORMAL_ARRAY(), do: 32885
  def jstatic_set_GL_NORMAL_ARRAY(value), do: JR.static_put(__MODULE__, :GL_NORMAL_ARRAY, value)
def jstatic_GL_NORMALIZE(), do: 2977
  def jstatic_set_GL_NORMALIZE(value), do: JR.static_put(__MODULE__, :GL_NORMALIZE, value)
def jstatic_GL_NOTEQUAL(), do: 517
  def jstatic_set_GL_NOTEQUAL(value), do: JR.static_put(__MODULE__, :GL_NOTEQUAL, value)
def jstatic_GL_NUM_COMPRESSED_TEXTURE_FORMATS(), do: 34466
  def jstatic_set_GL_NUM_COMPRESSED_TEXTURE_FORMATS(value), do: JR.static_put(__MODULE__, :GL_NUM_COMPRESSED_TEXTURE_FORMATS, value)
def jstatic_GL_ONE(), do: 1
  def jstatic_set_GL_ONE(value), do: JR.static_put(__MODULE__, :GL_ONE, value)
def jstatic_GL_ONE_MINUS_DST_ALPHA(), do: 773
  def jstatic_set_GL_ONE_MINUS_DST_ALPHA(value), do: JR.static_put(__MODULE__, :GL_ONE_MINUS_DST_ALPHA, value)
def jstatic_GL_ONE_MINUS_DST_COLOR(), do: 775
  def jstatic_set_GL_ONE_MINUS_DST_COLOR(value), do: JR.static_put(__MODULE__, :GL_ONE_MINUS_DST_COLOR, value)
def jstatic_GL_ONE_MINUS_SRC_ALPHA(), do: 771
  def jstatic_set_GL_ONE_MINUS_SRC_ALPHA(value), do: JR.static_put(__MODULE__, :GL_ONE_MINUS_SRC_ALPHA, value)
def jstatic_GL_ONE_MINUS_SRC_COLOR(), do: 769
  def jstatic_set_GL_ONE_MINUS_SRC_COLOR(value), do: JR.static_put(__MODULE__, :GL_ONE_MINUS_SRC_COLOR, value)
def jstatic_GL_OR(), do: 5383
  def jstatic_set_GL_OR(value), do: JR.static_put(__MODULE__, :GL_OR, value)
def jstatic_GL_OR_INVERTED(), do: 5389
  def jstatic_set_GL_OR_INVERTED(value), do: JR.static_put(__MODULE__, :GL_OR_INVERTED, value)
def jstatic_GL_OR_REVERSE(), do: 5387
  def jstatic_set_GL_OR_REVERSE(value), do: JR.static_put(__MODULE__, :GL_OR_REVERSE, value)
def jstatic_GL_OUT_OF_MEMORY(), do: 1285
  def jstatic_set_GL_OUT_OF_MEMORY(value), do: JR.static_put(__MODULE__, :GL_OUT_OF_MEMORY, value)
def jstatic_GL_PACK_ALIGNMENT(), do: 3333
  def jstatic_set_GL_PACK_ALIGNMENT(value), do: JR.static_put(__MODULE__, :GL_PACK_ALIGNMENT, value)
def jstatic_GL_PALETTE4_R5_G6_B5_OES(), do: 35730
  def jstatic_set_GL_PALETTE4_R5_G6_B5_OES(value), do: JR.static_put(__MODULE__, :GL_PALETTE4_R5_G6_B5_OES, value)
def jstatic_GL_PALETTE4_RGB5_A1_OES(), do: 35732
  def jstatic_set_GL_PALETTE4_RGB5_A1_OES(value), do: JR.static_put(__MODULE__, :GL_PALETTE4_RGB5_A1_OES, value)
def jstatic_GL_PALETTE4_RGB8_OES(), do: 35728
  def jstatic_set_GL_PALETTE4_RGB8_OES(value), do: JR.static_put(__MODULE__, :GL_PALETTE4_RGB8_OES, value)
def jstatic_GL_PALETTE4_RGBA4_OES(), do: 35731
  def jstatic_set_GL_PALETTE4_RGBA4_OES(value), do: JR.static_put(__MODULE__, :GL_PALETTE4_RGBA4_OES, value)
def jstatic_GL_PALETTE4_RGBA8_OES(), do: 35729
  def jstatic_set_GL_PALETTE4_RGBA8_OES(value), do: JR.static_put(__MODULE__, :GL_PALETTE4_RGBA8_OES, value)
def jstatic_GL_PALETTE8_R5_G6_B5_OES(), do: 35735
  def jstatic_set_GL_PALETTE8_R5_G6_B5_OES(value), do: JR.static_put(__MODULE__, :GL_PALETTE8_R5_G6_B5_OES, value)
def jstatic_GL_PALETTE8_RGB5_A1_OES(), do: 35737
  def jstatic_set_GL_PALETTE8_RGB5_A1_OES(value), do: JR.static_put(__MODULE__, :GL_PALETTE8_RGB5_A1_OES, value)
def jstatic_GL_PALETTE8_RGB8_OES(), do: 35733
  def jstatic_set_GL_PALETTE8_RGB8_OES(value), do: JR.static_put(__MODULE__, :GL_PALETTE8_RGB8_OES, value)
def jstatic_GL_PALETTE8_RGBA4_OES(), do: 35736
  def jstatic_set_GL_PALETTE8_RGBA4_OES(value), do: JR.static_put(__MODULE__, :GL_PALETTE8_RGBA4_OES, value)
def jstatic_GL_PALETTE8_RGBA8_OES(), do: 35734
  def jstatic_set_GL_PALETTE8_RGBA8_OES(value), do: JR.static_put(__MODULE__, :GL_PALETTE8_RGBA8_OES, value)
def jstatic_GL_PERSPECTIVE_CORRECTION_HINT(), do: 3152
  def jstatic_set_GL_PERSPECTIVE_CORRECTION_HINT(value), do: JR.static_put(__MODULE__, :GL_PERSPECTIVE_CORRECTION_HINT, value)
def jstatic_GL_POINT_SMOOTH(), do: 2832
  def jstatic_set_GL_POINT_SMOOTH(value), do: JR.static_put(__MODULE__, :GL_POINT_SMOOTH, value)
def jstatic_GL_POINT_SMOOTH_HINT(), do: 3153
  def jstatic_set_GL_POINT_SMOOTH_HINT(value), do: JR.static_put(__MODULE__, :GL_POINT_SMOOTH_HINT, value)
def jstatic_GL_POINTS(), do: 0
  def jstatic_set_GL_POINTS(value), do: JR.static_put(__MODULE__, :GL_POINTS, value)
def jstatic_GL_POINT_FADE_THRESHOLD_SIZE(), do: 33064
  def jstatic_set_GL_POINT_FADE_THRESHOLD_SIZE(value), do: JR.static_put(__MODULE__, :GL_POINT_FADE_THRESHOLD_SIZE, value)
def jstatic_GL_POINT_SIZE(), do: 2833
  def jstatic_set_GL_POINT_SIZE(value), do: JR.static_put(__MODULE__, :GL_POINT_SIZE, value)
def jstatic_GL_POLYGON_OFFSET_FILL(), do: 32823
  def jstatic_set_GL_POLYGON_OFFSET_FILL(value), do: JR.static_put(__MODULE__, :GL_POLYGON_OFFSET_FILL, value)
def jstatic_GL_POLYGON_SMOOTH_HINT(), do: 3155
  def jstatic_set_GL_POLYGON_SMOOTH_HINT(value), do: JR.static_put(__MODULE__, :GL_POLYGON_SMOOTH_HINT, value)
def jstatic_GL_POSITION(), do: 4611
  def jstatic_set_GL_POSITION(value), do: JR.static_put(__MODULE__, :GL_POSITION, value)
def jstatic_GL_PROJECTION(), do: 5889
  def jstatic_set_GL_PROJECTION(value), do: JR.static_put(__MODULE__, :GL_PROJECTION, value)
def jstatic_GL_QUADRATIC_ATTENUATION(), do: 4617
  def jstatic_set_GL_QUADRATIC_ATTENUATION(value), do: JR.static_put(__MODULE__, :GL_QUADRATIC_ATTENUATION, value)
def jstatic_GL_RED_BITS(), do: 3410
  def jstatic_set_GL_RED_BITS(value), do: JR.static_put(__MODULE__, :GL_RED_BITS, value)
def jstatic_GL_RENDERER(), do: 7937
  def jstatic_set_GL_RENDERER(value), do: JR.static_put(__MODULE__, :GL_RENDERER, value)
def jstatic_GL_REPEAT(), do: 10497
  def jstatic_set_GL_REPEAT(value), do: JR.static_put(__MODULE__, :GL_REPEAT, value)
def jstatic_GL_REPLACE(), do: 7681
  def jstatic_set_GL_REPLACE(value), do: JR.static_put(__MODULE__, :GL_REPLACE, value)
def jstatic_GL_RESCALE_NORMAL(), do: 32826
  def jstatic_set_GL_RESCALE_NORMAL(value), do: JR.static_put(__MODULE__, :GL_RESCALE_NORMAL, value)
def jstatic_GL_RGB(), do: 6407
  def jstatic_set_GL_RGB(value), do: JR.static_put(__MODULE__, :GL_RGB, value)
def jstatic_GL_RGBA(), do: 6408
  def jstatic_set_GL_RGBA(value), do: JR.static_put(__MODULE__, :GL_RGBA, value)
def jstatic_GL_SAMPLE_ALPHA_TO_COVERAGE(), do: 32926
  def jstatic_set_GL_SAMPLE_ALPHA_TO_COVERAGE(value), do: JR.static_put(__MODULE__, :GL_SAMPLE_ALPHA_TO_COVERAGE, value)
def jstatic_GL_SAMPLE_ALPHA_TO_ONE(), do: 32927
  def jstatic_set_GL_SAMPLE_ALPHA_TO_ONE(value), do: JR.static_put(__MODULE__, :GL_SAMPLE_ALPHA_TO_ONE, value)
def jstatic_GL_SAMPLE_COVERAGE(), do: 32928
  def jstatic_set_GL_SAMPLE_COVERAGE(value), do: JR.static_put(__MODULE__, :GL_SAMPLE_COVERAGE, value)
def jstatic_GL_SCISSOR_TEST(), do: 3089
  def jstatic_set_GL_SCISSOR_TEST(value), do: JR.static_put(__MODULE__, :GL_SCISSOR_TEST, value)
def jstatic_GL_SET(), do: 5391
  def jstatic_set_GL_SET(value), do: JR.static_put(__MODULE__, :GL_SET, value)
def jstatic_GL_SHININESS(), do: 5633
  def jstatic_set_GL_SHININESS(value), do: JR.static_put(__MODULE__, :GL_SHININESS, value)
def jstatic_GL_SHORT(), do: 5122
  def jstatic_set_GL_SHORT(value), do: JR.static_put(__MODULE__, :GL_SHORT, value)
def jstatic_GL_SMOOTH(), do: 7425
  def jstatic_set_GL_SMOOTH(value), do: JR.static_put(__MODULE__, :GL_SMOOTH, value)
def jstatic_GL_SMOOTH_LINE_WIDTH_RANGE(), do: 2850
  def jstatic_set_GL_SMOOTH_LINE_WIDTH_RANGE(value), do: JR.static_put(__MODULE__, :GL_SMOOTH_LINE_WIDTH_RANGE, value)
def jstatic_GL_SMOOTH_POINT_SIZE_RANGE(), do: 2834
  def jstatic_set_GL_SMOOTH_POINT_SIZE_RANGE(value), do: JR.static_put(__MODULE__, :GL_SMOOTH_POINT_SIZE_RANGE, value)
def jstatic_GL_SPECULAR(), do: 4610
  def jstatic_set_GL_SPECULAR(value), do: JR.static_put(__MODULE__, :GL_SPECULAR, value)
def jstatic_GL_SPOT_CUTOFF(), do: 4614
  def jstatic_set_GL_SPOT_CUTOFF(value), do: JR.static_put(__MODULE__, :GL_SPOT_CUTOFF, value)
def jstatic_GL_SPOT_DIRECTION(), do: 4612
  def jstatic_set_GL_SPOT_DIRECTION(value), do: JR.static_put(__MODULE__, :GL_SPOT_DIRECTION, value)
def jstatic_GL_SPOT_EXPONENT(), do: 4613
  def jstatic_set_GL_SPOT_EXPONENT(value), do: JR.static_put(__MODULE__, :GL_SPOT_EXPONENT, value)
def jstatic_GL_SRC_ALPHA(), do: 770
  def jstatic_set_GL_SRC_ALPHA(value), do: JR.static_put(__MODULE__, :GL_SRC_ALPHA, value)
def jstatic_GL_SRC_ALPHA_SATURATE(), do: 776
  def jstatic_set_GL_SRC_ALPHA_SATURATE(value), do: JR.static_put(__MODULE__, :GL_SRC_ALPHA_SATURATE, value)
def jstatic_GL_SRC_COLOR(), do: 768
  def jstatic_set_GL_SRC_COLOR(value), do: JR.static_put(__MODULE__, :GL_SRC_COLOR, value)
def jstatic_GL_STACK_OVERFLOW(), do: 1283
  def jstatic_set_GL_STACK_OVERFLOW(value), do: JR.static_put(__MODULE__, :GL_STACK_OVERFLOW, value)
def jstatic_GL_STACK_UNDERFLOW(), do: 1284
  def jstatic_set_GL_STACK_UNDERFLOW(value), do: JR.static_put(__MODULE__, :GL_STACK_UNDERFLOW, value)
def jstatic_GL_STENCIL_BITS(), do: 3415
  def jstatic_set_GL_STENCIL_BITS(value), do: JR.static_put(__MODULE__, :GL_STENCIL_BITS, value)
def jstatic_GL_STENCIL_BUFFER_BIT(), do: 1024
  def jstatic_set_GL_STENCIL_BUFFER_BIT(value), do: JR.static_put(__MODULE__, :GL_STENCIL_BUFFER_BIT, value)
def jstatic_GL_STENCIL_TEST(), do: 2960
  def jstatic_set_GL_STENCIL_TEST(value), do: JR.static_put(__MODULE__, :GL_STENCIL_TEST, value)
def jstatic_GL_SUBPIXEL_BITS(), do: 3408
  def jstatic_set_GL_SUBPIXEL_BITS(value), do: JR.static_put(__MODULE__, :GL_SUBPIXEL_BITS, value)
def jstatic_GL_TEXTURE(), do: 5890
  def jstatic_set_GL_TEXTURE(value), do: JR.static_put(__MODULE__, :GL_TEXTURE, value)
def jstatic_GL_TEXTURE_2D(), do: 3553
  def jstatic_set_GL_TEXTURE_2D(value), do: JR.static_put(__MODULE__, :GL_TEXTURE_2D, value)
def jstatic_GL_TEXTURE_COORD_ARRAY(), do: 32888
  def jstatic_set_GL_TEXTURE_COORD_ARRAY(value), do: JR.static_put(__MODULE__, :GL_TEXTURE_COORD_ARRAY, value)
def jstatic_GL_TEXTURE_ENV(), do: 8960
  def jstatic_set_GL_TEXTURE_ENV(value), do: JR.static_put(__MODULE__, :GL_TEXTURE_ENV, value)
def jstatic_GL_TEXTURE_ENV_COLOR(), do: 8705
  def jstatic_set_GL_TEXTURE_ENV_COLOR(value), do: JR.static_put(__MODULE__, :GL_TEXTURE_ENV_COLOR, value)
def jstatic_GL_TEXTURE_ENV_MODE(), do: 8704
  def jstatic_set_GL_TEXTURE_ENV_MODE(value), do: JR.static_put(__MODULE__, :GL_TEXTURE_ENV_MODE, value)
def jstatic_GL_TEXTURE_MAG_FILTER(), do: 10240
  def jstatic_set_GL_TEXTURE_MAG_FILTER(value), do: JR.static_put(__MODULE__, :GL_TEXTURE_MAG_FILTER, value)
def jstatic_GL_TEXTURE_MIN_FILTER(), do: 10241
  def jstatic_set_GL_TEXTURE_MIN_FILTER(value), do: JR.static_put(__MODULE__, :GL_TEXTURE_MIN_FILTER, value)
def jstatic_GL_TEXTURE_WRAP_S(), do: 10242
  def jstatic_set_GL_TEXTURE_WRAP_S(value), do: JR.static_put(__MODULE__, :GL_TEXTURE_WRAP_S, value)
def jstatic_GL_TEXTURE_WRAP_T(), do: 10243
  def jstatic_set_GL_TEXTURE_WRAP_T(value), do: JR.static_put(__MODULE__, :GL_TEXTURE_WRAP_T, value)
def jstatic_GL_TEXTURE0(), do: 33984
  def jstatic_set_GL_TEXTURE0(value), do: JR.static_put(__MODULE__, :GL_TEXTURE0, value)
def jstatic_GL_TEXTURE1(), do: 33985
  def jstatic_set_GL_TEXTURE1(value), do: JR.static_put(__MODULE__, :GL_TEXTURE1, value)
def jstatic_GL_TEXTURE2(), do: 33986
  def jstatic_set_GL_TEXTURE2(value), do: JR.static_put(__MODULE__, :GL_TEXTURE2, value)
def jstatic_GL_TEXTURE3(), do: 33987
  def jstatic_set_GL_TEXTURE3(value), do: JR.static_put(__MODULE__, :GL_TEXTURE3, value)
def jstatic_GL_TEXTURE4(), do: 33988
  def jstatic_set_GL_TEXTURE4(value), do: JR.static_put(__MODULE__, :GL_TEXTURE4, value)
def jstatic_GL_TEXTURE5(), do: 33989
  def jstatic_set_GL_TEXTURE5(value), do: JR.static_put(__MODULE__, :GL_TEXTURE5, value)
def jstatic_GL_TEXTURE6(), do: 33990
  def jstatic_set_GL_TEXTURE6(value), do: JR.static_put(__MODULE__, :GL_TEXTURE6, value)
def jstatic_GL_TEXTURE7(), do: 33991
  def jstatic_set_GL_TEXTURE7(value), do: JR.static_put(__MODULE__, :GL_TEXTURE7, value)
def jstatic_GL_TEXTURE8(), do: 33992
  def jstatic_set_GL_TEXTURE8(value), do: JR.static_put(__MODULE__, :GL_TEXTURE8, value)
def jstatic_GL_TEXTURE9(), do: 33993
  def jstatic_set_GL_TEXTURE9(value), do: JR.static_put(__MODULE__, :GL_TEXTURE9, value)
def jstatic_GL_TEXTURE10(), do: 33994
  def jstatic_set_GL_TEXTURE10(value), do: JR.static_put(__MODULE__, :GL_TEXTURE10, value)
def jstatic_GL_TEXTURE11(), do: 33995
  def jstatic_set_GL_TEXTURE11(value), do: JR.static_put(__MODULE__, :GL_TEXTURE11, value)
def jstatic_GL_TEXTURE12(), do: 33996
  def jstatic_set_GL_TEXTURE12(value), do: JR.static_put(__MODULE__, :GL_TEXTURE12, value)
def jstatic_GL_TEXTURE13(), do: 33997
  def jstatic_set_GL_TEXTURE13(value), do: JR.static_put(__MODULE__, :GL_TEXTURE13, value)
def jstatic_GL_TEXTURE14(), do: 33998
  def jstatic_set_GL_TEXTURE14(value), do: JR.static_put(__MODULE__, :GL_TEXTURE14, value)
def jstatic_GL_TEXTURE15(), do: 33999
  def jstatic_set_GL_TEXTURE15(value), do: JR.static_put(__MODULE__, :GL_TEXTURE15, value)
def jstatic_GL_TEXTURE16(), do: 34000
  def jstatic_set_GL_TEXTURE16(value), do: JR.static_put(__MODULE__, :GL_TEXTURE16, value)
def jstatic_GL_TEXTURE17(), do: 34001
  def jstatic_set_GL_TEXTURE17(value), do: JR.static_put(__MODULE__, :GL_TEXTURE17, value)
def jstatic_GL_TEXTURE18(), do: 34002
  def jstatic_set_GL_TEXTURE18(value), do: JR.static_put(__MODULE__, :GL_TEXTURE18, value)
def jstatic_GL_TEXTURE19(), do: 34003
  def jstatic_set_GL_TEXTURE19(value), do: JR.static_put(__MODULE__, :GL_TEXTURE19, value)
def jstatic_GL_TEXTURE20(), do: 34004
  def jstatic_set_GL_TEXTURE20(value), do: JR.static_put(__MODULE__, :GL_TEXTURE20, value)
def jstatic_GL_TEXTURE21(), do: 34005
  def jstatic_set_GL_TEXTURE21(value), do: JR.static_put(__MODULE__, :GL_TEXTURE21, value)
def jstatic_GL_TEXTURE22(), do: 34006
  def jstatic_set_GL_TEXTURE22(value), do: JR.static_put(__MODULE__, :GL_TEXTURE22, value)
def jstatic_GL_TEXTURE23(), do: 34007
  def jstatic_set_GL_TEXTURE23(value), do: JR.static_put(__MODULE__, :GL_TEXTURE23, value)
def jstatic_GL_TEXTURE24(), do: 34008
  def jstatic_set_GL_TEXTURE24(value), do: JR.static_put(__MODULE__, :GL_TEXTURE24, value)
def jstatic_GL_TEXTURE25(), do: 34009
  def jstatic_set_GL_TEXTURE25(value), do: JR.static_put(__MODULE__, :GL_TEXTURE25, value)
def jstatic_GL_TEXTURE26(), do: 34010
  def jstatic_set_GL_TEXTURE26(value), do: JR.static_put(__MODULE__, :GL_TEXTURE26, value)
def jstatic_GL_TEXTURE27(), do: 34011
  def jstatic_set_GL_TEXTURE27(value), do: JR.static_put(__MODULE__, :GL_TEXTURE27, value)
def jstatic_GL_TEXTURE28(), do: 34012
  def jstatic_set_GL_TEXTURE28(value), do: JR.static_put(__MODULE__, :GL_TEXTURE28, value)
def jstatic_GL_TEXTURE29(), do: 34013
  def jstatic_set_GL_TEXTURE29(value), do: JR.static_put(__MODULE__, :GL_TEXTURE29, value)
def jstatic_GL_TEXTURE30(), do: 34014
  def jstatic_set_GL_TEXTURE30(value), do: JR.static_put(__MODULE__, :GL_TEXTURE30, value)
def jstatic_GL_TEXTURE31(), do: 34015
  def jstatic_set_GL_TEXTURE31(value), do: JR.static_put(__MODULE__, :GL_TEXTURE31, value)
def jstatic_GL_TRIANGLE_FAN(), do: 6
  def jstatic_set_GL_TRIANGLE_FAN(value), do: JR.static_put(__MODULE__, :GL_TRIANGLE_FAN, value)
def jstatic_GL_TRIANGLE_STRIP(), do: 5
  def jstatic_set_GL_TRIANGLE_STRIP(value), do: JR.static_put(__MODULE__, :GL_TRIANGLE_STRIP, value)
def jstatic_GL_TRIANGLES(), do: 4
  def jstatic_set_GL_TRIANGLES(value), do: JR.static_put(__MODULE__, :GL_TRIANGLES, value)
def jstatic_GL_TRUE(), do: 1
  def jstatic_set_GL_TRUE(value), do: JR.static_put(__MODULE__, :GL_TRUE, value)
def jstatic_GL_UNPACK_ALIGNMENT(), do: 3317
  def jstatic_set_GL_UNPACK_ALIGNMENT(value), do: JR.static_put(__MODULE__, :GL_UNPACK_ALIGNMENT, value)
def jstatic_GL_UNSIGNED_BYTE(), do: 5121
  def jstatic_set_GL_UNSIGNED_BYTE(value), do: JR.static_put(__MODULE__, :GL_UNSIGNED_BYTE, value)
def jstatic_GL_UNSIGNED_SHORT(), do: 5123
  def jstatic_set_GL_UNSIGNED_SHORT(value), do: JR.static_put(__MODULE__, :GL_UNSIGNED_SHORT, value)
def jstatic_GL_UNSIGNED_SHORT_4_4_4_4(), do: 32819
  def jstatic_set_GL_UNSIGNED_SHORT_4_4_4_4(value), do: JR.static_put(__MODULE__, :GL_UNSIGNED_SHORT_4_4_4_4, value)
def jstatic_GL_UNSIGNED_SHORT_5_5_5_1(), do: 32820
  def jstatic_set_GL_UNSIGNED_SHORT_5_5_5_1(value), do: JR.static_put(__MODULE__, :GL_UNSIGNED_SHORT_5_5_5_1, value)
def jstatic_GL_UNSIGNED_SHORT_5_6_5(), do: 33635
  def jstatic_set_GL_UNSIGNED_SHORT_5_6_5(value), do: JR.static_put(__MODULE__, :GL_UNSIGNED_SHORT_5_6_5, value)
def jstatic_GL_VENDOR(), do: 7936
  def jstatic_set_GL_VENDOR(value), do: JR.static_put(__MODULE__, :GL_VENDOR, value)
def jstatic_GL_VERSION(), do: 7938
  def jstatic_set_GL_VERSION(value), do: JR.static_put(__MODULE__, :GL_VERSION, value)
def jstatic_GL_VERTEX_ARRAY(), do: 32884
  def jstatic_set_GL_VERTEX_ARRAY(value), do: JR.static_put(__MODULE__, :GL_VERTEX_ARRAY, value)
def jstatic_GL_XOR(), do: 5382
  def jstatic_set_GL_XOR(value), do: JR.static_put(__MODULE__, :GL_XOR, value)
def jstatic_GL_ZERO(), do: 0
  def jstatic_set_GL_ZERO(value), do: JR.static_put(__MODULE__, :GL_ZERO, value)


  def jm_glActiveTexture(this, p_texture) when is_integer(p_texture) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glActiveTexture")})
    end)
  end


  def jm_glAlphaFunc(this, p_func, p_ref) when is_integer(p_func) and is_number(p_ref) do
    p_ref = JR.f32(p_ref)
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glAlphaFunc")})
    end)
  end


  def jm_glBindTexture(this, p_target, p_texture) when is_integer(p_target) and is_integer(p_texture) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glBindTexture")})
    end)
  end


  def jm_glBlendFunc(this, p_sfactor, p_dfactor) when is_integer(p_sfactor) and is_integer(p_dfactor) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glBlendFunc")})
    end)
  end


  def jm_glClear(this, p_mask) when is_integer(p_mask) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glClear")})
    end)
  end


  def jm_glClearColor(this, p_red, p_green, p_blue, p_alpha) when is_number(p_red) and is_number(p_green) and is_number(p_blue) and is_number(p_alpha) do
    p_red = JR.f32(p_red)
    p_green = JR.f32(p_green)
    p_blue = JR.f32(p_blue)
    p_alpha = JR.f32(p_alpha)
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glClearColor")})
    end)
  end


  def jm_glClearDepthf(this, p_depth) when is_number(p_depth) do
    p_depth = JR.f32(p_depth)
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glClearDepthf")})
    end)
  end


  def jm_glClearStencil(this, p_s) when is_integer(p_s) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glClearStencil")})
    end)
  end


  def jm_glClientActiveTexture(this, p_texture) when is_integer(p_texture) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glClientActiveTexture")})
    end)
  end


  def jm_glColor4f(this, p_red, p_green, p_blue, p_alpha) when is_number(p_red) and is_number(p_green) and is_number(p_blue) and is_number(p_alpha) do
    p_red = JR.f32(p_red)
    p_green = JR.f32(p_green)
    p_blue = JR.f32(p_blue)
    p_alpha = JR.f32(p_alpha)
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glColor4f")})
    end)
  end


  def jm_glColorMask(this, p_red, p_green, p_blue, p_alpha) when is_boolean(p_red) and is_boolean(p_green) and is_boolean(p_blue) and is_boolean(p_alpha) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glColorMask")})
    end)
  end


  def jm_glColorPointer(this, p_size, p_type, p_stride, p_pointer) when is_integer(p_size) and is_integer(p_type) and is_integer(p_stride) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glColorPointer")})
    end)
  end


  def jm_glCompressedTexImage2D(this, p_target, p_level, p_internalformat, p_width, p_height, p_border, p_imageSize, p_data) when is_integer(p_target) and is_integer(p_level) and is_integer(p_internalformat) and is_integer(p_width) and is_integer(p_height) and is_integer(p_border) and is_integer(p_imageSize) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glCompressedTexImage2D")})
    end)
  end


  def jm_glCompressedTexSubImage2D(this, p_target, p_level, p_xoffset, p_yoffset, p_width, p_height, p_format, p_imageSize, p_data) when is_integer(p_target) and is_integer(p_level) and is_integer(p_xoffset) and is_integer(p_yoffset) and is_integer(p_width) and is_integer(p_height) and is_integer(p_format) and is_integer(p_imageSize) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glCompressedTexSubImage2D")})
    end)
  end


  def jm_glCopyTexImage2D(this, p_target, p_level, p_internalformat, p_x, p_y, p_width, p_height, p_border) when is_integer(p_target) and is_integer(p_level) and is_integer(p_internalformat) and is_integer(p_x) and is_integer(p_y) and is_integer(p_width) and is_integer(p_height) and is_integer(p_border) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glCopyTexImage2D")})
    end)
  end


  def jm_glCopyTexSubImage2D(this, p_target, p_level, p_xoffset, p_yoffset, p_x, p_y, p_width, p_height) when is_integer(p_target) and is_integer(p_level) and is_integer(p_xoffset) and is_integer(p_yoffset) and is_integer(p_x) and is_integer(p_y) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glCopyTexSubImage2D")})
    end)
  end


  def jm_glCullFace(this, p_mode) when is_integer(p_mode) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glCullFace")})
    end)
  end


  def jm_glDeleteTextures(this, p_n, p_textures, p_offset) when is_integer(p_n) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glDeleteTextures")})
    end)
  end


  def jm_glDeleteTextures(this, p_n, p_textures) when is_integer(p_n) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glDeleteTextures")})
    end)
  end


  def jm_glDepthFunc(this, p_func) when is_integer(p_func) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glDepthFunc")})
    end)
  end


  def jm_glDepthMask(this, p_flag) when is_boolean(p_flag) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glDepthMask")})
    end)
  end


  def jm_glDepthRangef(this, p_zNear, p_zFar) when is_number(p_zNear) and is_number(p_zFar) do
    p_zNear = JR.f32(p_zNear)
    p_zFar = JR.f32(p_zFar)
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glDepthRangef")})
    end)
  end


  def jm_glDisable(this, p_cap) when is_integer(p_cap) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glDisable")})
    end)
  end


  def jm_glDisableClientState(this, p_array) when is_integer(p_array) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glDisableClientState")})
    end)
  end


  def jm_glDrawArrays(this, p_mode, p_first, p_count) when is_integer(p_mode) and is_integer(p_first) and is_integer(p_count) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glDrawArrays")})
    end)
  end


  def jm_glDrawElements(this, p_mode, p_count, p_type, p_indices) when is_integer(p_mode) and is_integer(p_count) and is_integer(p_type) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glDrawElements")})
    end)
  end


  def jm_glEnable(this, p_cap) when is_integer(p_cap) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glEnable")})
    end)
  end


  def jm_glEnableClientState(this, p_array) when is_integer(p_array) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glEnableClientState")})
    end)
  end


  def jm_glFinish(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glFinish")})
    end)
  end


  def jm_glFlush(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glFlush")})
    end)
  end


  def jm_glFogf(this, p_pname, p_param) when is_integer(p_pname) and is_number(p_param) do
    p_param = JR.f32(p_param)
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glFogf")})
    end)
  end


  def jm_glFogfv(this, p_pname, p_params, p_offset) when is_integer(p_pname) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glFogfv")})
    end)
  end


  def jm_glFogfv(this, p_pname, p_params) when is_integer(p_pname) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glFogfv")})
    end)
  end


  def jm_glFrontFace(this, p_mode) when is_integer(p_mode) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glFrontFace")})
    end)
  end


  def jm_glFrustumf(this, p_left, p_right, p_bottom, p_top, p_zNear, p_zFar) when is_number(p_left) and is_number(p_right) and is_number(p_bottom) and is_number(p_top) and is_number(p_zNear) and is_number(p_zFar) do
    p_left = JR.f32(p_left)
    p_right = JR.f32(p_right)
    p_bottom = JR.f32(p_bottom)
    p_top = JR.f32(p_top)
    p_zNear = JR.f32(p_zNear)
    p_zFar = JR.f32(p_zFar)
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glFrustumf")})
    end)
  end


  def jm_glGenTextures(this, p_n, p_textures, p_offset) when is_integer(p_n) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glGenTextures")})
    end)
  end


  def jm_glGenTextures(this, p_n, p_textures) when is_integer(p_n) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glGenTextures")})
    end)
  end


  def jm_glGetError(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glGetError")})
    end)
  end


  def jm_glGetIntegerv(this, p_pname, p_params, p_offset) when is_integer(p_pname) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glGetIntegerv")})
    end)
  end


  def jm_glGetIntegerv(this, p_pname, p_params) when is_integer(p_pname) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glGetIntegerv")})
    end)
  end


  def jm_glGetString(this, p_name) when is_integer(p_name) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glGetString")})
    end)
  end


  def jm_glHint(this, p_target, p_mode) when is_integer(p_target) and is_integer(p_mode) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glHint")})
    end)
  end


  def jm_glLightModelf(this, p_pname, p_param) when is_integer(p_pname) and is_number(p_param) do
    p_param = JR.f32(p_param)
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glLightModelf")})
    end)
  end


  def jm_glLightModelfv(this, p_pname, p_params, p_offset) when is_integer(p_pname) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glLightModelfv")})
    end)
  end


  def jm_glLightModelfv(this, p_pname, p_params) when is_integer(p_pname) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glLightModelfv")})
    end)
  end


  def jm_glLightf(this, p_light, p_pname, p_param) when is_integer(p_light) and is_integer(p_pname) and is_number(p_param) do
    p_param = JR.f32(p_param)
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glLightf")})
    end)
  end


  def jm_glLightfv(this, p_light, p_pname, p_params, p_offset) when is_integer(p_light) and is_integer(p_pname) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glLightfv")})
    end)
  end


  def jm_glLightfv(this, p_light, p_pname, p_params) when is_integer(p_light) and is_integer(p_pname) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glLightfv")})
    end)
  end


  def jm_glLineWidth(this, p_width) when is_number(p_width) do
    p_width = JR.f32(p_width)
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glLineWidth")})
    end)
  end


  def jm_glLoadIdentity(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glLoadIdentity")})
    end)
  end


  def jm_glLoadMatrixf(this, p_m, p_offset) when is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glLoadMatrixf")})
    end)
  end


  def jm_glLoadMatrixf(this, p_m) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glLoadMatrixf")})
    end)
  end


  def jm_glLogicOp(this, p_opcode) when is_integer(p_opcode) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glLogicOp")})
    end)
  end


  def jm_glMaterialf(this, p_face, p_pname, p_param) when is_integer(p_face) and is_integer(p_pname) and is_number(p_param) do
    p_param = JR.f32(p_param)
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glMaterialf")})
    end)
  end


  def jm_glMaterialfv(this, p_face, p_pname, p_params, p_offset) when is_integer(p_face) and is_integer(p_pname) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glMaterialfv")})
    end)
  end


  def jm_glMaterialfv(this, p_face, p_pname, p_params) when is_integer(p_face) and is_integer(p_pname) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glMaterialfv")})
    end)
  end


  def jm_glMatrixMode(this, p_mode) when is_integer(p_mode) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glMatrixMode")})
    end)
  end


  def jm_glMultMatrixf(this, p_m, p_offset) when is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glMultMatrixf")})
    end)
  end


  def jm_glMultMatrixf(this, p_m) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glMultMatrixf")})
    end)
  end


  def jm_glMultiTexCoord4f(this, p_target, p_s, p_t, p_r, p_q) when is_integer(p_target) and is_number(p_s) and is_number(p_t) and is_number(p_r) and is_number(p_q) do
    p_s = JR.f32(p_s)
    p_t = JR.f32(p_t)
    p_r = JR.f32(p_r)
    p_q = JR.f32(p_q)
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glMultiTexCoord4f")})
    end)
  end


  def jm_glNormal3f(this, p_nx, p_ny, p_nz) when is_number(p_nx) and is_number(p_ny) and is_number(p_nz) do
    p_nx = JR.f32(p_nx)
    p_ny = JR.f32(p_ny)
    p_nz = JR.f32(p_nz)
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glNormal3f")})
    end)
  end


  def jm_glNormalPointer(this, p_type, p_stride, p_pointer) when is_integer(p_type) and is_integer(p_stride) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glNormalPointer")})
    end)
  end


  def jm_glOrthof(this, p_left, p_right, p_bottom, p_top, p_zNear, p_zFar) when is_number(p_left) and is_number(p_right) and is_number(p_bottom) and is_number(p_top) and is_number(p_zNear) and is_number(p_zFar) do
    p_left = JR.f32(p_left)
    p_right = JR.f32(p_right)
    p_bottom = JR.f32(p_bottom)
    p_top = JR.f32(p_top)
    p_zNear = JR.f32(p_zNear)
    p_zFar = JR.f32(p_zFar)
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glOrthof")})
    end)
  end


  def jm_glPixelStorei(this, p_pname, p_param) when is_integer(p_pname) and is_integer(p_param) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glPixelStorei")})
    end)
  end


  def jm_glPointSize(this, p_size) when is_number(p_size) do
    p_size = JR.f32(p_size)
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glPointSize")})
    end)
  end


  def jm_glPolygonOffset(this, p_factor, p_units) when is_number(p_factor) and is_number(p_units) do
    p_factor = JR.f32(p_factor)
    p_units = JR.f32(p_units)
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glPolygonOffset")})
    end)
  end


  def jm_glPopMatrix(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glPopMatrix")})
    end)
  end


  def jm_glPushMatrix(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glPushMatrix")})
    end)
  end


  def jm_glReadPixels(this, p_x, p_y, p_width, p_height, p_format, p_type, p_pixels) when is_integer(p_x) and is_integer(p_y) and is_integer(p_width) and is_integer(p_height) and is_integer(p_format) and is_integer(p_type) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glReadPixels")})
    end)
  end


  def jm_glRotatef(this, p_angle, p_x, p_y, p_z) when is_number(p_angle) and is_number(p_x) and is_number(p_y) and is_number(p_z) do
    p_angle = JR.f32(p_angle)
    p_x = JR.f32(p_x)
    p_y = JR.f32(p_y)
    p_z = JR.f32(p_z)
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glRotatef")})
    end)
  end


  def jm_glRotatex(this, p_angle, p_x, p_y, p_z) when is_integer(p_angle) and is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glRotatex")})
    end)
  end


  def jm_glSampleCoverage(this, p_value, p_invert) when is_number(p_value) and is_boolean(p_invert) do
    p_value = JR.f32(p_value)
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glSampleCoverage")})
    end)
  end


  def jm_glScalef(this, p_x, p_y, p_z) when is_number(p_x) and is_number(p_y) and is_number(p_z) do
    p_x = JR.f32(p_x)
    p_y = JR.f32(p_y)
    p_z = JR.f32(p_z)
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glScalef")})
    end)
  end


  def jm_glScalex(this, p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glScalex")})
    end)
  end


  def jm_glScissor(this, p_x, p_y, p_width, p_height) when is_integer(p_x) and is_integer(p_y) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glScissor")})
    end)
  end


  def jm_glShadeModel(this, p_mode) when is_integer(p_mode) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glShadeModel")})
    end)
  end


  def jm_glStencilFunc(this, p_func, p_ref, p_mask) when is_integer(p_func) and is_integer(p_ref) and is_integer(p_mask) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glStencilFunc")})
    end)
  end


  def jm_glStencilMask(this, p_mask) when is_integer(p_mask) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glStencilMask")})
    end)
  end


  def jm_glStencilOp(this, p_fail, p_zfail, p_zpass) when is_integer(p_fail) and is_integer(p_zfail) and is_integer(p_zpass) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glStencilOp")})
    end)
  end


  def jm_glTexCoordPointer(this, p_size, p_type, p_stride, p_pointer) when is_integer(p_size) and is_integer(p_type) and is_integer(p_stride) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glTexCoordPointer")})
    end)
  end


  def jm_glTexEnvf(this, p_target, p_pname, p_param) when is_integer(p_target) and is_integer(p_pname) and is_number(p_param) do
    p_param = JR.f32(p_param)
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glTexEnvf")})
    end)
  end


  def jm_glTexEnvfv(this, p_target, p_pname, p_params, p_offset) when is_integer(p_target) and is_integer(p_pname) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glTexEnvfv")})
    end)
  end


  def jm_glTexEnvfv(this, p_target, p_pname, p_params) when is_integer(p_target) and is_integer(p_pname) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glTexEnvfv")})
    end)
  end


  def jm_glTexImage2D(this, p_target, p_level, p_internalformat, p_width, p_height, p_border, p_format, p_type, p_pixels) when is_integer(p_target) and is_integer(p_level) and is_integer(p_internalformat) and is_integer(p_width) and is_integer(p_height) and is_integer(p_border) and is_integer(p_format) and is_integer(p_type) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glTexImage2D")})
    end)
  end


  def jm_glTexParameterf(this, p_target, p_pname, p_param) when is_integer(p_target) and is_integer(p_pname) and is_number(p_param) do
    p_param = JR.f32(p_param)
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glTexParameterf")})
    end)
  end


  def jm_glTexParameteri(this, p_target, p_pname, p_param) when is_integer(p_target) and is_integer(p_pname) and is_integer(p_param) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glTexParameteri")})
    end)
  end


  def jm_glTexSubImage2D(this, p_target, p_level, p_xoffset, p_yoffset, p_width, p_height, p_format, p_type, p_pixels) when is_integer(p_target) and is_integer(p_level) and is_integer(p_xoffset) and is_integer(p_yoffset) and is_integer(p_width) and is_integer(p_height) and is_integer(p_format) and is_integer(p_type) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glTexSubImage2D")})
    end)
  end


  def jm_glTranslatef(this, p_x, p_y, p_z) when is_number(p_x) and is_number(p_y) and is_number(p_z) do
    p_x = JR.f32(p_x)
    p_y = JR.f32(p_y)
    p_z = JR.f32(p_z)
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glTranslatef")})
    end)
  end


  def jm_glVertexPointer(this, p_size, p_type, p_stride, p_pointer) when is_integer(p_size) and is_integer(p_type) and is_integer(p_stride) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glVertexPointer")})
    end)
  end


  def jm_glViewport(this, p_x, p_y, p_width, p_height) when is_integer(p_x) and is_integer(p_y) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glViewport")})
    end)
  end


  def jm_glBegin(this, p_i) when is_integer(p_i) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glBegin")})
    end)
  end


  def jm_glEnd(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glEnd")})
    end)
  end


  def jm_glVertex3f(this, p_f, p_f2, p_f3) when is_number(p_f) and is_number(p_f2) and is_number(p_f3) do
    p_f = JR.f32(p_f)
    p_f2 = JR.f32(p_f2)
    p_f3 = JR.f32(p_f3)
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glVertex3f")})
    end)
  end


  def jm_glPolygonMode(this, p_i, p_i1) when is_integer(p_i) and is_integer(p_i1) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glPolygonMode")})
    end)
  end
end


