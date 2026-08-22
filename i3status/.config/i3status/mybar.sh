# Send the header so that i3bar knows we want to use JSON:
echo '{ "version": 1, "click_events":true  }'

# Begin the endless array.
echo '['

# We send an empty first array of blocks to make the loop simpler:
echo '[]'

# Now send blocks with information forever:
(while :;
do
  echo ",[{\"name\":\"id_time\",\"background\":\"#546E7A\",\"full_text\":\"$(date)\"}]"
  sleep 1
done) &

#listen for STDIN Events

while read line;
do

#DATE clicked
 if [[ $line == *"name"*"id_time"* ]]; then
	kitty -e /home/krp/.config/i3status/click_time.sh &
 fi
done
