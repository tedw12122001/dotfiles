{ ... }:

{
    programs.nixvim.keymaps = [
	{
	    mode = "i";
	    key = ''\itemize'';
	    action = ''\begin{itemize}<CR>\item<CR><BS><BS>\end{itemize}<up>'';
	}

    ];
}
