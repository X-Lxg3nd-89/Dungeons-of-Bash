
import { BrowserPod } from "@leaningtech/browserpod";

async function startTerminal() {
  try {
    const pod = await BrowserPod.boot({
      network: await BrowserPod.createFetchNetwork({
        fetch: BrowserPod.opinionatedFetch,
      }),
    });

    const terminal = await pod.createDefaultTerminal(
      document.querySelector("#console")
    );

    // Download main.sh
    const response = await fetch("/main.sh");

    if (!response.ok) {
      throw new Error(`Failed to download main.sh: ${response.status}`);
    }

    const script = await response.text();

    // Create directory
    await pod.run("mkdir", ["-p", "/home/user"], { terminal });

    // Save script
    const file = await pod.createFile("/home/user/main.sh", "utf-8");
    await file.write(script);
    await file.close();

    // Make executable
    await pod.run("chmod", ["+x", "/home/user/main.sh"], { terminal });

    // Start interactive shell
    terminal.write("\r\nStarting interactive Bash...\r\n");

    await pod.run("bash", [], {
      terminal,
      cwd: "/home/user",
    });

  } catch (error) {
    console.error("BrowserPod error:", error);
  }
}

startTerminal();
