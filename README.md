# Oh-My-Zsh Custom Themes

This directory is intended for your custom Oh-My-Zsh themes.

## Included Themes

### copied-duru.zsh-theme
- **Inspired by**: The "Sexy" and "Duru" themes from oh-my-bash
- **Features:**
  - Custom colors for improved prompt visibility
  - Git branch and Python virtual environment status in the prompt
  - Prompt format optimized for clarity and contextual info (user, host, path, time, git branch, venv)
  - Compatible with terminals supporting 256 colors

### example.zsh-theme
- Minimal example demonstrating basic prompt customization

---

## Usage
1. Place this folder or individual `.zsh-theme` files inside your `~/.oh-my-zsh/custom/themes` directory.
2. In your `~/.zshrc`, set the `ZSH_THEME` variable to the file name (without `.zsh-theme`). For example:
   ```sh
   ZSH_THEME="copied-duru"
   ```
3. Reload your terminal or run `source ~/.zshrc` to see the new theme.

## References
- [Oh My Zsh documentation](https://github.com/ohmyzsh/ohmyzsh/wiki/Themes)
- [oh-my-bash themes inspiration](https://github.com/ohmybash/oh-my-bash)

## License
Feel free to edit and use these themes for personal or educational use.
