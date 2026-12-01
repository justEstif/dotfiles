function chief-pi --description "Open a chief-of-staff pi agent in a new Herdr tab (identity baked into system prompt)"
    set -l name "chief-"(date +%H%M)
    set -l argv_json '["pi","--append-system-prompt","/home/estifanos/.config/herdr-core/templates/chief-of-staff.md"]'
    if test (count $argv) -ge 1
        herdr-app do tab.new --name $name --folder (pwd) --argv $argv_json --task "$argv"
    else
        herdr-app do tab.new --name $name --folder (pwd) --argv $argv_json
    end
end
