function cleanpaste
  # Take clipboard contents and remove aspects of my terminal prompt
  pbpaste | sed -e 's/^.*❱❱❱/\$/' | sed -e 's/ *❰.*$//' | pbcopy
end
