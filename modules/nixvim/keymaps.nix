{ ... }:

{
    programs.nixvim = {
	keymaps = [
	    {
		mode = "i";
		key = ''\itemize'';
		action = ''\begin{itemize}<CR>\item<CR><BS><BS>\end{itemize}<up><SPACE>'';
	    }
	    {
		mode = "i";
		key = ''\enumerate'';
		action = ''\begin{enumerate}<CR>\item<CR><BS><BS>\end{enumerate}<up><SPACE>'';
	    }
	    {
		mode = "i";
		key = ''\onecolframe'';
		action = ''\onecolframe<CR>{}<CR>{<CR><CR>}<up><up><up>'';
	    }
	    {
		mode = "i";
		key = ''\twocolframe'';
		action = ''\twocolframe<CR>{}<CR>{<CR><CR>}<CR>{<CR><CR>}<up><up><up><up><up><up>'';
	    }
	    {
		mode = "i";
		key = ''\blue'';
		action = ''\color{blue}<SPACE>\color{black}<Esc><S-B><I>'';
	    }
	    {
		mode = "n";
		key = "<C-/>"; 
		action = "<cmd>Telescope find_files<CR>";
	    }
	];
    };
}
