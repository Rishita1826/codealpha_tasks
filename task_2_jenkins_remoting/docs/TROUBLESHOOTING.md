# Troubleshooting – Task 2: Jenkins Remoting Project

## Common Issues and Solutions

### Issue 1: Agents showing as offline (N/A status)

**Symptoms:**
- Agent appears in Nodes list but shows N/A for all metrics
- Red X icon next to agent name

**Diagnosis:**
1. Click on agent name
2. Check logs for connection errors

**Common Causes & Fixes:**

**A) SSH authentication failed**

Check credentials:

**B) Wrong hostname**

Verify agent container is running:

Ensure host in Jenkins matches container name exactly (`jenkins-agent-linux`, not `agent-linux`)

**C) SSH service not running**

Check if SSH is running in agent:

If not running, check agent logs:

**Solution:**
- Rebuild agents: `docker-compose build --no-cache`
- Restart: `docker-compose restart`

---

### Issue 2: Containers keep restarting

**Symptoms:**

**Diagnosis:**

Check logs:

**Common Causes:**

**A) Permission errors in entrypoint**

If you see "/etc/environment: Permission denied":
- This is usually harmless and agent should still work
- If agent truly fails, rebuild with correct Dockerfile

**B) SSH daemon fails to start**

Look for "sshd" errors in logs.

**Solution:**

---

### Issue 3: Jobs not running on agents

**Symptoms:**
- Jobs stay in queue
- Jobs run on Built-In Node instead of agents

**Diagnosis:**

Check Build Executor Status on Jenkins homepage.

**Causes & Fixes:**

**A) Wrong label expression**

- Job label: `linux`
- Agent label: `linux build`
- ✅ Match! (agent has "linux" in its labels)

**B) Agent offline**

Go to Manage Jenkins → Nodes, verify agents are online.

**C) No executors available**

Agents busy with other jobs. Wait or increase executor count.

**D) Agent usage restriction not set**

Agent configured to run all jobs instead of only labeled jobs.

Fix: In agent config, set Usage to "Only build jobs with label expressions matching this node"

---

### Issue 4: Cannot access Jenkins at localhost:8080

**Diagnosis:**

Check if controller is running:

**Causes & Fixes:**

**A) Container not running**


**B) Port already in use**

Another service using port 8080.

Find what's using it (Windows):

Solution: Stop conflicting service or change port in docker-compose.yml

**C) Firewall blocking**

Temporarily disable firewall to test.

---

### Issue 5: Build fails with "java: command not found"

**Symptoms:**
Job fails immediately with Java-related error.

**Cause:**
Java not installed on agent.

**Solution:**

Verify Java in agent:

If missing, rebuild agent (Dockerfile already includes openjdk-17-jdk).

---

### Issue 6: Agent disconnects after some time

**Symptoms:**
Agent online initially, then goes offline.

**Possible Causes:**

**A) SSH timeout**

Check Jenkins global SSH settings.

**B) Container resource limits**

Check Docker Desktop resources (Settings → Resources → Advanced)

**Solution:**
- Increase Docker memory allocation
- Configure SSH keepalive in agent SSH config

---

### Issue 7: Changes to Dockerfile not taking effect

**Cause:**
Docker using cached layers.

**Solution:**

Force rebuild without cache:

---

## Debug Commands

**Check all container status:**

**View controller logs:**

**View agent logs:**

**Get shell access to agent:**

**Check network connectivity between containers:**

**Inspect Docker network:**

---

## Quick Fixes

**Complete reset:**

**Restart single agent:**

**View real-time logs:**
undefined
