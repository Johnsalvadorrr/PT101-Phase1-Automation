FROM alpine:latest
WORKDIR /app/sys_monitor
COPY ./scripts /app/sys_monitor/scripts
RUN apk add --no-cache bash iputils iproute2 procps && \
    chmod +x /app/sys_monitor/scripts/sys_admin.sh
CMD ["/bin/bash", "/app/sys_monitor/scripts/sys_admin.sh"]
```[cite: 16]

---

### Step 2: Run Docker on the Laptop & Take 2 Screenshots (JL)
Once you finish Step 1, send JL this exact message so he can run it on his laptop:

> **Message for JL:**
> 1. Download and open **Docker Desktop** on your laptop (wait until it says "Engine running").
> 2. Go to our GitHub repo (`[https://github.com/Johnsalvadorrr/PT101-Phase1-Automation](https://github.com/Johnsalvadorrr/PT101-Phase1-Automation)`), click the green **Code** button $\rightarrow$ **Download ZIP**, and extract the folder.
> 3. Open that extracted folder, right-click inside it, and select **Open in Terminal**.
> 4. Type this command and press Enter:
>    `docker build -t platform-admin-env:v1.0 .`
> 5. Once it finishes building, type this command and press Enter:
>    `docker run -it --name platform_container platform-admin-env:v1.0`
> 6. **Take 2 clean screenshots** and send them to the group chat:
>    - **Screenshot 1:** The terminal showing the `docker build` finishing + the Alpine OS main menu running.
>    - **Screenshot 2:** Press `2` in the menu and screenshot the `ps -ef` process list output.[cite: 16, 19]

---

### Step 3: Paste the Technical Manual into Google Docs (Caitlyn)
While JL does Step 2, Caitlyn should open a blank **Google Doc** and paste this complete Phase 2 Technical Manual (everything required by your professor's rubric is already written below):

> **PT 101 - Platform Technologies: Phase 2 Final Deliverable**
> **Project Title:** Automated Platform Administration & Custom Environment Architecture
> **Target Platform:** Containerized Student Computer Utility (Alpine Linux OS)
> **Group Members:** Caitlyn Farrah Rodriguez, John Salvador Tugade, John Lowel Valdehueza
> **GitHub Repository:** [https://github.com/Johnsalvadorrr/PT101-Phase1-Automation](https://github.com/Johnsalvadorrr/PT101-Phase1-Automation)
>
> **1. System Architecture Overview**
> To modernize our Phase 1 Windows CLI toolkit (`sys_admin.bat`) for scalable deployment, the diagnostic environment was ported to Linux Bash (`sys_admin.sh`) and packaged inside a lightweight **Alpine Linux Docker Container** (`alpine:latest`).
> - **Host Layer:** Physical workstation hardware running the Host OS and Docker Engine.
> - **Container Runtime Layer:** Isolated Alpine Linux user-space container mounted at `/app/sys_monitor`.
> - **Application & I/O Layer:** Executes `sys_admin.sh` with installed diagnostic utilities (`bash`, `iputils`, `iproute2`, `procps`) and persistent file logging under `/app/sys_monitor/logs/student_diag.log`.
>
> **2. Deployment & Configuration Specifications**
> - **Base Image:** `alpine:latest` (~5 MB footprint) chosen for minimal resource overhead and fast boot times.
> - **Package Dependencies:** Installed via `apk add --no-cache bash iputils iproute2 procps` to support network interface inspection (`ip addr`), ICMP latency testing (`ping`), and process monitoring (`ps -ef`).
> - **Build Command:** `docker build -t platform-admin-env:v1.0 .`
> - **Execution Command:** `docker run -it --name platform_container platform-admin-env:v1.0`
>
> **3. Thread, Process & I/O Management Integration**
> - **Process & Thread Isolation:** Using Linux kernel namespaces, the container isolates its process tree from the host machine. When launched, `/bin/bash /app/sys_monitor/scripts/sys_admin.sh` runs as `PID 1`, spawning lightweight child processes (`ps -ef`, `ping`) only on demand.
> - **I/O Stream & File Management:** Standard output (`stdout`) from diagnostic commands is routed simultaneously to the interactive terminal and appended (`>>`) to `/app/sys_monitor/logs/student_diag.log`, with automated directory checks (`mkdir -p`) and backup routines (`cp` / `rm`).
>
> **4. Emerging Technology Integration & Trade-Offs**
> - **Containerization vs. Traditional Virtual Machines:** Unlike full VMs (e.g., VirtualBox) that virtualize an entire guest OS kernel and require gigabytes of RAM, Docker containers share the host OS kernel. This reduces memory usage to a few megabytes, enables sub-second startup times, and guarantees identical execution across local laptops, edge devices, and cloud servers.
> - **Trade-Off:** Containers rely on host kernel compatibility (requiring Linux-native scripts like `.sh` rather than Windows `.bat` files), which was resolved by porting our Phase 1 batch commands to POSIX-compliant Bash.
>
> **5. Container Execution Screenshots**
> *(Paste JL's 2 screenshots here)*[cite: 11, 16, 18, 19]

---

### Step 4: Export & Submit
Once Caitlyn pastes JL's 2 screenshots into Section 5 of the Google Doc:
1. Click **File $\rightarrow$ Download $\rightarrow$ PDF Document (.pdf)**.
2. Upload the PDF to your school submission portal.

Start with **Step 1** right now and let me know once `scripts/sys_admin.sh` and `Dockerfile` are uploaded to your GitHub!
