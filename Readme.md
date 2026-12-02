# Webservor, A Bash and C++ based Webserver


### Basic Idea(past view)
- I plan on using netcat "nc" to read a port and then make request command to read what the client request and then send them that file
- until i am able to make my on ncat

### Developement
#### Devlog-01
Saw some videos from  
- Firship: [Bash in 100 Seconds](https://youtu.be/I4EWvMFj37g)
- Bread on Peguin(The Goat btw :3): [Writing your first shell script ](https://youtu.be/EUXD6xeEqRg)

- For the first version i simply piped a echo command which echoed the header text  and then i piped a cat command which shows the contents of the index.html file into the netcat command file which litens at the port 8080
```bash
(echo -e "HTTP/1.1 200 OK\\n";cat index.html)|nc -l 8080
```
- Also wrote basic index.html page, style.css file and a future 404 not found page in html

- Whoa that was easier than I thought though not really useful as it only does simple task of showing a html file which can be directly read
maybe i should next add support for reading a css file outside the index file maybe i can even add a support for all sorts of file handeling

#### Devlog-02
- Added a 404 page when user tries to look up a page which does not exist
- After a lot headache with bash syntax i finally made the generalized request handler work
if first check if its the index page or somthing else then i make a var file which store the location of the file which was requested by the header
- after which the file is checked, if its a vaild file location or not if yes display that file
if not show the 404 page
- in the next update i wish to add my own implementation of ncat in cpp

#### Devlog-03
- time to make my own ncat i thought how hard could it be i thought!
- saw some videos for the topic hmm i dont understand much, I THOUGHT! WELP ILL just read some documentation!! 
- wrote a basic cpp single file program and failed miserably so deleted everything out frustration!!!ughhhhhhh whyyyy!!!! is this sooo bonkers
- i achieved nearly nothing in this devlog :< just learned alot about sockets and stuff along with cpp libs though 
- wait ik i could decorate my home page and stuff maybe even more cuz it kinda sucks rn

#### Devlog-04
- today i truly complete this project!
- wrote a simple cpp program for the ncat replacement it WORKS!!!
- but it has lot of bugs and its a absolute nightmare when portforwarded
- whats seems to be the issue here??
- added more vairety for headers and stuff!! it works !! no errors! this is tooo good to be true!!! it works even when portforwarded!!! lessss gooooooo

# How run on your side
- clone the repo with git clone
- install ncat on ya system
- run the server.sh file with sh server.sh or ./server.sh
- remember if video doesnt load or there are not found errors then just restart the server again twice and reload from the network tab in dev tools idk why it hapens but it is a bug im tryin to fix maybe i could better fix it when i write my own ncat finally when i get how to do that 



