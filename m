Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916877;
	b=qoi8d9WJ3Ea4J7R+9YIe9SgLiyqX3EWfGn/FgyDmzQPkE5s0pTrOZCrTVHCY9rE2VTYg
	 +wXf+uJ2HgAGfL6bAczxymLFN3DFtNusnnrTHC5RyCxqSIRE2SmnYwTRJb1w7UBRhVP4L
	 6FosuHytCpVPsCDXnVIlBhHM+iXonNTbNaYw59kDqZCK4O9YEDMj9ZmD709gl1CZqi5zR
	 ArC+KtpdndL9lWMkZw/sUlSiBNVm0exOM6eZH1m2gl6RQm25YGc1UxVBytuPVybN7eCls
	 zRUW4KJrzwXqyp19ZWrM1u5J6zviWHKXbJup+KLQyvGgDvKxWV/S2HqDEx+Wm/Jx+5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BhIiGoNsmbPnxwcNpeJkWMxot0DjA/c5P01ozL8Wc0o=;
	b=3q4umAU0WHE058Lrky9bNdJG4ZAsyaw/5iuZnaCH/Kk6qREEIGYUgISYeDJW0sfBDAff
	 G+kh5YGrt6wyTA3kpYWl25mGDfrebbabBf1uQr63Zz1/5nTyDle0MCAr/GaOmbxecMt9L
	 qBx1LyVj+wMjY4I0BWzzCmieGgLESloFXbSgu7z2+GI5VBw0iXucS3rOFeHnih/xNNnF6
	 Dr6iVrpQE7/RAePO9RVpr1rlNC72M6kOSuMlhbTAz6lXw8q2H7gII58KKnvcZzcRWmH7c
	 BGHd/FC5beDTDH/3+u/7IwjC7JRFz0wAJTCxtmNI5rKUlsKDIK2xkWDgIvwKTDrXq0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r6a1A8P2;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7C46606A32D
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 01:47:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7C46606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r6a1A8P2
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3863db981d4so13184545eec.0
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 17:47:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916876; x=1796521676; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BhIiGoNsmbPnxwcNpeJkWMxot0DjA/c5P01ozL8Wc0o=;
        b=r6a1A8P2oluFrCjZx4/FVcjBbdQ9Sp4CM3wogNmMPzFurP1lzP7REDv+7R8na9uR0G
         R15fg6vGZqvipgggthip+EY2j+/qt8Hwc1LXY7foMZ+kt61jwAL79mMSwtaj2lygX4kD
         wJMWaS4vJ9ag+LAsuMn1+1YQZ8U2LF/xfnKkBaY7GxIedRDVMU33FzzFIEwfJeY+wFvL
         AkMI9VOrN8CC4dYKFmPKCxeVEMRf4SwSA/j97npPdVoRqHNk5R7tojjhvgAFWFbyqCks
         rnObPK789wn0wlt1lyYEpfpjf4PXTBvohcpBxBYqmMUXNCv0in2EMKd/2vpewT4jkJio
         CRXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916876; x=1796521676;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BhIiGoNsmbPnxwcNpeJkWMxot0DjA/c5P01ozL8Wc0o=;
        b=wGlPQ2HFupgHcRRQ7VF5O1hriSkkLyDKF0fUUf34Pemrk9yq+U/zkfjFV4K5sNzIb/
         u0E4WuJKFc6nOs/jwLrRYTn2KlvV40+g3nGeam46nB3pMUv9bISh8VjX17a+mOM2lSw+
         vXSpVhQwJgauFx0wuZJHe9yibFRZ57aVzjuYMlvWy0iIzPWImnZ4X8JBdYAuB7/cUOJX
         qNeGYM55AsjrsHUaaVOVYq/P1VLm7TZuG/kAyuxJmzPs2IjdVGWwQqFeBEeKfcamEyXW
         SMkq4S3eJRZaKdhjlh40msxhrfyQpnEMPdaINmZvPJaPnlngd7fZwgEuRi9xG3P4tfSN
         FaJw==
X-Forwarded-Encrypted: i=1; AL+hErG8NBoSTmYwHJh7n+Mts5m3GpR08PKgjY0RacOBUcWsyhskDzxhqwbEYNwUwzmwMuEXOQ0wNIagdK+r@vger.kernel.org
X-Gm-Message-State: APuU4Z/OD2yv1JMjyRMkTGoXdgKXWniSCXVJsdCx0xPc019s6sDgAQCu
	77SlqJLlhLaGrGNpG2IiAEmXqdShaiePLRvG9CA8Sa8enRZ15B/x3xM8
X-Gm-Gg: AZFdTZeSGGGdqiB1tk7TtFP9Qr4Q+ZrDCHhvjuf2gNuJU3FJgS9afK/aSaOKSuRUaaq
	Oi3roq/Ny/BazJYiuqb/yQgpVk5NCuYt9XUGdrzD80Jb82VqgpQBIxLmbjziXpEVNZnlc7HaY2O
	0kkcLUgYyE5P/BjyI6YibUcPioFcOzged/U9p1YKrSTwhEcfFOB2uakiwDoHb5PeWf5yMzt1kL8
	/zH37c95yYsei94DpblocdHR7ycM+d+72UO3GcluhauTwc1AHbvJFvdazmm2u2gRtYYtCRodRvV
	pkPfRY0NXRIjT6yjVPkQiOV+GDBB8JKJ8owfGbGmIDpdQQYfb104ztMvct52tIbj17ZmGXsi4WD
	VSsrZ1EwC+vv8tjrtAI3JXu/K6b8LxXKSFmPrsHBLZ+K8vq+FxZbTKeft8+5D7s2IIVSUQupbru
	25xUc823u5Thde3buhrq3wRn2xPD0SCKehpxUdCPJZfFEFRzsjtxx/8bbBWTEIjoALC83D2jJ6r
	m+FyC5O154a2LYtWXQAMEwiei82iDvEGBgJj1sIh5qNsMjiEvdaGO1nJyIDilap5/Q5uQscsFTu
	rttiY6xp/JZxGB/3cvZ+9MY6hC+44U7K7ldM3ptpXxI5+o6ylzdim5DpxZd0fks=
X-Received: by 2002:a05:693c:60d7:b0:386:a01f:a31e with SMTP id 5a478bee46e88-386a01fa8a5mr26425876eec.29.1795916875787;
        Sat, 28 Nov 2026 17:47:55 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.47.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:47:55 -0800 (PST)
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
Subject: [PATCH linux-next 06/33] clk: mediatek: mt2701: Keep CPU mux descriptors alive
Date: Sun, 29 Nov 2026 10:47:18 +0900
Message-ID: <20261129014745.3375923-7-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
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

The infracfg clock descriptor retains a pointer to cpu_muxes
for clock registration and unregistration.

Do not mark the array as __initconst, as it must remain
available after init memory has been freed.

Fixes: ecc3a07f599f ("clk: mediatek: mt2701: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt2701.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/clk-mt2701.c b/drivers/clk/mediatek/clk-mt2701.c
index 5ea0c4acaf1b..73df452e1cfb 100644
--- a/drivers/clk/mediatek/clk-mt2701.c
+++ b/drivers/clk/mediatek/clk-mt2701.c
@@ -479,7 +479,7 @@ static const char * const cpu_parents[] = {
 	"mmpll"
 };
 
-static const struct mtk_composite cpu_muxes[] __initconst = {
+static const struct mtk_composite cpu_muxes[] = {
 	MUX(CLK_INFRA_CPUSEL, "infra_cpu_sel", cpu_parents, 0x0000, 2, 2),
 };
 
-- 
2.56.0

