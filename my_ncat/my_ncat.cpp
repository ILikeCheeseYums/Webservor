#include <arpa/inet.h>
#include <csignal>
#include <cstdio>
#include <cstdlib>
#include <netinet/in.h>
#include <sys/socket.h>
#include <sys/wait.h>
#include <unistd.h>

//my ref mat https://osasazamegbe.medium.com/showing-building-an-http-server-from-scratch-in-c-2da7c0db6cb7
// and some other yt vids 

void exitWithError(const char* message) {
    perror(message);
    exit(1);
}

int main() {
    signal(SIGCHLD, SIG_IGN);

    int server_fd = socket(AF_INET, SOCK_STREAM, 0);
    if (server_fd < 0) {
        exitWithError("socket failed");
    }

    int opt = 1;
    if (setsockopt(server_fd, SOL_SOCKET, SO_REUSEADDR, &opt, sizeof(opt)) < 0) {
        exitWithError("setsockopt SO_REUSEADDR failed");
    }

    sockaddr_in addr{};
    addr.sin_family = AF_INET;
    addr.sin_addr.s_addr = INADDR_ANY;
    addr.sin_port = htons(8080);

    if (bind(server_fd, reinterpret_cast<sockaddr*>(&addr), sizeof(addr)) < 0) {
        exitWithError("bind failed");
    }

    if (listen(server_fd, 16) < 0) {
        exitWithError("listen failed");
    }

    while (true) {
        sockaddr_in client_addr{};
        socklen_t client_len = sizeof(client_addr);
        int client_fd = accept(server_fd, reinterpret_cast<sockaddr*>(&client_addr), &client_len);
        if (client_fd < 0) {
            perror("accept failed");
            continue;
        }

        pid_t pid = fork();
        if (pid < 0) {
            perror("fork failed");
            close(client_fd);
            continue;
        }

        if (pid == 0) {
            close(server_fd);

            if (dup2(client_fd, STDIN_FILENO) < 0 || dup2(client_fd, STDOUT_FILENO) < 0) {
                perror("dup2 failed");
                _exit(1);
            }
            close(client_fd);

            execl("/usr/bin/env", "env", "bash", "-c", "handel_request", nullptr);
            perror("execl failed");
            _exit(1);
        }

        close(client_fd);
    }

    close(server_fd);
    return 0;
}