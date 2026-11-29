Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916913;
	b=iDzclaSjfVeky1wPvO7IxWQxv3PPYwkwi2mkDF7UBLqiav57WPYUlPYCzMI2qMWKtLji
	 TmGeBlFNYqI4WA/xWy58gQB+OdvVRV++HSkXlb6/Ed6z9Sxj1CGD3+SGgxY9YUO19/YYv
	 npjMzdTG/b8f6AXx59V21mu+UU2skIqoYYVeiN0za89PMCxGPSrZK1AO7zCMiEzW4jHfA
	 jDPlh5kDrHQTgzj5uCVrriood3/+YIiAzowZxF/ULR+2TPoMcDnx7Sr9Zvtj/QRlWuxUE
	 qyS3mJ3g4mB0HYBvWgCVJvvqsYSkbd+Ld8QJiU7x4ul2wjSjlBJ+pssu9cmXtwehBxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=825DXXIFHgT0UVAd0VrTbCxcNkQxkqJ/JV0Zq3Vcm7Y=;
	b=yv0SFXC/ZrbM2bHY/2MmC8tSZx9ysVEUlG8Lii1cF11E3q2M2xpelNPWB2R/+GLl/S+j
	 6RKBgI/qr1oEv/b825xfK+YVDPuVT/EsNDTHryABcM9NdXH5q7xwEcx1LhT+sTwVbemsk
	 Hlny72SJFZdqLhvatEm6h35IrSnAo/Fvhqub+hRdHuM3fn1D8U49VpqM+1K0sCaL0Og/i
	 QaEo4XFbJb365KbCphx8iupk+g8S4Zx4jFWThsW39bBmf+1S6eNftXoa4EfjednvQ84IF
	 pEyxI1IveN3IgQsp0FSAWLzHXXW5fx9klK4dJhZBrwmVgZb6zg7akDUSZ/xxf1XH1eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VlTCEYbA;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C91BD606A329
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 01:48:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C91BD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VlTCEYbA
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3866a784546so13041359eec.0
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 17:48:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916912; x=1796521712; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=825DXXIFHgT0UVAd0VrTbCxcNkQxkqJ/JV0Zq3Vcm7Y=;
        b=VlTCEYbAsLuVvZTLJwavcMDHe6/dE7tN9it7/MK6zpTIzd7KCuj8M1gFYDvk7RjYeR
         9QGu1NLrb63wrMp0A+92Fkh2W4O4YlpbmvDocIzBkcsCGeIA9wjr2K0e5R23nYzNSV7/
         OvtfpgS7oakoiXK6Vq5hk4iqca5yW6reTDh33g0AAaYe48x7xYZ2vT9DvmREJpPCNQa/
         OLBnbZEoPAKNJUog5YnJTxUKEEGeGeWAIYf67P18Ad7IzMrBKxWq2by+d+PIU0lqCJoC
         xsMua0qQArnuvM7DLW6Dzrp/dyVjLT89me6aqnsn7HcOYG56QpVJxhID8TKwwpOe5q0A
         r7sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916912; x=1796521712;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=825DXXIFHgT0UVAd0VrTbCxcNkQxkqJ/JV0Zq3Vcm7Y=;
        b=hX9/Qg+l2IHirOAveSAMOSAoPlWJb8v5AE4Mfld2FfrZd+7viXxaWzoa6qyuOSX94k
         y8CxL3ZIbdKszvN1mjnRpf9UjNS+S/gWVRvs0oHuQhsF0pwDGMbvt+wZAohYBkWu5M74
         7ZvKtIlG0JmkXTS8NAvZRVZVfjgqFM8bk1cC0nPzMJMCUk2E788R1ml6ROFjPGTwHr4M
         2gEZAao7AQ/Ift2PzNQ5FSOGvPwr2m1MnCZtOJ9jMgYDvx++GJcOdt2oh8k5IiTL8bj5
         edYjwnO1ezEXk4HLoMHj51ODsta80WCwpCmQRP+ipdVdEnz6nyXjirOs3pAyEvPLhgFc
         CRCw==
X-Forwarded-Encrypted: i=1; AL+hErE412Kwcw+mH52igLSgEzx6C6oJgoqeGm1dOCaciL8bHMNhuMvLQNzOOpTrvj/OEovTKTOuais+mLUp@vger.kernel.org
X-Gm-Message-State: APuU4Z8LNzk3+7QULDl/v6azbOGE6/ZSapX241a3Nfjt9kN54YEBIjIh
	itJvA+7q6gJdMXH0etNJFZXUyh5N2RWTRVxqFgCuKeaz/BncxftdnTxo
X-Gm-Gg: AZFdTZejyTzrUx3HdNyj43c80tj2Babj8jiFIbNYE1BUQPbUb5yOFaJZ1UbTbKpq9FH
	zrK2n1MrqofnXsy3bgjcWXbA1ubowJo0SJzQK8h9N0ce7haoGa8mZSfhJrp8kFANwBFUPiBWXGt
	vUUHtcVTjznCwzLTVqpqULXfoSJxngB51CvnJquP6hRIeAzqV5Dekjl7rzP7JhlAOVBmbRUXAZ6
	GdHBwtl84WLq/NTnbSoqdUl0VfqJOKXp0B29b9KJR+a2eL3u1FcYb+d/HmQWAJGfrpGi4zqSdVY
	XY7l/CUtlAnRBnknXJApxZluEGCx+pcKQV2BuRw7tQIMGIjPWg2LAn2t3hCyUEJ59guZ5c2A2xN
	/X3BHUZ4hy9c+UGDoeDVVIIp1gk/NAARKTMff9NucFCfGwAkTlHgqU6d1T59WWIJe468+63o7GF
	LFuw/OcMslZBhCQxUlXhH420wRAD/0KXtPxZhvvhnGGU9pYwqjjOP+RA9mOqgNSWAWtaA1qb2U2
	pB/4GanL8C8jViQXPkuCh9w9VvT5SaC1+K5IUFK7AqQnUZZaFPQvVRZEfCcucoXExLJAs4hJQqa
	RRW/F7TQ73mRerxDIDUlAtde7n+W0jGS94BnL3PiuA==
X-Received: by 2002:a05:693c:88d0:10b0:386:b894:f6dc with SMTP id 5a478bee46e88-386b894f8c8mr17926877eec.2.1795916911922;
        Sat, 28 Nov 2026 17:48:31 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:31 -0800 (PST)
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
Subject: [PATCH linux-next 19/33] dt-bindings: clock: mt6795: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:31 +0900
Message-ID: <20261129014745.3375923-20-akkun11.open@gmail.com>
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

Remove obsolete clock-count macros that are no longer referenced
by in-tree sources.

Removed definitions:
- CLK_TOP_NR_CLK
- CLK_INFRA_NR_CLK
- CLK_PERI_NR_CLK
- CLK_MFG_NR_CLK
- CLK_MM_NR_CLK
- CLK_VDEC_NR_CLK
- CLK_VENC_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mediatek,mt6795-clk.h | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/include/dt-bindings/clock/mediatek,mt6795-clk.h b/include/dt-bindings/clock/mediatek,mt6795-clk.h
index 9902906ac902..b35ae3c27d61 100644
--- a/include/dt-bindings/clock/mediatek,mt6795-clk.h
+++ b/include/dt-bindings/clock/mediatek,mt6795-clk.h
@@ -135,7 +135,6 @@
 #define CLK_TOP_APLL2_DIV3		124
 #define CLK_TOP_APLL2_DIV4		125
 #define CLK_TOP_APLL2_DIV5		126
-#define CLK_TOP_NR_CLK			127
 
 /* APMIXED_SYS */
 #define CLK_APMIXED_ARMCA53PLL		0
@@ -169,7 +168,6 @@
 #define CLK_INFRA_KP			13
 #define CLK_INFRA_CA53_C0_SEL		14
 #define CLK_INFRA_CA53_C1_SEL		15
-#define CLK_INFRA_NR_CLK		16
 
 /* PERI_SYS */
 #define CLK_PERI_NFI			0
@@ -206,14 +204,12 @@
 #define CLK_PERI_UART1_SEL		31
 #define CLK_PERI_UART2_SEL		32
 #define CLK_PERI_UART3_SEL		33
-#define CLK_PERI_NR_CLK			34
 
 /* MFG */
 #define CLK_MFG_BAXI			0
 #define CLK_MFG_BMEM			1
 #define CLK_MFG_BG3D			2
 #define CLK_MFG_B26M			3
-#define CLK_MFG_NR_CLK			4
 
 /* MM_SYS */
 #define CLK_MM_SMI_COMMON		0
@@ -258,18 +254,15 @@
 #define CLK_MM_DSI1_DIGITAL		39
 #define CLK_MM_DPI_PIXEL		40
 #define CLK_MM_DPI_ENGINE		41
-#define CLK_MM_NR_CLK			42
 
 /* VDEC_SYS */
 #define CLK_VDEC_CKEN			0
 #define CLK_VDEC_LARB_CKEN		1
-#define CLK_VDEC_NR_CLK			2
 
 /* VENC_SYS */
 #define CLK_VENC_LARB			0
 #define CLK_VENC_VENC			1
 #define CLK_VENC_JPGENC			2
 #define CLK_VENC_JPGDEC			3
-#define CLK_VENC_NR_CLK			4
 
 #endif /* _DT_BINDINGS_CLK_MT6795_H */
-- 
2.56.0

