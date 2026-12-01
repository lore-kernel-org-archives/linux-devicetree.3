Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141304;
	b=Zqarr0r2xaNHe3I/PqHwhG4a1W98iOBbgxSElqYUYy8VtVSSwkO2vGLZY1J75eC26h+X
	 TWqfVDsnOSqovTIRmQnwVucSTBIxPEZyCmU66VTX87x7E2NzmrVzgvZnzkIk59f+uHXjx
	 fCmZgC4MPW1YEWEATu8TX05WRcomqQkGBEKfprt4iB8grUpQHpKrtV9t+siv5Y1TeUGhB
	 RO6+0S9lRSutgxDs2retvNxZs+u/OvXp3NGUUByJnr8XlCDbbI8fyzOC6aLF49/tpntLn
	 lJZFmJY7jvbj5+k6C6AwS/rJG4HYWzvbY3JJ1gbTeTv2MOkR3cKcXT3/Y40gBWTm5Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GQAruLgljT+1v3VsFEYDnlk59+zIHBYS6nlmDYwg4Rk=;
	b=An7W8WFZJa8W/GuungW5/pYh58gLy4kB1U5Cw9jWjbtKxbPPEcZe1q0o7RL+1n8/9Yu1
	 pXeLb++qaAU6F5pqOELGs2sbatQjjgvG109ttwFPZFI7KSYFsj3HA/YNGOvJEgKi+X1TC
	 nJgMnFkQRAtCn5bNthUwMWZh1w9fZqyE3O4zj1sP+ETDJYTWOk91YmykGMzdFdBrNTlsV
	 mucm67j5L8l6IdnCXzj6kQAIjnGWaEN2Cw9gKBgzd2CTlmiOLVHBkoYYrv3Y6k9K2f6dA
	 7RR8hAzAVnQOXa0AMILVNwwzhxsJ8Q2S7VgtWmZkSt0lB9KM5inv1hbuywYJhZ2YEgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=3EWwgHq1;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0637D606A6B7
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 16:08:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0637D606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=3EWwgHq1
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-862df509ccbso5996335a34.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 08:08:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796141302; x=1796746102; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GQAruLgljT+1v3VsFEYDnlk59+zIHBYS6nlmDYwg4Rk=;
        b=3EWwgHq1SxN+O0Vz0eggF7Wvfc7BmUKOX1VHY1c4PgT8VlBZ7bOtj1cwmfBuZ5r7lU
         vI6hhIX8VzGfEU2d48sAfvpiPwPIcw6uwg0NJ7StTjuoASeAiMU07LdTQE/Tbe3jTHiG
         VdKzWPxMKR7N/3e0PMdMgPaFi5YHS350ABh30d2Yy+tolfHjJxrkJV8aThG9XRnYD1OL
         cLJpV1FAjTrJDHSB3XO0UeUXR7uFv4scEAm6q/aTZ4uAOYd8Gs0HKJHWkOw4H0+A7qUn
         ZAHwk52/8+hs4V+vZ62tgyyNRUoVlGTsi891JgekBgEOk4jNWbrGJj2PfI/NRXR6QKlM
         8WEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141302; x=1796746102;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GQAruLgljT+1v3VsFEYDnlk59+zIHBYS6nlmDYwg4Rk=;
        b=IdbInjlaI/HXRSl46LjNBC7AsdvCt+UwjHWPiP0xbyvvNBQSfZCoZk6LcNdpCwOoVo
         GAxbo1z1RVH9CMyiOmUI6sX30aVeYaj3vWNE8Xsk2BUXnmT2lwq2FoiU0ZV6N1RWfnd2
         KwIYB3Jvwc3l8FC0yWCd9gG+WguOnG6Fpo2w2BqsRK+k/vUUQhoF7h/SyIs45SDWynn1
         7S0WqfQP8pDKlzdFetbWLxZXa29w0pCN8HZk+LoRLeCR4Jf7Oy1Q9FW1q0BXG6texmCQ
         LhTJxYjBOloftToYFuH0m0Dm1iU+BjCA+B5S0a9wtlOnOgacmo5Spzhju9eyCZ1Cb1Kt
         /Cqw==
X-Forwarded-Encrypted: i=1; AL+hErHozM7Jx4R7asWIrkb+ywgupLe+Y0L7Prbxob06URYggOHn3o8kPu7YgEAyO4umgaH3GMQnaenkqfXg@vger.kernel.org
X-Gm-Message-State: APuU4Z98HYJ+sJLV3WFmQvLMhiJxn9jP5uFyq2aSylTEkhafErR6hsVN
	T52r/x5XQK42JCfrVaFqNa+jzaJQh9v+BeSTA6scnuysxsBbDfBt3VAcpc5Vf/m1AnGGPS3Fjz9
	gNjg7xekFRA==
X-Gm-Gg: AZFdTZczLrwAVq2KXCH2FFVqgtwHnoYj2wJIkM+spTCNAgC5C/ZxAE1jU8Y4FLs0FDo
	LnZp+aCSJc3aezbkAGYA4dv31Y4MzNHPRagEbyWFprjVMKBmYcAJA2RtROxXCefq5vTpv1Jryav
	eTQH32UAxXB+uBPrXAc6IIEm3Xe4EMlWsub73x92sSjXb9DnBdc1igbzj+2yXKlFCCHzB8jZcHM
	klmSACAiJhqYecWWR3SWIzx8Ctm0tgICUaREQTzXUb7B+wG5Ph4FFRhQbcwOBTLkwjPa0NILRpx
	1HcnG398Bp3Wxcjfk6FWXHCYCJpACwGGP9khtUrBziGiAxPYZLcoGyWh3OQUNLnRyNbao5KxL1t
	mHlCchxkYUfD8ffqlCqYUgWstuTmp8mmk3AVm+u0U3jJ6kszV3qErc9c4zh04i3tvVhthhhErR+
	q9cwok/t8T7ppC/0ojIajI3u1e7sVZptHkK7XPh/JVZMrf+30q67PsFabDo3olGmwIZyxER9OK3
	puyBSvdFSfPUwvRsGqQ74Ov6AbcDqw+TZXj25sUsWfn8qZxNju56eBLiXckISPVQMcy/DMlgAA8
	jM5e1Wi1WnXVbAvnZn8S3HFbQVUyfRhYtN7sig==
X-Received: by 2002:a05:6830:43a4:b0:862:9239:b5f4 with SMTP id 46e09a7af769-86315a0a4e1mr40582106a34.28.1796141301898;
        Tue, 01 Dec 2026 08:08:21 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8631690fd36sm27182439a34.20.2026.12.01.08.08.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:08:21 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	arnd@arndb.de,
	gregkh@linuxfoundation.org
Cc: daniel@riscstar.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	fabrice.gasnier@foss.st.com,
	alexandre.torgue@foss.st.com,
	marex@nabladev.com,
	changhuang.liang@starfivetech.com,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 4/4] arm64: dts: qcom: qcs6490-rb3gen2: add TC9564 clock node
Date: Tue,  1 Dec 2026 10:08:09 -0600
Message-ID: <20261201160810.2422466-5-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201160810.2422466-1-elder@riscstar.com>
References: <20261201160810.2422466-1-elder@riscstar.com>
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

Add a node for the clock and reset controller found within the
Toshiba TC9564 SoC.  Also add a node representing the fixed
rate 25 MHz crystal that supplies the chip.

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Co-developed-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Alex Elder <elder@riscstar.com>
---
v4: - The 25 MHz clock node is no longer defined as inside the PCI switch
      within the TC9564.  It's a board-level oscillator.
    - Added Lorenzo's Reviewed-by tag.

 arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
index 682bcbc0b466b..87035745b6720 100644
--- a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
+++ b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
@@ -49,6 +49,13 @@ mcp2518fd_osc: can-clk {
 			clock-frequency = <40000000>;
 			#clock-cells = <0>;
 		};
+
+		tc9564_xo_board: clock-25000000 {
+			compatible = "fixed-clock";
+			#clock-cells = <0>;
+			clock-frequency = <25000000>;
+			clock-output-names = "tc9564_xo_board";
+		};
 	};
 
 	dp-connector {
@@ -969,6 +976,14 @@ pci-ep-bus@4 {
 					#size-cells = <1>;
 					/* Map 0x0-0x1fffff to BAR 4 */
 					ranges = <0x0  0x4 0x0 0x0  0x200000>;
+
+					clock-controller@1004 {
+						compatible = "toshiba,tc9564-clock";
+						reg = <0x1004 0x10>;
+						clocks = <&tc9564_xo_board>;
+						#clock-cells = <1>;
+						#reset-cells = <1>;
+					};
 				};
 			};
 
-- 
2.53.0

