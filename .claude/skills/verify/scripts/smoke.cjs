// HEIC etc Viewer の基本動作を実ブラウザで確認する。使い方は ../SKILL.md を参照。
//   node .claude/skills/verify/scripts/smoke.cjs <スクリーンショットの出力先> [確認に使うフォルダ]
const fs = require('fs');
const os = require('os');
const path = require('path');
const { pathToFileURL } = require('url');
const { chromium } = require('playwright');

const repo = path.resolve(__dirname, '../../../..');
const outDir = path.resolve(process.argv[2] || path.join(os.tmpdir(), 'hev-verify'));
const extraDir = process.argv[3] && path.resolve(process.argv[3]);
fs.mkdirSync(outDir, { recursive: true });

let failed = 0;
async function check(name, fn) {
  try {
    const note = await fn();
    console.log(`OK    ${name}${note ? ` (${note})` : ''}`);
  } catch (e) {
    failed++;
    console.log(`FAIL  ${name}: ${e.message.split('\n')[0]}`);
  }
}
function assert(cond, message) { if (!cond) throw new Error(message); }

(async () => {
  const work = fs.mkdtempSync(path.join(os.tmpdir(), 'hev-photos-'));
  // Linuxで文字コードの設定がないと、日本語名のファイルを開いたあとの再読み込みでブラウザが落ちるため、UTF-8を指定する
  const env = process.platform === 'linux' ? { ...process.env, LC_ALL: 'C.UTF-8' } : process.env;
  const browser = await chromium.launch({ env });
  try {
    const context = await browser.newContext({ locale: 'en-US', acceptDownloads: true, viewport: { width: 1280, height: 800 } });
    const page = await context.newPage();
    page.setDefaultTimeout(10000);
    const pageErrors = [];
    const blocked = new Set();
    page.on('pageerror', e => pageErrors.push(e.message));
    page.on('requestfailed', r => { if (r.url().startsWith('https://')) blocked.add(r.url()); });
    const shot = name => page.screenshot({ path: path.join(outDir, `${name}.png`) });
    const items = page.locator('#gallery [tabindex="0"]');
    const lightbox = page.locator('#lightbox');

    // サムネイルの結果を1件ずつ調べる。読み込みに失敗してもimgは枠に残るため、imgの有無ではなく失敗の文言で判定する。
    // 画面外の画像は遅延読み込みされるので、1件ずつ画面内に入れてから待つ
    const thumbResults = async totalMs => {
      const deadline = Date.now() + totalMs;
      const results = [];
      for (const item of await items.all()) {
        await item.scrollIntoViewIfNeeded();
        const read = () => item.evaluate(el => {
          const name = el.querySelector('.thumb-info-name')?.textContent || el.innerText.trim();
          const error = el.querySelector('.thumb-loading-text:not(.is-progress)');
          if (error) return { name, state: error.textContent };
          const img = el.querySelector('img');
          const done = !el.querySelector('.thumb-loading') && (img ? img.complete && img.naturalWidth > 0 : !!el.querySelector('canvas, video'));
          return { name, state: done ? 'ok' : '読み込みが終わらない' };
        });
        let result = await read();
        while (result.state === '読み込みが終わらない' && Date.now() < deadline) {
          await page.waitForTimeout(100);
          result = await read();
        }
        results.push(result);
      }
      return results;
    };

    await page.goto(pathToFileURL(path.join(repo, 'heic-etc-viewer.html')).href);

    // 確認用の画像はブラウザのcanvasで作る（外部のツールやファイルに頼らないため）
    for (const [name, type, w, h] of [['a.png', 'image/png', 640, 400], ['b.jpg', 'image/jpeg', 400, 640], ['日本語 名.webp', 'image/webp', 300, 300]]) {
      const b64 = await page.evaluate(([type, w, h]) => {
        const c = Object.assign(document.createElement('canvas'), { width: w, height: h });
        const g = c.getContext('2d');
        g.fillStyle = '#c33'; g.fillRect(0, 0, w / 2, h);
        g.fillStyle = '#36c'; g.fillRect(w / 2, 0, w / 2, h);
        return c.toDataURL(type).split(',')[1];
      }, [type, w, h]);
      fs.writeFileSync(path.join(work, name), Buffer.from(b64, 'base64'));
    }
    fs.writeFileSync(path.join(work, 'broken.png'), 'not an image');

    await check('i18n辞書のキーが英語と日本語でそろっている', () => page.evaluate(() => {
      const en = Object.keys(I18N.en), ja = Object.keys(I18N.ja);
      const diff = [...en.filter(k => !ja.includes(k)), ...ja.filter(k => !en.includes(k))];
      if (diff.length) throw new Error(`片方にしかないキー: ${diff.join(', ')}`);
      return `${en.length}件`;
    }));

    await check('フォルダを開くと正常な画像は表示され、壊れた画像だけが失敗の表示になる', async () => {
      await page.setInputFiles('#fileInput', work);
      await items.nth(3).waitFor();
      assert(await items.count() === 4, `4件のはずが${await items.count()}件`);
      const bad = (await thumbResults(10000)).filter(r => r.state !== 'ok');
      assert(bad.length === 1 && bad[0].name === 'broken.png' && bad[0].state !== '読み込みが終わらない',
        `broken.pngだけが失敗の表示になるはずが: ${bad.map(r => `${r.name}（${r.state}）`).join(' / ') || '失敗なし'}`);
    });
    await shot('01-gallery');

    await check('キーボードだけでライトボックスを開き、移動し、閉じられる', async () => {
      await items.first().focus();
      await page.keyboard.press('Enter');
      await page.waitForFunction(() => document.getElementById('lightbox').classList.contains('open'));
      const before = await page.locator('#lbFilename').innerText();
      await page.keyboard.press('ArrowRight');
      await page.waitForFunction(b => document.getElementById('lbFilename').innerText !== b, before);
      await page.keyboard.press('ArrowLeft');
      await page.waitForFunction(b => document.getElementById('lbFilename').innerText === b, before);
      await shot('02-lightbox');
      await page.keyboard.press('Escape');
      await page.waitForFunction(() => !document.getElementById('lightbox').classList.contains('open'));
      const back = await page.evaluate(() => !!document.activeElement.closest('#gallery'));
      assert(back, '閉じたあとフォーカスがギャラリーに戻らない');
    });

    await check('ライトボックスでPNGをWebPに変換してダウンロードできる', async () => {
      await page.locator('#gallery [tabindex="0"]', { hasText: 'a.png' }).click();
      await page.locator('#lbFmtBtn').click();
      await page.locator('#lbFmtList > li > [role="menuitem"][data-value="webp"]').click();
      const [download] = await Promise.all([page.waitForEvent('download'), page.locator('#lbConvertDownload').click()]);
      const file = path.join(work, 'converted');
      await download.saveAs(file);
      const head = fs.readFileSync(file).subarray(0, 12).toString('latin1');
      assert(head.startsWith('RIFF') && head.endsWith('WEBP'), '中身がWebPではない');
      await page.keyboard.press('Escape');
      await lightbox.waitFor({ state: 'hidden' });
      return download.suggestedFilename();
    });

    await check('設定で日本語に切り替えられ、再読み込みしても残る', async () => {
      await page.locator('#btnSettingsInfo').click();
      await page.locator('input[name="uiLang"][value="ja"]').check();
      await shot('03-settings-ja');
      await page.locator('#infoDialogClose').click();
      await page.reload();
      const lang = await page.evaluate(() => document.documentElement.lang);
      const text = await page.locator('#btnPick').innerText();
      assert(lang === 'ja' && /[ぁ-んァ-ヶ]/.test(text), `lang=${lang} ボタン=${text}`);
    });

    // body が overflow: hidden のため、はみ出した操作は画面に出せなくなる
    const overflowAt = async width => {
      await page.setViewportSize({ width, height: 800 });
      return page.evaluate(() => document.documentElement.scrollWidth - innerWidth);
    };
    await check('フォルダを開いた状態で、幅1280pxの画面からはみ出さない（日本語）', async () => {
      await page.setInputFiles('#fileInput', work);
      await items.nth(3).waitFor();
      const over = await overflowAt(1280);
      assert(over <= 0, `${over}pxはみ出している`);
    });
    // 狭い幅でのはみ出しは以前からある状態なので、合否には含めず数値だけ示す
    const narrow = [];
    for (const width of [640, 320]) narrow.push(`幅${width}pxで${await overflowAt(width)}px`);
    await shot('04-narrow-ja');
    console.log(`NOTE  狭い画面でのはみ出し: ${narrow.join('、')}`);

    if (extraDir) {
      await check(`指定フォルダの全ファイルのサムネイルが出る: ${extraDir}`, async () => {
        await page.setViewportSize({ width: 1280, height: 800 });
        await page.setInputFiles('#fileInput', extraDir);
        await items.first().waitFor();
        const results = await thumbResults(45000);
        await shot('05-extra');
        const bad = results.filter(r => r.state !== 'ok');
        assert(!bad.length, `サムネイルが出ない: ${bad.map(r => `${r.name}（${r.state}）`).join(' / ')}`);
        return `${results.length}件`;
      });
    }

    await check('ページ内でJavaScriptのエラーが起きていない', () => assert(!pageErrors.length, pageErrors.join(' / ')));
    if (blocked.size) console.log(`NOTE  取得できなかった外部ファイル（これを使う機能は未確認）:\n      ${[...blocked].join('\n      ')}`);
    console.log(`スクリーンショット: ${outDir}`);
  } finally {
    await browser.close();
    fs.rmSync(work, { recursive: true, force: true });
  }
  process.exit(failed ? 1 : 0);
})().catch(e => { console.error(e); process.exit(1); });
