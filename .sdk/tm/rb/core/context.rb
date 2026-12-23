# VoxgigSolardemo SDK context

require_relative '../utility/struct/voxgig_struct'
require_relative 'control'
require_relative 'operation'
require_relative 'spec'
require_relative 'result'
require_relative 'response'
require_relative 'error'
require_relative 'helpers'

class VoxgigSolardemoContext
  # Every context of a client shares its root's operation cache. CRuby's GVL
  # makes each Hash operation atomic; a Ruby without one needs this lock.
  OPMAP_LOCK = Mutex.new

  attr_accessor :id, :client, :utility, :ctrl, :meta, :config,
                :entopts, :optable, :cleancfg, :entity, :shared, :opmap,
                :point,
                :spec, :result, :response, :op, :unexpected_fired, :sources,
                :transfer
  attr_writer :out, :data, :reqdata, :match, :reqmatch
  attr_reader :options

  # A built client's root context takes no other map; a context built by
  # hand takes one.
  def options=(value)
    if @fixed
      raise FrozenError.new("the client's options are fixed at construction: " \
        "build another client for other options", receiver: self)
    end
    @options = value
  end

  def fix_options
    @fixed = true
  end

  # An operation's maps, each made when first read: an entity's context,
  # made for every listed record, reads none of them.
  def out; @out ||= {}; end
  def data; @data ||= {}; end
  def reqdata; @reqdata ||= {}; end
  def match; @match ||= {}; end
  def reqmatch; @reqmatch ||= {}; end

  def initialize(ctxmap = {}, basectx = nil)
    ctxmap ||= {}
    @id = "C#{rand(10000000..99999999)}"
    @out = nil
    # Set by make_error as it fires PreUnexpected, which fires once per
    # operation.
    @unexpected_fired = false

    @client = VoxgigSolardemoHelpers.get_ctx_prop(ctxmap, "client") || basectx&.client
    @utility = VoxgigSolardemoHelpers.get_ctx_prop(ctxmap, "utility") || basectx&.utility

    @ctrl = VoxgigSolardemoControl.new
    ctrl_raw = VoxgigSolardemoHelpers.get_ctx_prop(ctxmap, "ctrl")
    if ctrl_raw.is_a?(Hash)
      @ctrl.throw_err = ctrl_raw["throw"] if ctrl_raw.key?("throw")
      @ctrl.explain = ctrl_raw["explain"] if ctrl_raw["explain"].is_a?(Hash)
      @ctrl.actor = ctrl_raw["actor"] if ctrl_raw.key?("actor")
      @ctrl.paging = ctrl_raw["paging"] if ctrl_raw["paging"].is_a?(Hash)
      @ctrl.transfer = ctrl_raw["transfer"] if ctrl_raw["transfer"].is_a?(Hash)
      @ctrl.progress = ctrl_raw["progress"] if ctrl_raw["progress"].respond_to?(:call)
      @ctrl.signal = ctrl_raw["signal"] if ctrl_raw.key?("signal")
      @ctrl.accept = ctrl_raw["accept"] if ctrl_raw["accept"].is_a?(String)
      @ctrl.headers = ctrl_raw["headers"] if ctrl_raw["headers"].is_a?(Hash)
    elsif basectx&.ctrl && VoxgigSolardemoHelpers.get_ctx_prop(ctxmap, "opname").nil?
      @ctrl = basectx.ctrl
    end

    m = VoxgigSolardemoHelpers.get_ctx_prop(ctxmap, "meta")
    @meta = m.is_a?(Hash) ? m : (basectx&.meta || {})

    cfg = VoxgigSolardemoHelpers.get_ctx_prop(ctxmap, "config")
    @config = cfg.is_a?(Hash) ? cfg : basectx&.config

    eo = VoxgigSolardemoHelpers.get_ctx_prop(ctxmap, "entopts")
    @entopts = eo.is_a?(Hash) ? eo : basectx&.entopts

    o = VoxgigSolardemoHelpers.get_ctx_prop(ctxmap, "options")
    @options = o.is_a?(Hash) ? o : basectx&.options

    # The option table make_options builds; read it through utility/option.
    ot = VoxgigSolardemoHelpers.get_ctx_prop(ctxmap, "optable")
    @optable = ot.is_a?(Array) ? ot : basectx&.optable

    # The clean registry, beside the options rather than in them.
    @cleancfg = VoxgigSolardemoHelpers.get_ctx_prop(ctxmap, "cleancfg") || basectx&.cleancfg

    e = VoxgigSolardemoHelpers.get_ctx_prop(ctxmap, "entity")
    @entity = e || basectx&.entity

    s = VoxgigSolardemoHelpers.get_ctx_prop(ctxmap, "shared")
    @shared = s.is_a?(Hash) ? s : basectx&.shared

    om = VoxgigSolardemoHelpers.get_ctx_prop(ctxmap, "opmap")
    @opmap = om.is_a?(Hash) ? om : (basectx&.opmap || {})

    @data = VoxgigSolardemoHelpers.to_map(VoxgigSolardemoHelpers.get_ctx_prop(ctxmap, "data"))
    @reqdata = VoxgigSolardemoHelpers.to_map(VoxgigSolardemoHelpers.get_ctx_prop(ctxmap, "reqdata"))
    @match = VoxgigSolardemoHelpers.to_map(VoxgigSolardemoHelpers.get_ctx_prop(ctxmap, "match"))
    @reqmatch = VoxgigSolardemoHelpers.to_map(VoxgigSolardemoHelpers.get_ctx_prop(ctxmap, "reqmatch"))
    # The values of the point's binary fields, lifted out of reqdata.
    @sources = nil
    # A binary handle's transfer: the control's own record, counted in place.
    @transfer = @ctrl.transfer

    pt = VoxgigSolardemoHelpers.get_ctx_prop(ctxmap, "point")
    @point = pt.is_a?(Hash) ? pt : basectx&.point

    sp = VoxgigSolardemoHelpers.get_ctx_prop(ctxmap, "spec")
    @spec = sp.is_a?(VoxgigSolardemoSpec) ? sp : basectx&.spec

    r = VoxgigSolardemoHelpers.get_ctx_prop(ctxmap, "result")
    @result = r.is_a?(VoxgigSolardemoResult) ? r : basectx&.result

    rp = VoxgigSolardemoHelpers.get_ctx_prop(ctxmap, "response")
    @response = rp.is_a?(VoxgigSolardemoResponse) ? rp : basectx&.response

    opname = VoxgigSolardemoHelpers.get_ctx_prop(ctxmap, "opname") || ""
    @op = resolve_op(opname)
  end

  def resolve_op(opname)
    # Cache key is `<entity>:<opname>` so two entities with the same op
    # (e.g. both have a "list") get distinct cached Operations. Keying
    # on opname alone caused the first-resolved entity's points to be
    # served to every subsequent entity's call.
    entname = @entity&.respond_to?(:get_name) ? @entity.get_name : "_"
    cache_key = "#{entname}:#{opname}"
    cached = OPMAP_LOCK.synchronize { @opmap[cache_key] }
    return cached if cached
    return VoxgigSolardemoOperation.new({}) if opname.empty?

    opcfg = VoxgigSolardemoStruct.getpath(@config, "entity.#{entname}.op.#{opname}")

    input = (opname == "update" || opname == "create" || opname == "patch") ? "data" : "match"

    points = []
    if opcfg.is_a?(Hash)
      t = VoxgigSolardemoStruct.getprop(opcfg, "points")
      points = t if t.is_a?(Array)
    end

    op = VoxgigSolardemoOperation.new({
      "entity" => entname,
      "name" => opname,
      "input" => input,
      "points" => points,
    })
    # Racing requests get the Operation stored first.
    OPMAP_LOCK.synchronize { @opmap[cache_key] ||= op }
  end

  def make_error(code, msg)
    VoxgigSolardemoError.new(msg, code: code, ctx: self)
  end

  # The serialised context leaves the pipeline (a logger, an error dump), so
  # it is cleaned; the live fields stay raw for the pipeline's own use.
  def to_h
    record = {
      "id" => @id,
      "op" => @op,
      "spec" => @spec,
      "entity" => @entity,
      "result" => @result,
      "response" => @response,
      "meta" => @meta,
    }
    clean = @utility.respond_to?(:clean) ? @utility.clean : nil
    clean.respond_to?(:call) ? clean.call(self, record) : record
  end

  def to_json(*args)
    to_h.to_json(*args)
  end

  def to_s
    "Context " + VoxgigSolardemoStruct.jsonify(to_h)
  end

  def inspect
    to_s
  end
end
