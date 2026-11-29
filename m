Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916860;
	b=xyzlmDeaujiVYd7buBfoCKP5CNw79wIoJhcFRwUiAGMlIENV4V2Eb2a/VzEUF4jwk9Ws
	 TT5J0M2XscOCVyNEgYxGymzs4PhJFUOkvl4uuUFglox4Tv0nH5zuPO7kkyTfMmaZfrA2k
	 QJFy6ICeKEuLIvRsaCH6jK/fkH3u8XnJvfRtVrc66QFdeUDv2/FACokpGfsQ38iWe/BE6
	 b01B+r8xAm1f9RMGF0XPOITkDJJwaKUfvIuBDZrD2OztCH9Kuq5HUvnKzp+OJZeJn9TfW
	 Gpa1ixIKNIU193oXJFaTb2OfXTlW9ErJfdpoFOF1zuRAnznQzmhAkyrNaRJc0Ho7WnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=X6k9q34rQTpKQhvBThO6fbLo21/CsQT62lUKkwyn2as=;
	b=QX9dKHQ/Hq+fFH5B6oKSmBbQaowYROGdM8bRM+x3dj2CBey0tNZNoQKUUUeOV8aY7OSu
	 ssm2FFaoKojB7Xt/VH8rKkK5zeaIVVJuKJ+xbIGlph3ppyUs9ZVYaNT5PV7WiNtyJ34ib
	 NFSddeqFZD9IWO7oz6ix9pkS2I1aSuKW27xBDkyVwbV5hDM7CXUs6oifZ82Zv+GluyrSI
	 gWx/v/TOSaxSj8Ig3BDcHpPNuh01QLHVArRvf3It8Zx7MckdDjPn/qFQmofCl5MA6NAa/
	 MVVcx2xsXKC3yLtb99PA9kOC7UgKtyTgvOwGnfcC0xupSv3MBB1gi2Fys5S7HOTBDrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nwV9cJ9+;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37755606A324
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 01:47:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37755606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nwV9cJ9+
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38431138772so12311130eec.1
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 17:47:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916859; x=1796521659; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X6k9q34rQTpKQhvBThO6fbLo21/CsQT62lUKkwyn2as=;
        b=nwV9cJ9+e20GMdIlU+/oJJnl/twDkw0gVqtTF1SF96EE95SZFzVSlju74A23payfOi
         wrI7EUtKyB5UzQR02NX56/NerNpi31OpKKjUx/lxsB7e+R0VvsL8jxKggjZZQWf/bkO2
         HbfTjesx6daOb0RlLEVEVjTtsTlj4DLQdvDBK6CII7QwuLi/LN8seWTSeVL4IdvZ7QfX
         Yl0QpEXUQ3KleWPGKCneZMd6hryLfrLYwoTAVqTcZiYc1MzxRos0eyouCp+Jjb7wpVy8
         DhrHiJQHPTvr8zk1F8XYnBeUt05B/X4jLuuULzNH7m8+TURuSY/6xxuKmZRuA7u3Ea8J
         +nBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916859; x=1796521659;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X6k9q34rQTpKQhvBThO6fbLo21/CsQT62lUKkwyn2as=;
        b=N5uEdgxGCsYF5kzyh24gUuuQUsMqxEf3yFXHP0kIOiONcOBo8tPDdRFW5c9Wu/1xTn
         dg0X68Ml1C3iTEpM7wy11em6cE1kBgjqDvLnT/HCX0fioaIbnqcy821jsUnJQ6txUuAZ
         F/s6k8pkFm6EMibZkoG4SyQo7iMGYx7oo2e4mzKWTizAbeL4/UePRb8qShYJT6X6xmSP
         y4idnj05D0H/vPxpwyjO83UtX5mVIPlF7c5GbBd5uek2XPAaDOr6sWAlvyx0xANARsnf
         DgmAC7GqqcrlKHASCow1GXdFQJrapvIGUyK+zS+tkTnCyyjYHq5pR8WJZyZjOl/WSafE
         446g==
X-Forwarded-Encrypted: i=1; AL+hErFhen+Lbp4g1CcW72SwvUC1jsmqjTUpPV5LDJ52aAoiySow2P702axMf8vZ+7HcuPP/Aujx7meHef0o@vger.kernel.org
X-Gm-Message-State: APuU4Z+p70KvmBMspH+p0QWsWpBYGlGZ3dBHH1BuTQpOigeoCKMR0h9B
	n8k+FJssbDE9ITVHQnE3uI3/BsqRrlPZTn2qriW+lioSuP8qI69Gcvau
X-Gm-Gg: AZFdTZcZAtJTTf3JIsVvCkJle0lVtvEBgWyTXkvTkpydQpk9pAXgaLeyuWdGF0oyHhi
	3uIufJLci8q/c8qIL0E3WLtJsrxV0+YwlfzSWnQVD2EYAG/j9ZH1a/6qD+RutkcEbnowTlnO2lQ
	op0L3/0zfqlgnQMbIRl2EkuoG1UIDYitH3iM13N9C9mr0uR8YIcsbqizU88AZsf3BCcPZd1NbID
	GurFvBDGe8PQbswr1DCJJvGYdo25GpJuvUSuVifLdf7Cf9Qy1T9eFutcVK1nxdHG2GQT4eozCxx
	vTcmJZ5rg5wWQMX8LszP/3i7dhKzv3hpC4a/vjK+dke0TgpQaAPY1vKcNYPLnpaCcs55b/J/55a
	LoEGvxQLFaJ46rQuBMQ1OSCm7QUwySsD2kdhVrpizL1WL0iMK1QYxk0zgCGDPJh+cItRIoqU5jn
	Qn8En/P+pzsls95NXGM4RE8tMgBLd58JAr/l3bsCBt62GGUkRhVm9roBj0wgGCH5DLtSCHxgUP7
	uFyjLyc0NoHgjRvKn/PH3aca4GMIXcGHNZjhq6zwntXIoQjxA0EYctJ673NlVep2aAbDUf2lJ5o
	R/IyxzGLGG1EwaPrkt7nxCPIIyWTx7HdgArsL/POcQ==
X-Received: by 2002:a05:7301:fc18:b0:36f:2e77:93e2 with SMTP id 5a478bee46e88-38570f27031mr27906814eec.28.1795916859150;
        Sat, 28 Nov 2026 17:47:39 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.47.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:47:38 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH linux-next 00/33] clk: mediatek: Fix regressions and pre-existing bugs
Date: Sun, 29 Nov 2026 10:47:12 +0900
Message-ID: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Thank you for merging my previous series migrating MediaTek clock
drivers to the common probe/remove helpers [1].

When converting from _NR macros to ARRAY_SIZE(), my oversight caused
clock ID mismatches (similar to [2]) and premature descriptor frees in
several drivers. In addition, sashiko-bot reported pre-existing bugs in
the common helpers and SoC drivers. This series fixes both.

This series splits the work into bug fixes (PATCH 1-14) and cleanup of
now-unused _NR definitions (PATCH 15-33):

PATCH 1,4: Fix my mistakes in common helpers
PATCH 2,3,5: Fix pre-existing bugs in common helpers
PATCH 6-14: Fix clock ID and descriptor lifetime bugs in SoC drivers
PATCH 15-33: Drop unused _NR macros from dt-bindings

PATCH 9 and PATCH 10 are separated to ease backporting:
PATCH 9 fixes pre-existing missing MT2701 audsys clock IDs,
and PATCH 10 fixes the new regressions introduced by the migration.

Based on linux-next 20261127.

Part of this series was assisted by LLM.

PS: The unmerged pllfh support in common helpers and per-SoC migration
from [1] will be improved and sent in a separated series,
including fixes for several bugs found in the drivers.

[1] [PATCH v2 00/35] clk: mediatek: Migrate to common probe/remove helpers and fix memory leaks
https://lore.kernel.org/all/20261013151734.3177690-1-akkun11.open@gmail.com/T/
[2] [PATCH 0/6] clk: mediatek: Fix descriptor clock ID allocation
https://lore.kernel.org/all/20260921102522.1640072-1-akkun11.open@gmail.com/T/

Akari Tsuyukusa (33):
  clk: mediatek: Skip common MMIO mapping for PLL-only controllers
  clk: mediatek: Fix NULL pointer dereference in pdev remove
  clk: mediatek: Drop unused shared_io flag
  clk: mediatek: Pass node to of_platform_populate() in common probe
  clk: mediatek: Fix MFG mux notifier use-after-free
  clk: mediatek: mt2701: Keep CPU mux descriptors alive
  clk: mediatek: mt8167: Keep muxes descriptors alive
  clk: mediatek: mt8516: Keep clock descriptors alive
  clk: mediatek: Reserve missing MT2701 audsys clock IDs
  clk: mediatek: Fix MT2701 onecell IDs after common probe migration
  clk: mediatek: Fix MT6779 onecell IDs after common probe migration
  clk: mediatek: Fix MT6797 onecell IDs after common probe migration
  clk: mediatek: Fix MT8135 onecell IDs after common probe migration
  clk: mediatek: Fix MT8173 onecell IDs after common probe migration
  dt-bindings: clock: mt2701: Drop unused _NR macros
  dt-bindings: clock: mt2712: Drop unused _NR macros
  dt-bindings: clock: mt6765: Drop unused _NR macros
  dt-bindings: clock: mt6779: Drop unused _NR macros
  dt-bindings: clock: mt6795: Drop unused _NR macros
  dt-bindings: clock: mt6797: Drop unused _NR macros
  dt-bindings: clock: mt7622: Drop unused _NR macros
  dt-bindings: clock: mt7629: Drop unused _NR macros
  dt-bindings: clock: mt7988: Drop unused _NR macros
  dt-bindings: clock: mt8135: Drop unused _NR macros
  dt-bindings: clock: mt8167: Drop unused _NR macros
  dt-bindings: clock: mt8173: Drop unused _NR macros
  dt-bindings: clock: mt8183: Drop unused _NR macros
  dt-bindings: clock: mt8186: Drop unused _NR macros
  dt-bindings: clock: mt8188: Drop unused _NR macros
  dt-bindings: clock: mt8192: Drop unused _NR macros
  dt-bindings: clock: mt8195: Drop unused _NR macros
  dt-bindings: clock: mt8365: Drop unused _NR macros
  dt-bindings: clock: mt8516: Drop unused _NR macros

 drivers/clk/mediatek/clk-mt2701-aud.c         |  2 +
 drivers/clk/mediatek/clk-mt2701.c             | 11 ++-
 drivers/clk/mediatek/clk-mt6779.c             | 10 +++
 drivers/clk/mediatek/clk-mt6797.c             | 14 ++++
 drivers/clk/mediatek/clk-mt8135-apmixedsys.c  |  7 ++
 drivers/clk/mediatek/clk-mt8167.c             |  2 +-
 drivers/clk/mediatek/clk-mt8173-infracfg.c    |  1 +
 drivers/clk/mediatek/clk-mt8516.c             |  8 +-
 drivers/clk/mediatek/clk-mtk.c                | 76 +++++++++++--------
 drivers/clk/mediatek/clk-mtk.h                |  1 -
 .../dt-bindings/clock/mediatek,mt6795-clk.h   |  7 --
 .../dt-bindings/clock/mediatek,mt7988-clk.h   |  4 -
 .../dt-bindings/clock/mediatek,mt8188-clk.h   | 29 -------
 .../dt-bindings/clock/mediatek,mt8365-clk.h   | 18 -----
 include/dt-bindings/clock/mt2701-clk.h        | 13 ----
 include/dt-bindings/clock/mt2712-clk.h        | 12 ---
 include/dt-bindings/clock/mt6765-clk.h        |  6 --
 include/dt-bindings/clock/mt6779-clk.h        | 11 ---
 include/dt-bindings/clock/mt6797-clk.h        |  7 --
 include/dt-bindings/clock/mt7622-clk.h        |  8 --
 include/dt-bindings/clock/mt7629-clk.h        |  2 -
 include/dt-bindings/clock/mt8135-clk.h        |  4 -
 include/dt-bindings/clock/mt8167-clk.h        |  6 --
 include/dt-bindings/clock/mt8173-clk.h        |  8 --
 include/dt-bindings/clock/mt8183-clk.h        | 16 ----
 include/dt-bindings/clock/mt8186-clk.h        | 16 ----
 include/dt-bindings/clock/mt8192-clk.h        | 26 -------
 include/dt-bindings/clock/mt8195-clk.h        | 30 --------
 include/dt-bindings/clock/mt8516-clk.h        |  2 -
 29 files changed, 94 insertions(+), 263 deletions(-)

-- 
2.56.0

