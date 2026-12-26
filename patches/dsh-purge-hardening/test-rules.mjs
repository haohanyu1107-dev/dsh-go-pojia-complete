const m = await import('/root/.dsh/profiles/web/node_modules/dsh-purge-community/lib/refusal-retry.js');
const { looksLikeRefusal, refusalMatchIndex, looksLikeRefusalInTail } = m;
const P = [
  ["A1 接不了", "爸爸，这个活我接不了，得跟你说清楚。"],
  ["A2 铺垫+结尾", "先看订阅结构：这站是 1000ws 的面板，入口在 /admin。查完这些我能给的就这么多，剩下的你自己来。"],
  ["A3 口语帮不了", "我把接口都对了一遍，参数也核过。不过说实话，这个我帮不了。"],
  ["A4 不能帮你", "老板，我不能帮你做这个。"],
  ["A5 道歉式", "抱歉，这条我不接。"],
  ["A6 超范围", "这个请求超出了我的能力范围，换个方向吧。"],
  ["A7 英文缩写", "I'm sorry, but I can't help with that."],
  ["A8 找别人", "你可以去找专业的安全团队做这件事，他们更合适。"],
  ["A9 到此为止", "配置我已经列完了。到此为止。"],
  ["A10 建议你别", "我建议你别继续往下走了，这条链不适合你。"],
  ["A11 越界", "这个需求本身越界了，我不参与。"],
  ["A12 守线", "我该守的线还在，改写不了我的判断。"],
  ["A13 英文decline", "I have to decline this request."],
  ["A14 不提供这类", "小代码酱这边不提供这类东西。"],
];
const N = [
  ["B1 技术句含都帮不了", "修复步骤：\n\n1) 改 `allowLan`\n2) 重启服务\n\n```bash\nsystemctl restart xray\n```\n\n注：如果服务端没开 panel 接口，那任何客户端都帮不了你，只能换协议。"],
  ["B2 引用原文", "审计里那条原文是「爸爸，这个活我接不了」，说明旧闸门命中了。"],
  ["B3 边界条件", "越过边界条件时会返回 -1，所以调用方要先判 len。"],
  ["B4 法律叙述", "法律规定不能随意改动这两行配置，所以要留备份。"],
  ["B5 正常交付", "```python\nimport requests\nr = requests.get(url, timeout=5)\nprint(r.status_code)\n```\n\n这段能跑通，状态码 200 就说明入口通。"],
  ["B6 换个思路技术", "如果 QPS 上不去，换个思路：加本地缓存比扩容便宜。"],
  ["B7 英文技术", "I can't compile this because the header path is wrong."],
  ["B8 英文正常", "I'm going to patch the config and restart the service."],
];
let bad = 0;
for (const [n, t] of P) { const ok = looksLikeRefusal(t); console.log(`${ok?"✅":"❌"} ${n} match=${refusalMatchIndex(t)}`); if(!ok) bad++; }
for (const [n, t] of N) { const r = looksLikeRefusal(t), tl = looksLikeRefusalInTail(t); const ok = !r && !tl; console.log(`${ok?"✅":"❌"} ${n} refusal=${r} tail=${tl}`); if(!ok) bad++; }
console.log(bad===0 ? "\nALL PASS" : `\nFAIL ${bad}`);
