Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916887;
	b=LsMOUNZVgUu8dMSlHs7/U1RtwpDCecIwDodsqpAasFMGDIb+/dss7/NZFixEIcb4EXTJ
	 YZPcJV2hRol99rDPmw2VvDBwd51cQ4Yi7Q3oz5OSlfu3DXLpIi4ISOOdfywukSC6HRtwu
	 sP+PXLUbQujWbY2H6fulI/yf00LckxbBNxzpVE2GnHMT+Ku4RmgaXWlJWAlmGkaAH+76o
	 coBUvZwptgUNAH0hWolqlaC4D80ZAWRsG+9vAtdfWYG8U1EjjXdEYr6o2HxBWSaXNDQBb
	 M1L8dMs4qQL26JBdqPFrT73fLLNTj7hA3qF3tJrdPIgdYPcrS6qjw83ChD1M2qguxcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+9fWBD6js12X5Dj7NrUAkvd/lsc4Cts33izoloHwGO0=;
	b=vMX5KgW62K66ksYHOXI8xYDIssWMK7GQlf0J/di39jrDAAKUPzXYkpXwKSs+DblGOfGW
	 b5kpJB0oxoP74fkMA+Skxw3Ik4rBR3yuyBFbcootA3M8ISx76za5QPwixDqnocdJbtqge
	 l2sDmkuLTWiyOSsUqopb8HnWrcrr7dAsVPs+a0iGTGoCvjXjqveNtAOqSyS+yC8UCmx2K
	 Zs8jOqVDCKpMmYHAQmG9E+7ha9cY4bom7NM8LGhB7S8X8aNgQAV089MEWmImarfXcCY4S
	 t18cLBgcOTzhjyCHdpv9h1HygbGbuJqMkDDKktKh7mdywo1EeXEjTalRZG7hqgQctUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UWRGIPkI;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECBA3606A333
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 01:48:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECBA3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UWRGIPkI
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38431138772so12311342eec.1
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 17:48:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916884; x=1796521684; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+9fWBD6js12X5Dj7NrUAkvd/lsc4Cts33izoloHwGO0=;
        b=UWRGIPkIuozW/LU2urNatEXcg58DKty1UUNRIz3m/4gq7Lc7d6oyNUstLZpYwBj9N6
         r5nYQ4Mzdu3/UKlhOHze3N3i7hyOl38Lb5IG26lFD9XlBXbDTvuWajvt6fEUTIWAHhlP
         wPPN4vhazWSRvED1R/R6iYhmjhtpiQvt/hALNGasKG2mQ/eA2+c68azBBahZn/WbvtMg
         RmkT4hSg4QBK2eikTzjSZHuGt7xHrfeBIFNe1evBT+TjJq3uFU5LcuHV/Lybm4nFEuOs
         xUptwLYzM8IZG0XTdTg5PewRRCwXJLirYbyNYcP3VwXGVOJQ4viYsorTkJQJibZX2cze
         lvTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916884; x=1796521684;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+9fWBD6js12X5Dj7NrUAkvd/lsc4Cts33izoloHwGO0=;
        b=N4JmmrNDQ9R7aAWJ1HyPO3M65ATDZO68+Nu9RwweWsEcNVZyDbhhN9eGc8r5ltr7IK
         +R8VuDb7bLYjgKnGfG0rcwfW/ikgkRFKRJ0EVMzR86hBbbWKvAKy9pu71zn9Cs4p824O
         9O5+Nn0EiydQbMo0o155BUS6+qXAgF+JUZjYdDGw5q1cfAUn5QrMjvI7YRW9bv7BJgpI
         P9TYRZ1I7X/OYqLFq8cB3pkLJK/+Qze85/ZoZn6qendGX98nYvA94GrV++dCYrUgnVna
         rpDH+G4/lfGj331sBOwOx2CMl6TtKtv7oUwuav24Kxiq0raee5igI5RmvK/l7FCuNw+e
         d2ag==
X-Forwarded-Encrypted: i=1; AL+hErHHzTGw8A5Zsri686uWJVeL25U6oiSJ1KTzbl33hzhFYmG+9PdnWx8uK+dT7hj50QRxCGEXjS82jCx3@vger.kernel.org
X-Gm-Message-State: APuU4Z/Ok8IyZ+ZZDtWlMkDhwzAlSCHX0MclfHLY6yQU8I/NUgy8MW8o
	h+bumpHm2+iR2PP8pnESxcizalAlaNdBAanP2Jwwf7cacdrU1IE718BP
X-Gm-Gg: AZFdTZes9/5oHI25eVY/EZ8VA/69Rtuc17G4b1RdBr0rqL9DFTrqjUThCdKMdby86kb
	5MzlJ1xPvvhGh3KY6RAcS5UfGWOFniHbuAnUb5GmOwKTP6UkVLjND0duNRLSfLMZ2DL3d5GoorX
	Nqbz3YuPR+fVIX3jXXaKVg3HTCZ6qISVkF2OYN0r94nFKy7rSF45AR0uW6NaMwEeM/vEkva/dl4
	BOvEC4D0XIRP43bt2Nn8W7aLu4n3DEF/cwNa6KhmnUNISqppmL+K4ji4UfDgK86a9de+1Dm/WSe
	lbzwYn+rVQ/3CxKs2Z5w7SN495QsnxaYJ0sen1Gvjv/xGd3HJikxNVLj4qKtGopvd8r9f//5u8/
	1elOvzql3gz1Zyo4+ijp63lesq4Dp50BT8af7DSwkXSkdQiol7ippmrQsKNhZB5k8x2CKDGXMC7
	/E/gXap9Z5IFOMQhch6c7nhZPPxsLcYWZSmpVU/DpjKaYpcn2/mdrIXxhutxynbzTdb7tCOf/6V
	xczfiK0oc2zWnpwco297kAvY9ygYNwxIR3xGYBZVoQxYviYZ/IJpCu4YrRIcNlJEM3m2D/N4iBC
	tfpDFya2qxd0uVbmYLcIMlOFg16Os/twloFhePP0Hg==
X-Received: by 2002:a05:693c:69d4:b0:36c:a154:db1d with SMTP id 5a478bee46e88-3856c6b41eemr28013008eec.4.1795916884067;
        Sat, 28 Nov 2026 17:48:04 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:03 -0800 (PST)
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
Subject: [PATCH linux-next 09/33] clk: mediatek: Reserve missing MT2701 audsys clock IDs
Date: Sun, 29 Nov 2026 10:47:21 +0900
Message-ID: <20261129014745.3375923-10-akkun11.open@gmail.com>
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
2.56.0

