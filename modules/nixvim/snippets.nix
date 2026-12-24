{ 
    programs.nixvim = {
	extraConfigLua = ''
	    local ls = require("luasnip")
	    local s = ls.snippet
	    local i = ls.insert_node
	    local fmt = require("luasnip.extras.fmt").fmt

	    ls.add_snippets("tex", {

	    s("itemize",
	    fmt(
	    [[
	    \begin{{itemize}}
	    \item {}
	    \end{{itemize}}
	    ]],
	    {
	    i(1),
	    }
	    )
	    ),

	    s("enumerate",
	    fmt(
	    [[
	    \begin{{enumerate}}
	    \item {}
	    \end{{enumerate}}
	    ]],
	    {
	    i(1),
	    }
	    )
	    ),

	    s("onecolframe",
	    fmt(
	    [[
	    \onecolframe
	    {{{}}}
	    {{
	    {}
	    }} 
	    ]],
	    {
	    i(1),
	    i(2),
	    }
	    )
	    ),

	    s("twocolframe",
	    fmt(
	    [[
	    \twocolframe
	    {{{}}}
	    {{
	    {}
	    }}
	    {{
	    {}
	    }}
	    ]],
	    {
	    i(1),
	    i(2),
	    i(3),
	    }
	    )
	    ),
	    })
	    '';
    };
}
