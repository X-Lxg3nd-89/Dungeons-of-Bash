import { BrowserPod } from '@leaningtech/browserpod'

const apiKey = import.meta.env.VITE_BP_APIKEY?.trim() || undefined;

const pod = apiKey
  ? await BrowserPod.boot({ apiKey })
  : await BrowserPod.boot({
      network: await BrowserPod.createFetchNetwork({
        fetch: BrowserPod.opinionatedFetch,
      }),
    });

const terminal = await pod.createDefaultTerminal(document.querySelector("#console"));

const res = await fetch("/main.sh");
const script = await res.text();

// every pod.run needs { terminal }
await pod.run("bash", ["-c", `mkdir -p /home/user && cat > /home/user/main.sh <<'EOF'\n${script}\nEOF`], { terminal });
await pod.run("bash", ["-c", "chmod +x /home/user/main.sh"], { terminal });

// launch the game — this one owns the terminal
await pod.run("bash", ["/home/user/main.sh"], { terminal });