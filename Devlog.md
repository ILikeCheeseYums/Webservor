# Devlog of the entire project
Here i write the the changes i have made to the project on each coding session

### Devlog-01
Saw some videos from  
- Firship: [Bash in 100 Seconds](https://youtu.be/I4EWvMFj37g)
- Bread on Peguin: [Writing your first shell script ](https://youtu.be/EUXD6xeEqRg)

- For the first version i simply piped a echo command which echoed the header text  and then i piped a cat command which shows the contents of the the index.html file into the netcat command file which litens at the port 8080
```bash
(echo -e "HTTP/1.1 200 OK\\n";cat index.html)|nc -l 8080
```
- Also wrote basic index.html page, style.css file and a future 404 not found page in html

- Whoa that was easier than I thought though not really useful as it only does simple task of showing a html file which can be directly read
maybe i should next add support for reading a css file outside the index file maybe i can even add a support for all sorts of file handeling

### Devlog-02
- Added a 404 page when user tries to look up a page which does not exist
- After a lot headache with bash syntax i finally made the genralised request handeler work
if first check if its the index page or somthing else then i make a var file which store the location of the file which was requested by the header
- after which the file is checked, if its a vaild file location or not if yes display that file
if not show the 404 page