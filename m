Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860709;
	b=jQiV5tfdLkoRtrHzvBXlScX/N9rQqDibVo3o3yv35B4mJf/wjzKG5NGdUq/OoFDFgB6k
	 XGe6DzusML5zj061BKc//v3zBpqERUp1j17keCboydpBa73sMMXCYL5mq75Ok5EsOnFKB
	 sKkyOe9ps/sMPiNJqWuThO2ITAOkdJVSGc3qklK6RIPAQSH0ujxucGvJn9FTbX50BVIOa
	 MVcNHl1zCYL0GSKuE4QUs0KOp7IexwYr8Buocfp7cQZOj6Qnr2krVmPrHamVQNjncJ0KB
	 fXkmRum8jkC7h+9Vxvt/vSm6yvb9miRkqf4UmEBUDXS8MV6Z3OvmiFe/77u1EPY8mfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c1zs1nCd3sE8ky+sZqvJoeU3t8pHZipbZGObAQlV7oA=;
	b=cig0lScT6ukqC49K2yCCmoHB+B5qghEG7yi8D6CQDqkZNIL9Vb1XlZ5W+rPkki99vR0a
	 pf1p+Kwm1ay9Td6goR1NE2Wa29p0mbSxCgtv6qXAE2QFdRop0yR0CXVa80LbP5tqMcgS8
	 SrfvDJTu55e0RT19jU+rO7TdvFklbFMT5yPAJeanGAoPOLZlegMrKYqON1E4l+5rhlrd4
	 E5YLMdKUQJ4evb7YuJRwdXpoRgMvUCS9mcUwO8ogsXzP4FS/jr5YU+XX+NqksxYnq0GMj
	 joMsElh7g/rDjYb6dexP7ug0yjCnKzse5hF8HrVHizN81rvYF+Fk6JPZGWBh6eW/WNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oX1KZAAU;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E236606A6A0
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:45:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E236606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oX1KZAAU
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33fb4680717so8965778eec.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:45:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860709; x=1798465509; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c1zs1nCd3sE8ky+sZqvJoeU3t8pHZipbZGObAQlV7oA=;
        b=oX1KZAAUoXTVxWMfenkCHUPKp2r1aKb+ldcosdXha98qew+zrXWMKJxoOQxBguGxnh
         7fwbEZKEKi3Uq+dUR7xmTU7kimVwW5vEjslVRIEQgE8f9p4/InEr/sbsLs5DLidW+5cS
         Be8z/beX7KHcN/cXk7eQM/WUgr4akbuw4hgkWx8+TkIL4HUbZHcKlOCqISrHa9Q1VcPI
         JwIAeok6/5OD//jrt2F81Z8RT5n5FfBDZulwzs+qjdyerNQ9BTaveP7gXh9l6w3Rz8aw
         OhuZt6yZcKiq+h1X4i7+csg9WSLX4VfO7/Rin690R8Mdfcrbk10c26X0QMVg4czE15um
         Hm+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860709; x=1798465509;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c1zs1nCd3sE8ky+sZqvJoeU3t8pHZipbZGObAQlV7oA=;
        b=TkF499BBkxM8QCS3zyrrdWLYx862TuH1wQhn3IdvGv4PmGDTINpv44GJy6leRxXy2j
         TiHhfTRpdeyBi3nbRAAr8gT14ucNJNzTLG0QeLeYydyLBOhHyu3IIwrIC9PDP/x63i9N
         5hiaakidzY4hPBFyM+q8JitQkYhhoA8NtDLpeayTMrkCz5sGVhJsGS0plCH2S01b1r+X
         GAYwLPVR7qQosCbapaHy0RnRp4BVdeQg6fu24WsvHh2fkMb2O8y/+J4Yqp5Hi/5UX3eh
         NOW12f8zrqNMm/+XVHTgHLlci3f0quKuYS8sj8wLErCBl5oevpg3j16WHvhBkwp0OxKZ
         9t3A==
X-Forwarded-Encrypted: i=1; AL+hErFJ+7emW0YO3U2zCz5QEPQ5GFyhHkQeNyLH7JNrEp9wc3LfLhYp99uQnrLnbz7+Z176FMUDIvg63zPi@vger.kernel.org
X-Gm-Message-State: AB4q+uGpsdeCF7KIziYylKrH0N8SEDxiCV1oXBz7+luWn0i992kiqH8e
	cXxk8grPgkmbqnsgpgC1icaP7iD7DqmYg7+2txGoEBsn9HeYkEnTILKC
X-Gm-Gg: AZFdTZfevWxawD2CtBQDbIwbKh9rblDoGnUKnmVSnHCo+ugdfo6ZkHCwCFFGNdurIUF
	LjLODNC0Yp4ky9be/aIDHCfwwiRvxvYv4G6rpwAYl90ZdR/PiN/t6Z3pqys2D/1JwRB20/QkKWv
	s6hveztwG8wd0lhAlUU8bBZlWYJGhUqgIXasUT+OFyqYPeyiOgZ2kaW45an6qsBdkOdpydTNGSa
	JITuHIjVmAo4Hj9BZu3jHkn2dcchgNZBk7C8MyiMGTMVDcQFFv19zc+i1xvpXm+7rh1eXUyYTMK
	31KGdOWI9kRvHJGj6hF+KRT8x/t3vcBeF2dwyKa76t1cnLomfC9CGKVoP8pVDvbRV8zkpPJHCsV
	HrqJwRo23xWtoFbWORfT+sg6MloUSLgr9qUxUPdoJLX+Dpu6V2CZLr5prPxs34YgkGOsNqXuhV+
	spyg54X9hAJLOIbNAfl85JLx3i5nfpTmPGD+twA9FBy0k6bTbl+q0+QuPmEkfqy6SiHUb6U01Ne
	puW1+AiSukQM/AFPuBh5URMdv3ZrGWIjyaP9WLhUO6ABSXPOaMHku937ows85pzXRWWc47a8ssa
	iamxBU4AuS+cvErv6W7v75n5pqpDuaON8ro/4PbmCAtOcGptvgQ93yguh/Vc+GQ=
X-Received: by 2002:a05:7300:2d06:b0:38a:bcd5:59d with SMTP id 5a478bee46e88-38abcd506acmr4861904eec.20.1797860708652;
        Mon, 21 Dec 2026 05:45:08 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.45.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:45:08 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ryan Brue <ryanbrue.dev@gmail.com>,
	Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Jianhui Zhao <zhaojh329@gmail.com>,
	Ryder Lee <ryder.lee@kernel.org>,
	Sam Shih <sam.shih@mediatek.com>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH v2 12/18] clk: mediatek: Reserve missing MT2701 audsys clock IDs
Date: Mon, 21 Dec 2026 22:43:56 +0900
Message-ID: <20261221134402.3672780-13-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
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

Migrating the MT2701 audsys clock driver to the common probe/remove
helpers stopped using CLK_AUD_NR for onecell data allocation, causing
out-of-bounds registrations due to missing dummy slots for
unimplemented CLK_AUD_ASRC11 and CLK_AUD_ASRC12 clock IDs.

Reserve their IDs with dummy clocks in the MT2701 audsys clock driver.

Fixes: 0f69a423c458 ("clk: mediatek: Switch to mtk_clk_simple_probe() where possible")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt2701-aud.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mt2701-aud.c b/drivers/clk/mediatek/clk-mt2701-aud.c
index 533d35614661..54659bc2e3d6 100644
--- a/drivers/clk/mediatek/clk-mt2701-aud.c
+++ b/drivers/clk/mediatek/clk-mt2701-aud.c
@@ -82,6 +82,8 @@ static const struct mtk_gate audio_clks[] = {
 	GATE_AUDIO1(CLK_AUD_ASRCI2, "audio_asrci2", "asm_h_sel", 13),
 	GATE_AUDIO1(CLK_AUD_ASRCO1, "audio_asrco1", "asm_h_sel", 14),
 	GATE_AUDIO1(CLK_AUD_ASRCO2, "audio_asrco2", "asm_h_sel", 15),
+	GATE_DUMMY(CLK_AUD_ASRC11, "audio_asrc11_dummy"),
+	GATE_DUMMY(CLK_AUD_ASRC12, "audio_asrc12_dummy"),
 	GATE_DUMMY(CLK_AUD_HDMIRX, "audio_hdmirx_dummy"),
 	GATE_AUDIO1(CLK_AUD_INTDIR, "audio_intdir", "intdir_sel", 20),
 	GATE_AUDIO1(CLK_AUD_A1SYS, "audio_a1sys", "aud_mux1_sel", 21),
-- 
2.56.1

