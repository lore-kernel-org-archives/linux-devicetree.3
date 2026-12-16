Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437586;
	b=qAAUMEVAipjZsYXmBLCBuviqPftgE63QJkJWX8J/XqiTrcjW1aCQ+ttFw2bzgWn2pPgv
	 cFVJ8z6QRev/Z9yiVgRwBhI4153MNFAZZEefJNhlaF5V1WH/YzQg7J4HUhvPltucrY5Gq
	 i7/wv822WwvoDBS0Pt+7dCceMdoYPlt+0CYewbSNlvhYDugRjpV2BlPG2Rk2QAcpP05LH
	 32JQLr2D0NXgXoAXrBVPE/5m9Zjg8CoWt/bW//gCx0YPyYyVzAV2ZqfbcslUB69fdUEyr
	 /Yfh/DsxZpvOYvq4y4qn09i2IFNa33rg12957qzJcLVdBQ9zTCOrfEub3H49rroWRMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437586;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UlibIamAEI7F+rUK+O4rmmzr38tGs0CKvqXfVEOYTwQ=;
	b=5MSmLpkRUs8pvg+jyEYn3zH/V40SJ8U/3XSDEqD7hTwCCm4o3eQtydpojTFVo6AmWBeJ
	 yeyMy7w8+XgBAsp8a5bnJbCqxuCKkiNbXMTFY7WH730ecpgiuOnTXS6/PER0OZj6e9kLI
	 E0szLeMm7FR5Nhxvd8JNztwDNxkz9XsPvwTg1Ol+dZfp5LPlWfA/+rr3WNZfXm++ke7Mx
	 66VOAz7PUOnyAZdD4rOqRAXbpzpqqOoKv4/8WRYSrRewmhIqFZVglQqVWxMS1GTj/dniH
	 CaHC8cecbnCfbxDh867ZIxlk+iYeT+8a8KOQicfaPfk5oH+f1TcNSex0mwZQr2FxyNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E6CD606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E6CD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-491846221ffso1542749f8f.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:13:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437585; x=1798042385;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UlibIamAEI7F+rUK+O4rmmzr38tGs0CKvqXfVEOYTwQ=;
        b=XW7x1J2rRLT3Wrh5/9hPogUhJxPuDVyrBgCE+BAl79Dt9gQdaFC6uk3kqBKbRPVvy3
         5S/PBpyGkbJWoloYC6K3WHgtq1zAEKLJsqGA12nsF0EhtwJcsWhlvow2Cs+HgZsk6JXf
         go9S9ytTUU49myCsvVvFvfWV7eF7xI/WHUCTS8tOYvBGj0WtExh6w1x2DeMgLK1ftVWE
         HdD5QKEPHJKx1vFjvrGWvncplDNgJSqUSWzAPy6+m/yRqqzhRtXC/Ci6vg5d+rPhCz+B
         PEB4t7ZkbLvrkDKW6ObP8B7VhzukQ0dRx170hiUL7/zhuM5V2K5dxNxQB4eu5f/pMbuc
         /xKg==
X-Forwarded-Encrypted: i=1; AL+hErFbzOtMPD7qgRSSAsFtDA66SVRPFfVhL9tnGIAyeaF08j6L3MdUpBPPODhYxvm3OvoSDL72oJ4hSsMR@vger.kernel.org
X-Gm-Message-State: AB4q+uHu5rFVXRp88Jo4CR+BhpYK9QYBPjr7mUBbdmeZHzt53pFjO9/f
	pmbJBL4DTMcxF6qIc4hZbHiymv7OmUyZu0sBbIWjomS+O1dustH1XfHe
X-Gm-Gg: AZFdTZfkB7plfKP5uJDnRS+CyIO9xyOpmpwCOiB+pqW/35jOQyvTRZenIIL9gjF3Qyh
	pzkZP+vniXdDW334T8ys9l3Hw2i0DZWBN11VO3xDj0+j11atscPs4G96yOek4VBwY/+5fWVlbhl
	qB6fENhXVruSX90Ye0lIBQDp5lQiuz5buXLeNHqdlSXO8Jleiuhz7qgWwXuFjwu67UvyAshF5Ja
	rspd9B0jb3FFO/umwChRkuqlV4WR315C4ovS6dUKcIBgST0lDVww5tn2N9wN2+Er+93sEi+0GEx
	wP9fQD25Tr6l2P2JTtadNrBDKdkj8Lb2IsTLeeK2p3TXG2yDMG5o2os7ErFOKyO0YREtx2NGWR1
	GQQTv61QfCEdlrlR4orH4xhktd3eDQ/HKHlx/xgka+ZCZu8Eu7+TSOXpwghfclTrm0cHtFKR+vH
	ylBgJ4VMFLaRvY81oHlO4Q2GRqUYPfX18uLdsA9QFoMjSz5PcPwc510VavFQ/dP+mE3KfAeReAH
	md9bJCzHKtJx0svpFXFol/WMdsRjSS2HvEyxib1qPM7BABRCevLe1dMNEi7PzL81TzGg181zkAS
	qrXFS1XnOkMp/XBW5Wrr7RgZksCa7aIKU7Wqmf2T1oluTHqxZqymgeSCl0d1X4iCG63V4DlBBhT
	ml7XVVloSUEcwAOoHWKtcOhVxAA0Rrmm/SszghK4n5F5BodA=
X-Received: by 2002:a05:600c:4e88:b0:4bd:828c:22fc with SMTP id 5b1f17b1804b1-4bd92c7787emr59921455e9.3.1797437584467;
        Wed, 16 Dec 2026 08:13:04 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm146677675e9.0.2026.12.16.08.13.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:13:04 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH 3/3] arm64: dts: amlogic: t7: add the clock measurer bus clock
Date: Wed, 16 Dec 2026 16:12:58 +0000
Message-ID: <20261216161258.1715473-4-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216161258.1715473-1-tanure@linux.com>
References: <20261216161258.1715473-1-tanure@linux.com>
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

The clock measurer node has no clock, so its bus clock gate is turned
off at the end of boot. After that, every clock in
/sys/kernel/debug/meson-clk-msr reads 0 Hz.

Fixes: d0a92020bb87 ("arm64: dts: amlogic: t7: Add clk measure support")
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index aacdd0db1ca2..a44fdab1cd97 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -738,6 +738,7 @@ pwm_ao_gh: pwm@32000 {
 			clock-measurer@48000 {
 				compatible = "amlogic,t7-clk-measure";
 				reg = <0x0 0x48000 0x0 0x1c>;
+				clocks = <&clkc_periphs CLKID_SYS_MSR_CLK>;
 			};
 
 			pwm_ab: pwm@58000 {
-- 
2.56.1

