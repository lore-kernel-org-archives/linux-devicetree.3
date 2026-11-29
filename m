Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916899;
	b=RltlBobEYsqLyvE3inbRmAGFrDAFyapCDgZyPP9FeL+TbnOKskOeJ8Y6qEGRy8Bt1bCO
	 +AQhTLax0r168tPCvWc4Jem+LyCTWySP3bqi8dKztGp9/bIENHLMCeeqSK403pn4x96TT
	 4AC814+YLY7pQ5eVuKaETlLO5Tsq+4YvGB0UlGAzcWVYmuDuprDrNZ6kISrIPg70AK5Xz
	 ZJ6jlTQ9hj0wXWehxeMuO3TsMHKfELffy993oBkTMA5e1DgKFz9ktMzOseaDuXA4o25pW
	 uKgfyansw3Nvy+9ccPcErvu7kDDLXTLZd4Zyh0kWISGhO8Gd2HXMer2QkZUXWNwJyRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XEkloJ/jCwht+p5WvMyHZq5Xs//Og4faq1QsYPZk/f8=;
	b=PIEfTlFaQpky7jMKKnCA0Mn3WndkZNz/o99AqFN5LKUnFKq54A9xj2EKaJUloTcFWF4M
	 EKl9Nch67ZR+KuPHlwdeBuvRsrmmmURduzeu8ET/c41h34aUXshh3vE++z9tzgCUhBZXt
	 bmP1PjMz7rjG5VV/d/9YMcUVBBPg1gv+Hk7V/87PvCPa3BPS4+Kh5oV53tG07Mwv+i1ts
	 /Pe3X9KxJ4C9rwKi4fK16yBr/Bqeg3mEfMowp0Y4zJa0fA5lXdirdcXdsYnNg53howE2I
	 AOjQx05et+r0ll94a+SQOCXDLSftfeqC33e+w/3h+DlH5+YMMBII4HCRkWzAJk0rwsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KMV3+zJk;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8100606A31C
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 01:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8100606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KMV3+zJk
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38644aedba1so15130500eec.0
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 17:48:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916898; x=1796521698; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XEkloJ/jCwht+p5WvMyHZq5Xs//Og4faq1QsYPZk/f8=;
        b=KMV3+zJkBGvpF535CGnFHvlZM23UJAzL1xSkS9VNmebcPqf+R5JcDFg9Xrrm2YTZwz
         F+XjNTWf8XDYErE9VYga/VuUhN7ANouAXURVpjMyf3lusU5AD5mzBYqgFY2nAmSKSWQ1
         ejq5RrnmRhLYR1g7p4vnbhojJZIveOH3oEsHRNhyNcZNmDywIGsGQx/t0VqgsH389YBH
         o3l5sqjXwckGbLs3pNmtt8YlTrr+714qQvQxMW/fvYvlHLWnszptlgzdmQZpoMR3FG4t
         CB/21jCRhJDXtlqbTRSkWv5DrxaKin1rD2JzTn/YN+Nt1dBZWpxhR4PfnDq9jUiMFyMu
         KhhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916898; x=1796521698;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XEkloJ/jCwht+p5WvMyHZq5Xs//Og4faq1QsYPZk/f8=;
        b=mEEpd8YUzkaEe3fXpPHp/huOEEmXyUryph7gKqCsNeHt9CAyMVu7hhiB1FfSTB/FFT
         SoSSz4XwrU8E+L0g9TlU6vfJhs+gxBsi/oJ2Pgdw/Fk6yxGdT7oEpLGJbVtUtxo7surN
         f/JvfiXS/1wFx7xxdHZtX2+3y29jvOpRptyMX/eO/2tMzCrqeK64HZdPn4ABgv/vEcyi
         6Gwj+HAyvdv7b9Z1OeZwoFTcYPrjwKKbr+TDJKfE46WkCpJs9NEh0UUKuNAnZ+Y3raTY
         CwiIczJUka+JKfJuVvjM/NynbRZj7uV642V6II06kyOwdwLZ9L3vo31POV5QNpk4+IYF
         ejAg==
X-Forwarded-Encrypted: i=1; AL+hErGDq8WH2qjSXDcKM9IRq+t6TgVd4cRaWJzlSz1S/qPsRzZu9zs3uoQdFtwji6E0LK3df2AuaHKWsRyO@vger.kernel.org
X-Gm-Message-State: APuU4Z/RlWoR8POtqe2GbdVb+SxDqDGwbK/FIaRG0UZSqaa9OwCCECSk
	toyXTXogIjBDpyUGToHCGSjraw4uljASzTaLYtI2jRwrnlg+7tclR471
X-Gm-Gg: AZFdTZfkjYlaYNvaMmwwxX4pHYFJ40MJK+cJOs+LW6hvvmkIeBIf74vyLOEig5o8d7g
	zcx0bLbl1Bp5TQ0Gg4jOp6Uz2iTf8H3K2ipEiq8UGEgZCaBIQ7yG10BGJUc41xYIw1Lyr5taeoq
	GZ73J8gNfv9T218r0AVKuGCOOY4Yl2Gp89LLrPmey5HGiosK9wiFWmG6adcj2ueamL7BSPv9FQ7
	19h+o0aEBEztxc627AibVxo6UMsHxrCr5xLimA73O41JVoZOoem519kxrev95j23zdCgMLM2x7C
	wkdCi0e9/5xeU16Pr+OZIEwD1MFbn8dbcPnCk/fiSRVY6pMgmd5zoP25sxzWEnBPva+eIlmYwgd
	YEq21t8uLWoVSWkuJCplWhRttEBackSS55qy8SSAOAAzmPqA21Fpau+MvpCEck5yXIg+LQESora
	53bh3wznfyTiab1eZgLXh0vlmDV1y9ORQse+bVZ5xw4H99eQE7y8zBv4Zogbm2QusNWUcgBZIi+
	xeYGs7tkjddzf9VyA3rlyxpGQ1Vcd8ZSC31pndof4mKYYGJsXuXnEUvo3RR7KMUWDxKhRsvO0dz
	VkZYtmCoaa0D/VW2yveYLxJTWnsDnIYVxvnc9s3gRw==
X-Received: by 2002:a05:7300:c01b:10b0:386:c3c2:a37b with SMTP id 5a478bee46e88-386c3c2a444mr17417248eec.4.1795916898006;
        Sat, 28 Nov 2026 17:48:18 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:17 -0800 (PST)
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
Subject: [PATCH linux-next 14/33] clk: mediatek: Fix MT8173 onecell IDs after common probe migration
Date: Sun, 29 Nov 2026 10:47:26 +0900
Message-ID: <20261129014745.3375923-15-akkun11.open@gmail.com>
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

Migrating the MT8173 infracfg clock driver to the common probe/remove
helpers stopped using CLK_*_NR for onecell data allocation, causing
a out-of-bounds registration due to an missing dummy slot for ID 0.

Add the missing dummy slot so all clock IDs stay within bounds.

Fixes: 8c9dacbf42f1 ("clk: mediatek: mt8173-infracfg: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt8173-infracfg.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/mediatek/clk-mt8173-infracfg.c b/drivers/clk/mediatek/clk-mt8173-infracfg.c
index fdd994736e83..2feba32da252 100644
--- a/drivers/clk/mediatek/clk-mt8173-infracfg.c
+++ b/drivers/clk/mediatek/clk-mt8173-infracfg.c
@@ -47,6 +47,7 @@ static const struct mtk_fixed_factor infra_divs[] = {
 };
 
 static const struct mtk_gate infra_gates[] = {
+	GATE_DUMMY(CLK_DUMMY, "infra_dummy"),
 	GATE_ICG(CLK_INFRA_DBGCLK, "infra_dbgclk", "axi_sel", 0),
 	GATE_ICG(CLK_INFRA_SMI, "infra_smi", "mm_sel", 1),
 	GATE_ICG(CLK_INFRA_AUDIO, "infra_audio", "aud_intbus_sel", 5),
-- 
2.56.0

