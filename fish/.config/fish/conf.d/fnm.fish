export PATH="/opt/homebrew/sbin:/opt/homebrew/bin:$PATH"
# fnm
if [ -d "$FNM_PATH" ]
  fnm env | source
end

fnm env --use-on-cd --shell fish | source

