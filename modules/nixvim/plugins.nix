{ pkgs, config, ... }:

{
    programs.nixvim = {

	lsp = {
	    servers = {
		nixd.enable = true;
		texlab.enable = true;
	    };
	};

	plugins = {

	    typst-vim = {
		enable = true;
		settings = {
		    pdf_viewer = "zathura";
		};
	    };

	    vimtex = {
		enable = true;
		package = pkgs.vimPlugins.vimtex;
		texlivePackage = pkgs.texliveFull;
		settings = {
		    view_method = "zathura_simple";
		    compiler = "latexmk";
		    complete_enabled = 1;
		    quickfix_open_on_warning = 0;
		    quickfix_ignore_filters = [
		    "Underfull"
		    "Overfull"
		    "You have requested"
		    ];
		};
	    };

	    treesitter = {
		enable = true;
		highlight.enable = true;
		indent.enable = true;
		nixGrammars = true;
		grammarPackages = with config.programs.nixvim.plugins.treesitter.package.builtGrammars; [
		    nix
		    typst
		];
	    };

	    lspconfig = {
		enable = true;
		autoLoad = true;
	    };
		
	    lexima = {
		enable = true;
		settings = {
		    enable_basic_rules = 1;
		};
	    };

	    airline = {
		enable = true;
	    };
	    
	    telescope = {
		enable = true;
	    };
	};
    };
}
