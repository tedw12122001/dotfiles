{...}: 

{
    imports = [
	./snippets.nix
	./plugins.nix
	./cmp.nix
    ];
    programs.nixvim = {
	enable = true;
	keymaps = [
	    {
		mode = "n";
		key = "<C-/>"; 
		action = "<cmd>Telescope find_files<CR>";
	    }
	];
	opts = {
	    number = true;
	    relativenumber = true;
	    shiftwidth = 4;
	    breakindent = true;
	    clipboard = "unnamedplus";
	    spell = true;
	    spelllang = ["en_gb"];
	};
	extraConfigVim = ''
	    call lexima#add_rule({
	    \ 'char': '{',
	    \ 'input': '{};<Left><Left>',
	    \ 'filetype': 'nix'
	    \ })
	    '';

	autoCmd = [
	    {
		event = "FileType";
		pattern = [ "tex" "typst" ];
		command = "setlocal textwidth=69";
	    }
	    {
		event = "FileType";
		pattern = [ "tex" "typst" ];
		command = "setlocal scrolloff=999";
	    }
	    {
		event = "BufEnter";
		command = "set signcolumn=yes";	
	    }
	];
    };
}
