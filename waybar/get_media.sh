media=$(playerctl metadata -f "{{artist}} - {{title}}")
player_status=$(playerctl status)

player_status_spotify=$(nc -W 1 -U /run/user/1000/ncspot/ncspot.sock | jq '.mode.Playing.secs_since_epoch')

if [[ $player_status = "Playing" ]]
then
    song_status=''
    echo "{\"class\": \"playing\", \"text\": \"$song_status $media\"}"
  elif [[ $player_status = "Paused" ]]
then
    song_status=''
    echo "{\"class\": \"paused\", \"text\": \"$song_status $media\"}"
else
    song_status=''
fi
