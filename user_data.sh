#I used AI to generate this script because i was horsing around and wanted to see what it could do.
#!/bin/bash
#Use this for your user data (script from top to bottom)
#install httpd (Linux 2 version)
yum update -y
yum install -y httpd
systemctl start httpd
systemctl enable httpd
#Get the IMDSv2 token
TOKEN=$(curl -X PUT "http://169.254.169.254/latest/api/token" -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")
#Background the curl requests
curl -H "X-aws-ec2-metadata-token: $TOKEN" -s http://169.254.169.254/latest/meta-data/local-ipv4 &> /tmp/local_ipv4 &
curl -H "X-aws-ec2-metadata-token: $TOKEN" -s http://169.254.169.254/latest/meta-data/placement/availability-zone &> /tmp/az &
curl -H "X-aws-ec2-metadata-token: $TOKEN" -s http://169.254.169.254/latest/meta-data/network/interfaces/macs/ &> /tmp/macid &
wait
macid=$(cat /tmp/macid)
local_ipv4=$(cat /tmp/local_ipv4)
az=$(cat /tmp/az)
vpc=$(curl -H "X-aws-ec2-metadata-token: $TOKEN" -s http://169.254.169.254/latest/meta-data/network/interfaces/macs/${macid}/vpc-id)
cat <<'HTMLEOF' > /var/www/html/index.html
<!DOCTYPE html>
<html lang="en" class="h-100">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>Details for EC2 instance</title>
<link href="https://fonts.googleapis.com/css2?family=Rajdhani:wght@400;600;700&family=Orbitron:wght@700&display=swap" rel="stylesheet">
<style>
*{margin:0;padding:0;box-sizing:border-box}
:root{--p:#6b21a8;--pk:#db2777;--d:#0a0a0f;--g:#fbbf24;--b:#3b82f6}
html,body{height:100%}
body{font-family:'Rajdhani',sans-serif;background:var(--d);color:#fff;min-height:100vh;overflow-x:hidden;position:relative}
.bg{position:fixed;top:0;left:0;width:100%;height:100%;z-index:-1}
.bg::before{content:'';position:absolute;top:0;left:0;width:100%;height:100%;background:url('https://a.storyblok.com/f/178900/1920x1080/8b326a1a5e/shibuyadestroyed.jpg/m/filters:quality(95)format(webp)') center/cover no-repeat;filter:brightness(0.4) saturate(1.2)}
.bg::after{content:'';position:absolute;top:0;left:0;width:100%;height:100%;background:linear-gradient(135deg,rgba(107,33,168,0.3) 0%,rgba(10,10,15,0.7) 50%,rgba(219,39,119,0.2) 100%)}
.lo{position:fixed;top:0;left:0;width:100%;height:100%;pointer-events:none;z-index:1;animation:lt 8s infinite}
@keyframes lt{0%,89%,91%,93%,100%{opacity:0}90%,92%{opacity:1;background:radial-gradient(ellipse at 50% 30%,rgba(255,255,255,0.3) 0%,transparent 70%)}}
.mc{position:relative;z-index:2;padding:2rem;min-height:100vh;display:flex;flex-direction:column;align-items:center}
h1{font-family:'Orbitron',monospace;font-size:clamp(1.5rem,4vw,2.5rem);text-align:center;margin:1rem 0;text-shadow:0 0 10px var(--p),0 0 20px var(--p),0 0 40px var(--pk);animation:fs 1s ease-out forwards;opacity:0;transform:translateY(30px)}
h1:first-of-type{animation-delay:.2s}
h1:nth-of-type(2){animation-delay:.5s;font-style:italic;color:var(--g);text-shadow:0 0 10px var(--g),0 0 20px var(--pk)}
@keyframes fs{to{opacity:1;transform:translateY(0)}}
.et{font-size:clamp(2rem,6vw,4rem);font-weight:700;background:linear-gradient(90deg,var(--p),var(--pk),var(--b));background-size:200% 200%;-webkit-background-clip:text;-webkit-text-fill-color:transparent;background-clip:text;animation:gs 3s ease infinite,fs 1s ease-out forwards;animation-delay:.8s;opacity:0;margin:2rem 0;text-align:center}
@keyframes gs{0%,100%{background-position:0% 50%}50%{background-position:100% 50%}}
.gc{position:relative;margin:2rem 0;animation:fs 1s ease-out forwards;animation-delay:1.1s;opacity:0;cursor:pointer}
.gf{border:3px solid transparent;border-image:linear-gradient(45deg,var(--p),var(--pk),var(--g)) 1;border-radius:8px;overflow:hidden;box-shadow:0 0 20px rgba(107,33,168,0.5),0 0 40px rgba(219,39,119,0.3),inset 0 0 20px rgba(0,0,0,0.5);transition:all .4s cubic-bezier(.25,.46,.45,.94)}
.gc:hover .gf{transform:scale(1.05);box-shadow:0 0 40px rgba(107,33,168,0.8),0 0 80px rgba(219,39,119,0.5),0 0 120px rgba(251,191,36,0.3)}
.gf img{display:block;max-width:100%;width:min(600px,90vw);height:auto}
.gl{position:absolute;bottom:-30px;left:50%;transform:translateX(-50%);font-size:.9rem;color:var(--g);text-transform:uppercase;letter-spacing:3px;opacity:0;transition:opacity .3s ease}
.gc:hover .gl{opacity:1}
.vl{display:inline-flex;align-items:center;gap:12px;margin:3rem 0;padding:1rem 2.5rem;font-family:'Rajdhani',sans-serif;font-size:1.2rem;font-weight:600;text-decoration:none;color:#fff;background:linear-gradient(135deg,var(--p),var(--pk));border:none;border-radius:50px;cursor:pointer;position:relative;overflow:hidden;animation:fs 1s ease-out forwards,pl 2s ease-in-out infinite;animation-delay:1.4s,2.4s;opacity:0;transition:transform .3s ease}
.vl::before{content:'';position:absolute;top:0;left:-100%;width:100%;height:100%;background:linear-gradient(90deg,transparent,rgba(255,255,255,0.3),transparent);transition:left .5s ease}
.vl:hover::before{left:100%}
.vl:hover{transform:scale(1.05)}
@keyframes pl{0%,100%{box-shadow:0 0 20px rgba(107,33,168,0.5)}50%{box-shadow:0 0 40px rgba(219,39,119,0.8),0 0 60px rgba(107,33,168,0.5)}}
.pi{width:24px;height:24px;border:2px solid #fff;border-radius:50%;display:flex;align-items:center;justify-content:center}
.pi::after{content:'';width:0;height:0;border-left:8px solid #fff;border-top:5px solid transparent;border-bottom:5px solid transparent;margin-left:3px}
.ic{background:rgba(10,10,15,0.8);backdrop-filter:blur(10px);border:1px solid rgba(107,33,168,0.3);border-radius:12px;padding:2rem;margin:2rem 0;width:min(600px,90vw);animation:fs 1s ease-out forwards;animation-delay:1.7s;opacity:0}
.ic p{margin:.8rem 0;font-size:1.1rem;display:flex;flex-wrap:wrap;gap:8px}
.ic b{color:var(--pk)}
.pt{position:fixed;top:0;left:0;width:100%;height:100%;pointer-events:none;z-index:0;overflow:hidden}
.p{position:absolute;width:4px;height:4px;background:var(--p);border-radius:50%;animation:fl 15s infinite linear;opacity:.6}
.p:nth-child(2n){background:var(--pk);animation-duration:20s}
.p:nth-child(3n){background:var(--g);animation-duration:25s}
.p:nth-child(1){left:10%;animation-delay:0s}
.p:nth-child(2){left:20%;animation-delay:2s}
.p:nth-child(3){left:30%;animation-delay:4s}
.p:nth-child(4){left:40%;animation-delay:1s}
.p:nth-child(5){left:50%;animation-delay:3s}
.p:nth-child(6){left:60%;animation-delay:5s}
.p:nth-child(7){left:70%;animation-delay:2s}
.p:nth-child(8){left:80%;animation-delay:4s}
@keyframes fl{0%{transform:translateY(100vh) rotate(0deg);opacity:0}10%{opacity:.6}90%{opacity:.6}100%{transform:translateY(-100vh) rotate(720deg);opacity:0}}
@media(max-width:768px){.mc{padding:1rem}h1{font-size:1.2rem}.et{font-size:1.8rem}.vl{padding:.8rem 1.5rem;font-size:1rem}.ic{padding:1.5rem}}
</style>
</head>
<body>
<div class="bg"></div>
<div class="lo"></div>
<div class="pt"><div class="p"></div><div class="p"></div><div class="p"></div><div class="p"></div><div class="p"></div><div class="p"></div><div class="p"></div><div class="p"></div></div>
<div class="mc">
<h1>Fukuma Mizushi Instance Details</h1>
<h1>"Targets of my flaming arrow, with screams of agony so divine" - Sukuna</h1>
<div class="et">⚡ THUNDERCLAP ⚡</div>
<div class="gc"><div class="gf"><img src="https://media1.tenor.com/m/TOEBPS4hXA8AAAAC/sukuna-mahoraga.gif" alt="Sukuna vs Mahoraga"></div><span class="gl">Sukuna vs Mahoraga</span></div>
<a href="https://www.facebook.com/share/v/1C4dFPgzhV/" target="_blank" rel="noopener noreferrer" class="vl"><span class="pi"></span>Watch Thunderclap on Facebook</a>
<div class="ic">
<div>
HTMLEOF
echo "<p><b>Instance Name:</b> $(hostname -f)</p>" >> /var/www/html/index.html
echo "<p><b>Instance Private Ip Address:</b> ${local_ipv4}</p>" >> /var/www/html/index.html
echo "<p><b>Availability Zone:</b> ${az}</p>" >> /var/www/html/index.html
echo "<p><b>Virtual Private Cloud (VPC):</b> ${vpc}</p>" >> /var/www/html/index.html
cat <<'HTMLEOF2' >> /var/www/html/index.html
</div>
</div>
</div>
</body>
</html>
HTMLEOF2
rm -f /tmp/local_ipv4 /tmp/az /tmp/macid