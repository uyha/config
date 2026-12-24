return {
  "L3MON4D3/LuaSnip",
  keys = {
    {
      "<C-c>",
      function()
        local luasnip = require("luasnip")
        if luasnip.choice_active() then require("luasnip.extras.select_choice")() end
      end,
      mode = { "i", "s" },
      desc = "LuaSnip: Open choice for choice_node",
    },
  },
  config = function()
    local luasnip = require("luasnip")

    local options = {
      history = true,
      updateevents = "TextChanged",
    }

    luasnip.config.set_config(options)

    ---@diagnostic disable: unused-function, unused-local

    local ls = require("luasnip")
    local c = ls.choice_node
    local d = ls.dynamic_node
    local f = ls.function_node
    local i = ls.insert_node
    local r = ls.restore_node
    local s = ls.snippet
    local sn = ls.snippet_node
    local t = ls.text_node
    local fmt = function(format, args, opts)
      opts = vim.tbl_extend("force", { repeat_duplicates = true }, opts or {})
      return require("luasnip.extras.fmt").fmt(format, args, opts)
    end
    local l = require("luasnip.extras").l
    local rp = require("luasnip.extras").rep
    local postfix = require("luasnip.extras.postfix").postfix

    local snake_case = function(str)
      str = str:gsub("::", "/")
      str = str:gsub("(%u+)(%u%l)", "%1_%2")
      str = str:gsub("(%u+)(%u%l)", "%1_%2")
      str = str:gsub("(%l)(%u)", "%1_%2")
      str = str:gsub("(%d)(%u)", "%1_%2")
      str = str:gsub("[.-]", "_")
      return str:lower()
    end

    local camel_case = function(str)
      str = str:gsub("-", "_")

      local _start, _end = str:find("^_+")
      _start = _start or 0
      _end = _end or 0

      str = str:sub(_start, _end) .. str:sub(_end + 1):gsub("_(%l)", string.upper)
      return str
    end

    local mixed_case = function(str)
      str = camel_case(str):gsub("^(_*%l)", string.upper)
      return str
    end

    ---@diagnostic enable: unused-function, unused-local
    ls.add_snippets("csv", {
      s(
        "now",
        fmt([[{now}]], {
          now = d(1, function()
            local minute = math.floor(tonumber(os.date("%M")) / 5) * 5

            return sn(nil, {
              i(1, os.date("%Y")),
              t("-"),
              i(2, os.date("%m")),
              t("-"),
              i(3, os.date("%d")),
              t(" "),
              i(4, os.date("%H")),
              t(":"),
              i(5, string.format("%02d", minute)),
            })
          end),
        })
      ),
    })

    ls.add_snippets("", {
      s(
        "uv",
        fmt(
          [[
      #!/usr/bin/env -S uv run --script

      # /// script
      # dependencies = [
      #
      # ]
      # ///
      ]],
          {}
        )
      ),
    })

    ls.add_snippets("lua", {
      s("here", fmt([[print(debug.getinfo(1).source, debug.getinfo(1).currentline{})]], { i(0) })),
      s("luajit", fmt([[#!/usr/bin/env luajit]], {})),
    })

    ls.add_snippets("cmake", {
      s(
        "project",
        fmt(
          [[
          cmake_minimum_required(VERSION {})
          project({} VERSION {} LANGUAGES {})

          list(APPEND CMAKE_MODULE_PATH "${{CMAKE_CURRENT_SOURCE_DIR}}/cmake")
          ]],
          {
            i(1, "3.21"),
            i(2, "Project Name"),
            i(3, "0.1.0"),
            i(4, "CXX"),
          }
        )
      ),
      s(
        "parse",
        fmt(
          [[
          set(options ";")
          set(singles ";")
          set(multis ";")
          cmake_parse_arguments(arg "${{options}}" "${{singles}}" "${{multis}}" ${{ARGN}})
          ]],
          {}
        )
      ),
    })

    local cmake_generators = {
      t("Unix Makefiles"),
      t("Ninja"),
      t("Green Hills MULTI"),
      t("Ninja Multi-Config"),
      t("Watcom WMake"),
      t("CodeBlocks - Ninja"),
      t("CodeBlocks - Unix Makefiles"),
      t("CodeLite - Ninja"),
      t("CodeLite - Unix Makefiles"),
      t("Eclipse CDT4 - Ninja"),
      t("Eclipse CDT4 - Unix Makefiles"),
      t("Kate - Ninja"),
      t("Kate - Unix Makefiles"),
      t("Sublime Text 2 - Ninja"),
      t("Sublime Text 2 - Unix Makefiles"),
    }
    ls.add_snippets("json", {
      s(
        "cmake-preset",
        fmt(
          [[
          {{
            "version": {},
            "cmakeMinimumRequired": {{
              "major": {},
              "minor": {},
              "patch": {}
            }},
            "configurePresets": [],
            "buildPresets": [],
            "testPresets": []
          }}
        ]],
          {
            i(1, "3"),
            i(2, "3"),
            i(3, "21"),
            i(4, "3"),
          }
        )
      ),
      s(
        "cmake-config-preset",
        fmt(
          [[
          {{
            "name": "{}",
            "displayName": "{}",
            "description": "{}",
            "generator": "{}",
            "toolchainFile": "{}",
            "binaryDir": "{}",
            "cacheVariables": {{}},
            "environment": {{}}
          }}
        ]],
          {
            i(1, "name"),
            i(2, "Display Name"),
            i(3, "Description for this preset"),
            c(4, cmake_generators),
            i(5, "path/to/toolchain"),
            i(6, "${sourceDir}/cmake-build-${presetName}"),
          }
        )
      ),
      s(
        "cmake-build-preset",
        fmt(
          [[
          {{
            "name": "{}",
            "displayName": "{}",
            "description": "{}",
            "environment": {{}},
            "configurePreset": "{}",
            "targets": []
          }}
        ]],
          {
            i(1, "name"),
            i(2, "Display Name"),
            i(3, "Description for this preset"),
            i(4, "configureName"),
          }
        )
      ),
    })

    ls.add_snippets("c", {
      s(
        "cppguard",
        fmt(
          [[
          #ifdef __cplusplus
          extern "C" {{
          #endif
          {}
          #ifdef __cplusplus
          }}
          #endif
          ]],
          { i(0) }
        )
      ),
    })

    ls.add_snippets("cpp", {
      s(
        "virspec",
        fmt(
          [=[
          {name}() = default;

          {name}({name} const&)                     = {copy};
          auto operator=({name} const&) -> {name} & = {copy};

          {name}({name} &&)                     = {move};
          auto operator=({name} &&) -> {name} & = {move};

          virtual ~{name}() noexcept = default;

          ]=],
          {
            name = i(1),
            copy = i(2, "delete"),
            move = i(3, "delete"),
          }
        )
      ),
      s(
        "errdecl",
        fmt(
          [=[
          enum class {error} : int {{
            no_error = 0,
            {members}
          }};
          [[nodiscard]] auto make_error_code({error} error) noexcept -> std::error_code;
          namespace detail {{
          struct {error}Category : std::error_category {{
            [[nodiscard]] auto name() const noexcept -> char const * override;
            [[nodiscard]] auto message(int error) const -> std::string override; 
          }};
          [[nodiscard]] auto get_{name}_category() -> {error}Category const &;
          }}

          template <>
          struct std::is_error_code_enum<{error}> : std::true_type {{}};
          ]=],
          {
            error = i(1),
            members = i(2),
            name = l(snake_case(l._1), 1),
          }
        )
      ),
      s(
        "errdefn",
        fmt(
          [=[
          auto make_error_code({error} error) noexcept -> std::error_code {{
            return std::error_code{{
              static_cast<int>(error),
              detail::get_{name}_category(),
            }};
          }}
          namespace detail {{
          auto {error}Category::name() const noexcept -> char const * {{
            return "{error}";
          }}
          auto {error}Category::message(int error) const -> std::string {{
            switch (static_cast<{error}>(error)) {{
            case {error}::no_error: break;
            {messages}
            }}
            return "Unrecognized error";
          }}
          auto get_{name}_category() -> {error}Category const & {{
            static auto category = {error}Category{{}};
            return category;
          }}
          }}
          ]=],
          {
            messages = i(0),
            error = i(1),
            name = l(snake_case(l._1), 1),
          }
        )
      ),
      s(
        "header",
        fmt(
          [[
          #pragma once

          namespace {}{{{}}}
        ]],
          {
            i(1),
            i(0),
          }
        )
      ),
      s(
        "unique-resource-class",
        fmt(
          [[
          class {res} {{
          public:
            {res}({res} const &) = delete;
            auto operator=({res} const &) -> {res} & = delete;

            {res}({res} &&other) noexcept;
            auto operator=({res} &&other) noexcept -> {res} &;

            ~{res}() noexcept;
          private:
            explicit {res}({handle_type} {handle}) noexcept;
            auto destroy() noexcept -> void;

            {handle_type} m_{handle};
          }};
        ]],
          {
            res = i(1, "ResourceType"), -- class name
            handle_type = i(2, "handle_t"),
            handle = i(3, "handle"),
          }
        )
      ),
      s(
        "unique-resource-functions",
        fmt(
          [[
          {res}::{res}({handle_type} handle) noexcept : m_{handle}{{handle}} {{}}

          {res}::{res}({res} &&other) noexcept : m_{handle}{{other.m_{handle}}} {{
            other.m_{handle} = {null};
          }}
          auto {res}::operator=({res} &&other) noexcept -> {res} & {{
            destroy();

            m_{handle}       = other.m_{handle};
            other.m_{handle} = {null};

            return *this;
          }}

          {res}::~{res}() noexcept {{
            destroy();
          }}
          auto {res}::destroy() noexcept -> void {{
            if (m_{handle} == {null}) {{
              return ;
            }}

            {destructor}(m_{handle});
            m_{handle} = {null};
          }}
        ]],
          {
            res = i(1, "ResourceType"),
            handle_type = i(2, "handle_type"),
            handle = i(3, "handle"),
            null = i(4, "uninitialized_value"),
            destructor = i(5, "destruct_function"),
          }
        )
      ),
      s(
        "msgpack-adaptor-namespace",
        fmt(
          [[
        namespace msgpack::inline MSGPACK_DEFAULT_API_NS::adaptor {{
        {}
        }}
        ]],
          {
            i(0),
          }
        )
      ),
      s(
        "msgpack-struct",
        fmt(
          [[
            /* NOLINTBEGIN(*union-access, *pointer-arithmetic) */
            template <{template_params}>
            struct as<{type}> {{
              auto operator()(msgpack::object const &object) const -> {type} {{}}
            }};

            template <{template_params}>
            struct convert<{type}> {{
              auto operator()(msgpack::object const &object, {type} &value) const -> msgpack::object const & {{
                value = object.as<{type}>();
                return object;
              }}
            }};

            template <{template_params}>
            struct pack<{type}> {{
              template <typename Stream>
              auto operator()(msgpack::packer<Stream> &packer, {type} const &value) const -> msgpack::packer<Stream> & {{}}
            }};

            template <{template_params}>
            struct object_with_zone<{type}> {{
              auto operator()(msgpack::object::with_zone &object, {type} const &value) const -> void {{}}
            }};
            /* NOLINTEND(*union-access, *pointer-arithmetic) */
          ]],
          { template_params = i(1, "Ts"), type = i(2, "StructType") }
        )
      ),
      s(
        "test-case",
        fmt(
          [[
          TEST_CASE("{name}"{}{tags}{}) {{{body}}}
          ]],
          {
            f(function(args) return string.len(args[1][1]) > 0 and [[, "]] or "" end, { 2 }),
            f(function(args) return string.len(args[1][1]) > 0 and [["]] or "" end, { 2 }),
            name = i(1, "Test case name"),
            tags = i(2),
            body = i(0),
          }
        )
      ),
      s(
        "section",
        fmt(
          [[
          SECTION("{name}") {{{body}}}
          ]],
          { name = i(1, "Section name"), body = i(0) }
        )
      ),
      s(
        "here",
        fmt(
          [[
          fmt::print("{{}}:{{}}{}\n", __FILE__, __LINE__{});
          (void)::fflush(::stdout);
          ]],
          { i(1), i(0) }
        )
      ),
      s(
        "ns",
        fmt(
          [[
          namespace {} {{
          {}
          }}
          ]],
          { i(1), i(0) }
        )
      ),
      s("nouse", t("[[maybe_unused]]")),
      s("nodc", t("[[nodiscard]]")),
      s(
        "print",
        fmt(
          [[
          fmt::print("{}\n"{});
          ]],
          { i(1), i(0) }
        )
      ),
      s(
        "eprint",
        fmt(
          [[
          fmt::print(stderr, "{}\n"{});
          ]],
          { i(1), i(0) }
        )
      ),
      s(
        "info-client-decl",
        fmt(
          [=[
          class {name}Info : public kz::Pollable {{
          public:
            {name}Info(zmq::context_t &context, neoworld::Endpoints const &endpoints);

            auto add(zmq::poller_t<> &poller) -> void final;
            [[nodiscard]] auto process(zmq::poller_event<> const &event) -> bool final;

            [[nodiscard]] auto {data}() const -> {type} const &;
            [[nodiscard]] auto pulse() const -> kz::Pulse;
            [[nodiscard]] auto synced() const -> bool;

            [[nodiscard]] auto timer() const -> kz::Timer const &;
            auto process_timer() -> bool;

            struct Signal {{
              tyfu::convert_t<{type}, kz::Emitter> {data}{{}};
              kz::Emitter<kz::Pulse> pulse{{}};
              kz::Emitter<bool> synced{{}};
            }} signal{{}};

          private:
            kz::LazyNotiSocket m_noti;
            kz::LifeSocket m_life;

            kz::Pulse m_pulse = kz::Pulse::down;
            bool m_synced     = false;

            {type} m_{data}{{}};
            kz::Timer m_timer{{}};

            auto poke() -> void;
            auto ping() -> void;

            auto process_noti(kz::NotiContent content) -> void;
            auto process_life() -> void;
          }};
          ]=],
          { name = i(1, "Name"), type = i(2, "Type"), data = i(3, "data") }
        )
      ),
      s(
        "info-client-def",
        fmt(
          [[
          {name}Info::{name}Info(zmq::context_t &context, neoworld::Endpoints const &endpoints)
              : m_noti{{context,
                      endpoints.{endpoint}.noti.c_str(),
                      endpoints.{endpoint}.ping.c_str()}}
              , m_life{{
                    context, endpoints.{endpoint}.life.c_str(), endpoints.{endpoint}.poke.c_str()}} {{
            using namespace std::chrono_literals;

            m_timer.set(1ms);
          }}

          auto {name}Info::add(zmq::poller_t<> &poller) -> void {{
            poller.add(m_noti.noti, zmq::event_flags::pollin);
            m_life.add(poller);
          }}
          auto {name}Info::process(zmq::poller_event<> const &event) -> bool {{
            using enum kz::NotiContent;

            if (auto const content = m_noti.process(event); content) {{
              process_noti(*content);
              return true;
            }}

            if (m_life.process(event)) {{
              process_life();
              return true;
            }}

            return false;
          }}
          auto {name}Info::poke() -> void {{
            kz::send(m_life.poke);
          }}
          auto {name}Info::ping() -> void {{
            kz::send(m_noti.ping);
          }}

          auto {name}Info::{data}() const -> {type} const & {{
            return m_{data};
          }}
          auto {name}Info::pulse() const -> kz::Pulse {{
            return m_pulse;
          }}
          auto {name}Info::synced() const -> bool {{
            return m_synced;
          }}
          auto {name}Info::process_noti(kz::NotiContent content) -> void {{
            try {{
              switch (content) {{
              case kz::NotiContent::noti:
                kz::ivisit(
                    [this]<usize index>(auto const &data, std::integral_constant<usize, index>) {{
                      using boost::pfr::get;

                      if (get<index>(m_{data}) == data) {{
                        return;
                      }}

                      get<index>(m_{data}) = data;
                      signal.{data}.publish<index>(data);
                    }},
                    kz::unpack(m_noti.message)->as<tyfu::convert_t<{type}, std::variant>>());
                break;
              case kz::NotiContent::ping:
                if (m_synced) {{
                  return;
                }}

                m_{data}  = kz::unpack(m_noti.message)->as<{type}>();
                m_synced = true;

                signal.synced.publish(m_synced);

                break;
              }}
            }} catch (std::exception const &e) {{
              spdlog::warn("{{}}: {{}} [{{}}]",
                          std::source_location::current(),
                          e.what(),
                          kz::HexDump{{m_noti.message}});
            }}
          }}
          auto {name}Info::process_life() -> void {{
            using namespace std::chrono_literals;

            try {{
              auto const new_pulse = kz::unpack(m_life.message)->as<kz::Pulse>();
              auto const old_pulse = std::exchange(m_pulse, new_pulse);
              if (old_pulse == m_pulse) {{
                return;
              }}

              auto const old_synced = m_synced;
              if (m_pulse == kz::Pulse::down) {{
                m_synced = false;
                m_timer.set(5s);
              }}

              signal.pulse.publish(m_pulse);
              signal.synced.publish(m_synced);
            }} catch (std::exception const &e) {{
              spdlog::warn("{{}}: {{}} [{{}}]",
                          std::source_location::current(),
                          e.what(),
                          kz::HexDump{{m_life.message}});
            }}
          }}
          auto {name}Info::timer() const -> kz::Timer const & {{
            return m_timer;
          }}
          auto {name}Info::process_timer() -> bool {{
            using namespace std::chrono_literals;

            if (not m_timer.process()) {{
              return false;
            }}
            if (m_pulse != kz::Pulse::up) {{
              poke();
              m_timer.set(5s);
            }} else if (not m_synced) {{
              ping();
              m_timer.set(50ms);
            }}

            return true;
          }}
          ]],
          {
            name = i(1, "Name"),
            endpoint = i(2, "endpoint"),
            type = i(3, "Type"),
            data = i(4, "data"),
          }
        )
      ),
    })

    ls.add_snippets("cpp", {
      s("nolint", fmt([[// NOLINT({})]], { i(1) })),
      s(
        "nolint-scope",
        fmt(
          [[
          // NOLINTBEGIN({lint})

          // NOLINTEND({lint})
          ]],
          { lint = i(1) }
        )
      ),
      s("nolint-line", fmt([[// NOLINTNEXTLINE({})]], { i(1) })),
      s(
        "format-off",
        fmt(
          [[
          // clang-format off{}
          // clang-format on
          ]],
          { i(0) }
        )
      ),
    })

    ls.add_snippets("cpp", {
      s(
        "interface",
        fmt(
          [[
            class {class} {{
            public:
              {class}() = default;

              {class}({class} const &)                     = {copy};
              auto operator=({class} const &) -> {class} & = {copy};

              {class}({class} &&) {noexcept}                     = {move};
              auto operator=({class} &&) {noexcept} -> {class} & = {move};

              virtual ~{class}() noexcept = default;
            }};
            ]],
          {
            class = i(1),
            copy = i(2, "default"),
            noexcept = i(3, "noexcept"),
            move = i(4, "default"),
          }
        )
      ),
      s(
        "no-copy",
        fmt(
          [[
          {class}({class} const &) = delete;
          auto operator=({class} const &) -> {class} & = delete;
          ]],
          { class = i(1) }
        )
      ),
      s(
        "no-move",
        fmt(
          [[
          {class}({class} &&) = delete;
          auto operator=({class} &&) -> {class} & = delete;
          ]],
          { class = i(1) }
        )
      ),
    })

    ls.add_snippets("cpp", {
      s(
        "lifetime",
        fmt(
          [[
          struct Lifetime {{
            Lifetime() {{
              fmt::print("Default constructor\n");
            }}

            Lifetime(Lifetime const &) {{
              fmt::print("Copy constructor\n");
            }}
            auto operator=(Lifetime const &) -> Lifetime & {{
              fmt::print("Copy assignment\n");
              return *this;
            }}

            Lifetime(Lifetime &&) noexcept {{
              fmt::print("Move constructor\n");
            }}
            auto operator=(Lifetime &&) -> Lifetime & {{
              fmt::print("Move assignment\n");
              return *this;
            }}

            ~Lifetime() noexcept {{
              fmt::print("Destructor\n");
            }}
          }};
          ]],
          {}
        )
      ),
    })

    -- Work related snippets
    ls.add_snippets("cpp", {
      s(
        "client-info-impl",
        fmt(
          [[
          {class}::{class}(zmq::context_t &context,
                           Endpoints const &endpoints)
              : m_noti_socket{{context, endpoints.{endpoint}.noti}} {{}}

          auto {class}::add(zmq::poller_t<> &poller) -> void {{
            poller.add(m_noti_socket.socket, zmq::event_flags::pollin);
          }}
          auto {class}::try_sync(zmq::context_t &context,
                                 Endpoints const &endpoints,
                                 kz::usize trials,
                                 std::chrono::steady_clock::duration wait)
              -> SyncResult {{
            if (not m_noti_socket.sync(context, endpoints.{endpoint}.ping.c_str(), trials, wait)) {{
              return SyncResult::gave_up;
            }}
            if (not m_noti_socket.message.more()) {{
              return SyncResult::missing_frame;
            }}

            (void)m_noti_socket.socket.recv(m_noti_socket.message, zmq::recv_flags::dontwait);

            m_state = unpack(m_noti_socket.message)->as<State>();

            return SyncResult::success;
          }}
          auto {class}::process(zmq::poller_event<> const &event) -> bool {{
            if (not m_noti_socket.process(event)) {{
              return false;
            }}

            try {{
              std::visit(
                [&]<typename T>(T data) {{
                  auto const old = std::get<T>(m_state);
                  std::get<T>(m_state) = data;
                  if constexpr (requires {{ process_data(old); }}) {{
                    process_data(old);
                  }}
                }},
                unpack(m_noti_socket.message)->as<Data>());
            }} catch (std::exception const &e) {{
              fmt::print(stderr, "{{}}\n", e.what());
            }}

            return true;
          }}
          ]],
          { class = i(1, "InfoClass"), endpoint = i(2, "endpoint") }
        )
      ),
      s(
        "client-info-def",
        fmt(
          [[
          class {class} : public ClientInfo {{
          public:
            static auto create(Version version, zmq::context_t &context, Endpoints const &endpoints)
                -> std::unique_ptr<{class}>;

            Emitter<{signal}> signal{{}};
          }};
          ]],
          {
            class = i(1),
            signal = i(2),
          }
        )
      ),
      s(
        "server-consumer-impl",
        fmt(
          [[
            auto {class}::add(zmq::poller_t<> &poller) -> void {{
              poller.add(m_ctrl_socket, zmq::event_flags::pollin);
            }}
            auto {class}::process(zmq::poller_event<> const &event) -> bool {{
              if (event.socket != m_ctrl_socket) {{
                return false;
              }}

              if (not m_ctrl_socket.recv(m_ctrl_message, zmq::recv_flags::dontwait)) {{
                throw WouldBlock{{}};
              }}

              if (m_ctrl_message.more()) {{
                consume_all(m_ctrl_socket);
              }}

              try {{
                std::visit([this](auto const &value) {{ {handle}(value); }},
                           neobot::unpack(m_ctrl_message)->as<{command}>());
              }} catch (std::exception const &e) {{
                fmt::print(stderr, "{{}}\n", e.what());
              }}

              return true;
            }}
            ]],
          {
            class = i(1),
            command = i(2),
            handle = i(3, "handle"),
          }
        )
      ),
    })

    ls.add_snippets("cpp", {
      s(
        "zmqhandle",
        fmt(
          [[
          auto message = zmq::message_t{{}};
          auto result  = {socket}.recv(message);

          while (not result.has_value()) {{
            result = {socket}.recv(message);
          }}
          if (message.more()) {{
            consume_all({socket});
          }}

          try {{
            {impl}
            return success({socket}, {buffer});
          }} catch (msgpack::type_error &) {{
            return bad_request({socket}, {buffer});
          }} catch (msgpack::insufficient_bytes &) {{
            return bad_request({socket}, {buffer});
          }}
          ]],
          {
            socket = i(1, "m_socket"),
            buffer = i(2, "m_buffer"),
            impl = i(0),
          }
        )
      ),
      s(
        "canopensim",
        fmt(
          [=[
          class {class} : lely::canopen::BasicSlave {{
          public:
            using BasicSlave::Reset;
            using BasicSlave::BasicSlave;

            [[nodiscard]] auto is_done() const -> bool {{
              return true;
            }}
          private:
            auto OnWrite(u16 index, u8 sub) noexcept -> void override {{
              (void)index;
              (void)sub;
            }}

            auto OnCommand(lely::canopen::NmtCommand command) noexcept -> void override {{
              using namespace neobot::literals;

              if (command != lely::canopen::NmtCommand::START) {{
                return;
              }}
            }}

          }};
          ]=],
          { class = i(1, "Sim") }
        )
      ),
      s(
        "operatest",
        fmt(
          [[
          TEST_CASE("{name}", "[operation]") {{
            using namespace neobot::literals;

            using boost::sml::logger;
            using boost::sml::process_queue;
            using boost::sml::X;
            using neobot::operation::Operation;
            using neobot::tests::operation::canopen_simulator;

            START_PROGRAM("CANOPEN_SERVER", "CANBUS");
            // /* NOLINTNEXTLINE(*mt-unsafe) */
            auto const *const bus_name = std::getenv("CANBUS");

            auto context = zmq::context_t{{}};
            auto poller  = neobot::Poller{{}};
            auto log     = neobot::sml::Logger{{}};

            auto operation =
                Operation<StateMachine, process_queue<std::queue>, logger<neobot::sml::Logger>>{{
                    context,
                    poller,
                    log,
                }};

            while (not operation.get_state_machine().is(X)) {{
              poller.process();
            }}
          }}
          ]],
          { name = i(1, "test name") }
        )
      ),
      s(
        "solcheck",
        fmt(
          [[
          template <typename Handler>
          auto sol_lua_check(sol::types<{type}>,
                             lua_State *L,
                             int index,
                             Handler &&handler,
                             sol::stack::record &tracking) -> bool {{
            auto object = sol::stack::get<sol::table>(L, lua_absindex(L, index));
            tracking.use(1);
            if (not sol::stack::check_usertype<{type}>(L, index)
                and object.get_type() != sol::type::table) {{
              handler(L,
                      index,
                      sol::type_of(L, index),
                      sol::type::userdata,
                      "expected a {type} or a table");
              return false;
            }}

            tracking.use(1);
            return true;
          }}
          template <typename Handler>
          auto sol_lua_check(sol::types<sol::nested<{type}>>,
                             lua_State *L,
                             int index,
                             Handler &&handler,
                             sol::stack::record &tracking) -> bool {{
            return sol_lua_check<Handler>(
              sol::types<{type}>{{}},
              L,
              index,
              std::forward<Handler>(handler),
              tracking
            );
          }}
          ]],
          { type = i(1, "CustomType") }
        )
      ),
      s(
        "soldeclget",
        fmt(
          [[
          auto sol_lua_get(sol::types<{type}>,
                           lua_State *L,
                           int index,
                           sol::stack::record &tracking) -> {type};
          auto sol_lua_get(sol::types<sol::nested<{type}>>,
                           lua_State *L,
                           int index,
                           sol::stack::record &tracking) -> {type} {{
            return sol_lua_get(sol::types<{type}>{{}}, L, index, tracking);
          }}
          ]],
          { type = i(1, "CustomType") }
        )
      ),
      s(
        "solget",
        fmt(
          [[
          auto sol_lua_get(sol::types<{type}>,
                           lua_State *L,
                           int index,
                           sol::stack::record &tracking) -> {type} {{
            if (sol::stack::check_usertype<{type}>(L, index)) {{
              return sol::stack::get_usertype<{type}>(L, index, tracking);
            }}

            auto result = {type}{{}};
            auto object = sol::stack::get<{native_type}>(L, lua_absindex(L, index));
            tracking.use(1);

            {}

            return result;
          }}
          ]],
          { i(0), type = i(1, "CustomType"), native_type = i(2, "sol::table") }
        )
      ),
      s(
        "solset",
        fmt(
          [[
          if ({object}["{key}"].get_type() != sol::type::nil) {{
            {result}.{key} = {object}["{key}"].get<{type}>();
          }}
          ]],
          { object = i(1, "object"), key = i(2, "key"), result = i(3, "result"), type = i(4, "type") }
        )
      ),
    })

    ls.add_snippets("sh", {
      s(
        "bash",
        fmt(
          [[
            #!/usr/bin/env bash

            set -euo pipefail

            #shellcheck disable=SC2034
            SCRIPT_DIR=$(cd "$(dirname "${{BASH_SOURCE[0]}}")" && pwd)
          ]],
          {}
        )
      ),
      s(
        "colors",
        fmt(
          [[
            black="$(tput setaf 0 || true)"
            red="$(tput setaf 1 || true)"
            green="$(tput setaf 2 || true)"
            brown="$(tput setaf 3 || true)"
            blue="$(tput setaf 4 || true)"
            purple="$(tput setaf 5 || true)"
            cyan="$(tput setaf 6 || true)"
            gray="$(tput setaf 7 || true)"

            black_bg="$(tput setab 0 || true)"
            red_bg="$(tput setab 1 || true)"
            green_bg="$(tput setab 2 || true)"
            brown_bg="$(tput setab 3 || true)"
            blue_bg="$(tput setab 4 || true)"
            purple_bg="$(tput setab 5 || true)"
            cyan_bg="$(tput setab 6 || true)"
            gray_bg="$(tput setab 7 || true)"

            bold="$(tput bold || true)"
            uline="$(tput smul || true)"
            blink="$(tput blink || true)"

            reset="$(tput sgr0 || true)"

            clr-primary() {{
              printf "%s%s%s" "$green$bold" "$*" "$reset"
            }}
            clr-warning() {{
              printf "%s%s%s" "$brown$bold" "$*" "$reset"
            }}
            clr-error() {{
              printf "%s%s%s" "$red$bold" "$*" "$reset"
            }}
          ]],
          {}
        )
      ),
      s(
        "paint",
        fmt(
          [[
            ${{{}}}{}${{reset}}{}
          ]],
          {
            i(1, "color"),
            i(2, "var"),
            i(0),
          }
        )
      ),
      s(
        "parse",
        fmt(
          [=[
            declare -a positional_args=()

            while [[ $# -gt 0 ]]; do
              case "$1" in
              {}
              *)
                positional_args+=("$1")
                shift 1
                ;;
              esac
            done
          ]=],
          {
            i(0),
          }
        )
      ),
      s(
        "opt",
        fmt(
          [=[
          -{short})
            {var}=$((${{{var}:-0}} + 1))
            shift 1
            ;;
          -{short}*)
            {var}=$((${{{var}:-0}} + 1))
            set -- "-${{1:2}}" "${{@:2}}"
            ;;
          ]=],
          {
            short = i(1, "s"),
            var = i(2, "var"),
          }
        )
      ),
      s(
        "l-arg",
        fmt(
          [=[
          --{long})
            {var}="$2"
            shift 2
            ;;
          --{long}=*)
            {var}="${{1#--{long}=}}"
            shift 1
            ;;
          ]=],
          {
            long = i(1, "long"),
            var = i(2, "var"),
          }
        )
      ),
      s(
        "sl-arg",
        fmt(
          [=[
          --{long}|-{short})
            {var}="$2"
            shift 2
            ;;
          --{long}=*)
            {var}="${{1#--{long}=}}"
            shift 1
            ;;
          -{short}=*)
            {var}="${{1#-{short}=}}"
            shift 1
            ;;
          -{short}*)
            {var}="${{1#-{short}}}"
            shift 1
            ;;
          ]=],
          {
            long = i(1, "long"),
            short = i(2, "s"),
            var = i(3, "var"),
          }
        )
      ),
      s(
        "join",
        fmt(
          [[
            join() {{
              local delimiter="$1"
              local first="$2"
              shift 2

              printf "%s" "$first" "${{@/#/$delimiter}}"
            }}
          ]],
          {}
        )
      ),
      s(
        "contain",
        fmt(
          [=[
            contain() {{
              declare -n array="$1"
              declare val="$2"

              for elem in "${{array[@]}}"; do
                if [[ "$elem" == "$val" ]]; then
                  return 0
                fi
              done

              return 1
            }}
          ]=],
          {}
        )
      ),
      s(
        "readconfig",
        fmt(
          [[
            read-config() {{
              local expected_keys="$1"
              local config_file="$2"
              while read -r line; do

                # shellcheck disable=SC2034
                local value="${{line#*=}}"
                local key="${{line%%=*}}"


                if contain "$expected_keys" "$key"; then
                  eval "declare -g $key=$value"
                else
                  echo >&2 "Unrecognized key: $key"
                fi
              done < "$config_file"
            }}
          ]],
          {}
        )
      ),
      s("nounused", {
        t({ [=[#shellcheck disable=SC2034]=] }),
      }),
      s(
        "trim",
        fmt(
          [[
            trim() {{
              perl -pe "s/^\s*(.*)\s*$/\1/"
            }}
          ]],
          {}
        )
      ),
    })

    ls.add_snippets("systemd", {
      s(
        "service",
        fmt(
          [[
            [Unit]
            Description={}
            Requires={}
            After={}

            [Service]
            Type={}
            ExecStart={}
            Restart={}

            [Install]
            WantedBy={}
          ]],
          {
            i(1),
            i(2),
            i(3),
            i(4),
            i(5),
            i(6),
            i(7, "multi-user.target"),
          }
        )
      ),
      s(
        "path",
        fmt(
          [[
            [Unit]
            Description={}

            [Path]
            PathChanged={}
            Unit={}

            [Install]
            WantedBy={}
            ]],
          {
            i(1),
            i(2),
            i(3),
            i(4, "multi-user.target"),
          }
        )
      ),
      s(
        "mount",
        fmt(
          [[
            [Unit]
            Description={}
            Requires={}
            After={}

            [Mount]
            What={}
            Where={}

            [Install]
            WantedBy={}
          ]],
          {
            i(1),
            i(2),
            i(3),
            i(4),
            i(5),
            i(6, "multi-user.target"),
          }
        )
      ),
      s(
        "timer",
        fmt(
          [[
        [Unit]
        Description={}

        [Timer]
        OnActiveSec=
        OnBootSec=
        OnStartupSec=
        OnUnitActiveSec=
        OnUnitInactiveSec=
        Unit={}

        [Install]
        WantedBy={}
        ]],
          { i(1), i(2), i(3, "multi-user.target") }
        )
      ),
    })

    ls.add_snippets("desktop", {
      s(
        "desktop",
        fmt(
          [[
        [Desktop Entry]
        Type={}
        Name={}
        Exec={}
        ]],
          { i(1, "Application"), i(2, "Application Name"), i(3) }
        )
      ),
    })

    ls.add_snippets("sshconfig", {
      s(
        "host",
        fmt(
          [[
            Host {}
            HostName {}
          ]],
          { i(1), i(2) }
        )
      ),
    })

    ls.add_snippets("toml", {
      s(
        "enum",
        fmt(
          [[
            [enums.{name}]
            integral = {type}
            [enums.{name}.values]
            {values}
          ]],
          { name = i(1), type = i(2), values = i(3) }
        )
      ),
    })

    ls.add_snippets("ledger", {
      s(
        "tranx",
        fmt(
          [[
          {date} * {name}
            {type}  {amount} {unit}
            {from}
          ]],
          {
            date = d(
              1,
              function()
                return sn(nil, {
                  i(1, tostring(os.date("%Y"))),
                  t("-"),
                  i(2, tostring(os.date("%m"))),
                  t("-"),
                  i(3, tostring(os.date("%d"))),
                })
              end
            ),
            name = i(2, "name"),
            type = i(3, "type"),
            amount = i(4, "0.00"),
            unit = i(5, "EUR"),
            from = i(6, "Liab:Nordea"),
          }
        )
      ),
    })

    ls.add_snippets("sql", {
      s(
        "datable",
        fmt(
          [[
          CREATE TABLE "{name}" (
              ebox_id INTEGER NOT NULL,
              time TIMESTAMPTZ NOT NULL,
              value {type} NOT NULL,
              FOREIGN KEY (ebox_id) REFERENCES "Ebox" (id)
          );
          SELECT create_hypertable('"{name}"', 'time');
          ALTER TABLE "{name}" SET (
              timescaledb.compress,
              timescaledb.compress_orderby = 'time DESC',
              timescaledb.compress_segmentby = 'ebox_id'
          );
          ]],
          {
            name = i(1, "TableName"),
            type = i(2, "DATATYPE"),
          }
        )
      ),
    })

    ls.add_snippets("zig", {
      s(
        "here",
        fmt(
          [[
          std.debug.print("{{s}}:{{}} ({{s}}){}", .{{ @src().file, @src().line, @src().fn_name }});
          ]],
          {
            i(0, "\\n"),
          }
        )
      ),
      s(
        "jmain",
        fmt(
          [[
          fn juicyMain(gpa: Allocator, io: Io) !void {{
              _ = &gpa;
              _ = &io;
          }}
          pub fn main() !void {{
              var allocator : std.heap.DebugAllocator(.{{}}) = .init;
              defer _ = allocator.deinit();
              const gpa = allocator.allocator();

              var runtime: std.Io.Threaded = .init(gpa, .{{}});
              defer runtime.deinit();

              try juicyMain(gpa, runtime.io());
          }}

          const std = @import("std");
          const Allocator = std.mem.Allocator;
          const Io = std.Io;
          const Clock = Io.Clock;
          ]],
          {}
        )
      ),
      s(
        "print",
        fmt(
          [[
          std.debug.print("{}", .{{{}}});
          ]],
          { i(1), i(0) }
        )
      ),
      s("meh", fmt([[_ = &{};]], { i(1) })),
      s(
        "lambda",
        fmt(
          [[
          struct {{ fn f({args}) {rtype} {{ {body} }} }}.f {close}
          ]],
          {
            args = i(1),
            rtype = i(2, "void"),
            body = i(4),
            close = i(3),
          }
        )
      ),
      s(
        "strongint",
        fmt(
          [[
          const {name} = enum({itype}) {{
            _,

            pub fn from(raw: {itype}) {name} {{
              return @enumFromInt(raw);
            }}
            pub fn back(self: {name}) {itype} {{
              return @intFromEnum(raw);
            }}
          }};
          ]],
          {
            name = i(1),
            itype = i(2),
          }
        )
      ),
      s("todo", fmt([[@panic({msg});]], { msg = i(1, [["todo"]]) })),
      s(
        "add-executable",
        fmt(
          [[
          const {name}_mod = b.createModule(.{{
              .root_source_file = b.path("{path}"),
              .target = {target},
              .optimize = {optimize},
          }});
          const {name}_exe = b.addExecutable(.{{
              .name = "{name}",
              .root_module = {name}_mod,
          }});
          const {name}_run = b.addRunArtifact({name}_exe);
          const {name}_step = b.step("{name}", "Run {name}");
          {name}_step.dependOn(&{name}_run.step);
          ]],
          {
            name = i(1),
            path = i(2),
            target = i(3, "target"),
            optimize = i(4, "optimize"),
          }
        )
      ),
      s(
        "rng",
        fmt(
          [[
          const seed: u64 = @intCast(Clock.boot.now({}).nanoseconds);
          var prng: std.Random.DefaultPrng = .init(seed);
          const random = prng.random();
          ]],
          { i(1, "init.io") }
        )
      ),
    })

    ls.add_snippets("python", {
      s(
        "stack trace",
        fmt(
          [[
          import traceback

          print(traceback.format_exc())
          ]],
          {}
        )
      ),
      s(
        "here",
        fmt(
          [[
          from inspect import currentframe, getframeinfo
          fi = getframeinfo(currentframe())  # type: ignore
          print(f"{{fi.filename}}:{{fi.lineno}}")
          ]],
          {}
        )
      ),
    })

    ls.add_snippets("just", {
      s(
        "bash",
        fmt(
          [[
          #!/usr/bin/env bash

          set -euo pipefail
          ]],
          {}
        )
      ),
    })

    ls.add_snippets("bitbake", {
      s(
        "recipe",
        fmt(
          [[
          SUMMARY = "{summary}"
          DESCRIPTION = "{description}"
          HOMEPAGE = "{homepage}"
          LICENSE = "{license}"
          LIC_FILES_CHKSUM = "file://{license_file};md5={md5}"

          SRC_URI = "{uri}"
          SRCREV = "{rev}"

          S = "${{WORKDIR}}/git"

          inherit cmake

          BBCLASSEXTEND = "native nativesdk"
          ]],
          {
            summary = i(1, "summary"),
            description = i(2, "description"),
            homepage = i(3, "homepage"),
            license = i(4, "license"),
            license_file = i(5, "license_file"),
            md5 = i(6, "md5"),
            uri = i(7, "uri"),
            rev = i(8, "rev"),
          }
        )
      ),
    })

    ls.add_snippets("markdown", {
      s(
        "nolint",
        fmt(
          [[
          <!-- markdownlint-disable {rule} -->
          {body}
          <!-- markdownlint-enable {rule} -->
          ]],
          {
            rule = i(1, "rule"),
            body = i(0),
          }
        )
      ),
    })
  end,
}
