#!/bin/bash
echo "===Website Health Monitoring System==="
echo ""
website=("$1" "$2" "$3")
for i in "${website[@]}"; do
 echo ""
 echo "checking $i"
 if ping -c 1 -w 1 "$i" &> /dev/null; then
  status=$(curl -s -o /dev/null -w "%{http_code}" "$i")
  if [ "$status"  -eq 200 ]; then
   port=$(nmap -p 80,443 "$i" | grep "open" | cut -d/ -f1)
   if [ "$port" != " " ]; then
    echo "open ports: $port"
   else
    echo "No ports are open"
   fi
  elif [ "$status" -eq 301 ] ||[ "$status" -eq 302 ]; then
   echo "$i  website is redirects"
  else
   echo "HTTP error code"
  fi
 else
  echo "Host is down"
 fi
done
echo""
echo "Websites Monitoring is completed.."

