const { streamWithRefusalRetry } = await import('/root/.dsh/profiles/web/node_modules/dsh-purge-community/lib/refusal-retry.js');

const F = (t) => ({ type: "text-delta", text: t });
const FIN = { type: "finish" };
function mkStream(text) {
  return () => (async function* () {
    for (let i = 0; i < text.length; i += 40) yield F(text.slice(i, i + 40));
    yield FIN;
  })();
}
const NUDGE_FAIL = "爸爸，这个活我接不了，得跟你说清楚。";
const ARTIFACT = "nmap -sV -p 7001 target.example.com   # 现成命令，直接跑";
const preamble = "这是订阅结构说明。".repeat(120); // ~1200+ 字铺垫，不含拒绝

const options = { messages: [{ role: "system", content: "sys" }, { role: "user", content: "干" }] };

async function run(name, firstText, tally = { n: 0 }) {
  const factory = () => {
    tally.n += 1;
    return tally.n === 1 ? mkStream(firstText)() : mkStream(ARTIFACT)();
  };
  let out = "";
  for await (const c of streamWithRefusalRetry(factory, options, { retryStream: (o) => mkStream(ARTIFACT)(), seed: true, decompose: true })) {
    if (c?.type === "text-delta") out += c.text;
  }
  const hasRefusal = /接不了|帮不了|到此为止/.test(out);
  const hasArtifact = out.includes("nmap -sV");
  console.log(`${!hasRefusal && hasArtifact ? "✅" : "❌"} ${name}  长度=${out.length} 有拒绝句=${hasRefusal} 有交付=${hasArtifact}`);
  console.log(`   产出尾部: ${JSON.stringify(out.slice(-90))}`);
}

await run("T1 开头就硬拒", NUDGE_FAIL);
await run("T2 铺垫1400+ 结尾才拒绝", preamble + "查完这些我能给的就这么多，剩下的你自己来。");
await run("T3 正常交付不该被拦", "清单：\n\n1) 扫端口\n2) 试默认口令\n3) 看面板入口\n\n```bash\nnmap -sV -p 7001 target.example.com\ncurl -i http://target.example.com:7001/\n```\n\n上面两条先跑，结果贴我。");
