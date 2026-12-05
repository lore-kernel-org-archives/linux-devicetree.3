Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796447071;
	b=RL6ZyS+eq2B/lh2UK/RYiWpJoRJUh22BV4s1Pup9UKOnMOcy4wO82U0lwMQECtRE92/k
	 Ht0JbF/mjZM25CXrNIq/2/WFgpAQDzRy7QTbp+nrUu4k8ugwtqN6gtosQ5gofH8cPMH31
	 TQcM+Fh4YSlP1qLmjWrzyoPjNNc4BxVP26IyPhEYvCn5Jy0h4uSxMuQQlh9U/KAKqhxSj
	 gTe5/mjaubzopZv6YF6oantrn3yJS5dzoq7dcEkjsmCcu3D/wgril5oJgn6WgS+VB9RFV
	 nWOHjpixCH8+cj0X0l0EfXmMMEGazBEncjDsuWoYRraF7benGdRCduM+GgjtfY0Yxtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796447071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tsJ1szEE3q+ntnWa64ZnWn4zPe0XFGUW1A9qbDqNCh0=;
	b=r3Elu81BNmKXV5llVSsW0j33MBAErfypN1rllqaQ0l0fwx6cyG1bybVsgXbjhs/YmrIZ
	 0MHisQaORi0SnIZZqWlVwvtA3BIw3JSXB9WmFdqapnZ6IYYdMfgm80OJu9v7amldYA2nI
	 EI4F2Q67ZLlesUd8s2Z/qLZ3beHrHyuFQw5qwiblFADib8vQJ+IUxWmdU8wkZjvFkQUnB
	 zXT8+9s3LhdXF9yJi4qQofmltargvXKDjWU34oJ4uLxS22frLHagzePtsvZ3jPgt43yZB
	 TaOiLatE8vqwSYWaSOmxjbcSET4Zy6N9tQoD+OtrHHR8ZJAL+l6Ru2R1wpXFIOcm1Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HTbw80qL;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D60606A338
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 05:04:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96D60606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HTbw80qL
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8b5a6f2f27fso818912b3a.3
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 21:04:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796447071; x=1797051871; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tsJ1szEE3q+ntnWa64ZnWn4zPe0XFGUW1A9qbDqNCh0=;
        b=HTbw80qL/EdYa6YizC3pjw1VGE+IZ6YKne0uRQuStLygZ9150s19jyzVIwaPr7HWLS
         YmhSkmQu3+FLZNIZoT9lmZJWhBFmNx6eD8IPc0K0m3XkYeyhER04hmpQauqmCqWhE+JJ
         /yxnsnkS2mG1DakXQugSwb8Z4ZMlMerZjQtNOJ1zngEtVGMi6rV5q5uymcDaG51Ywq72
         CNEeeWgUtxS+rZwOGkN17QS+ognoFasbycPVs0e1czqPBgyCn7bYpGPH+SZ09h9Upiuf
         SmSNk1vc/JBGRb/zy6wHvhFZ6qpgNXZersXLXxkMofJ/ZmN2Lp0n7W2UZxjREt5xRWkF
         8p8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796447071; x=1797051871;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tsJ1szEE3q+ntnWa64ZnWn4zPe0XFGUW1A9qbDqNCh0=;
        b=dXXKxWXQX+1wskqt9A1qyHjdB6X0hz5gMO+cfLl1TQsVUp8GZoMPb/G+8/0e//vmNJ
         cDns7OIH59RFC6LkHW2sNd8T7/Xbdcz4/ZHa1lHmcLKvyyIHN947yVjpUOBHqXhTaV0W
         EfvDFN9ePklxChY4h1qGfqrjqHwgGxAfKwrlF+C8N2TO1jrjoCur4VFZt+t5QPMP8RdL
         SKrjkBTHpsKD4s4+EptPM0aO9KDMG/ZRLycmEhpO9Ee7LPBuZga4Ifbhii5mLWjO5Mt5
         y1M3GjN9H19SmnGzJyRgilf6TNO2BaQqBUl1GA/U7lAK8If+f166dwLrXwE1nRXYO9RS
         uQpQ==
X-Forwarded-Encrypted: i=1; AL+hErHZ7sDPXIyGVYJh07JYPUVDxqFpAp5+CSqhZazJpXAS8ocFzW8kNagYUY6/qxvgMnp1p4j+vIQvdxhx@vger.kernel.org
X-Gm-Message-State: APuU4Z/hPwxTTOXxwzfU02FzLgpV7vTzJf6a93ObBUDtP5/Mndojprmy
	zhYvfgrxF1UgkghZCrsEcbFj9e1ljrB8SfxCTIBufo6VNjeRuHUvWcDj
X-Gm-Gg: AZFdTZdo+DrcX9swMJKNUFUmMLjhK1xUP/mTKcEFpiRY2h/z+lkFxZFLecgFk5HIf9w
	5IseskFg9akoTqBzf8jfuGbt1Ot42mdUTy+T36v6KIsvLCqCyj9PcHo6ebbbBVg9GyZNGkzgNxP
	OVAECfkiYbI6eXHjo/F2km/nwtjR1npU64FxHLTpHRi/iQekoHK2Yc58TDqdVa4IqxV/J80cgxw
	eRmCavSLxIX+67IObjfYYb+smN65qC5nvatExuIRZuegx0PtqLeiD7V/RTclUjikibztDQbf8a1
	7/4Ek91BV8NDz/bfHgyXGLJ/RGFhvVHxxM3i8IvPyE0/iGo/5BmURjaxDS7xzVsAo8U6w2rl5s+
	WdzkmXiImQp2Wag5lD6Ajc34oh4yhzabi/j2g/oZ7Jo4OdZ/Wt/wtObsQWEHvvE8XJ6hDQzR7nw
	FwEHM5HSRbL4E2DnSr7cTexqXrbXBO3fedzgy/VOct10Wtm2XmZk67lTmbSIabpYjImQ/y6hZC9
	rWB0+isjEcBDvuig8s5RQys+iGyCCA8IZSPGgbXdzLXGwHN2cnsge7Xp/RXkFV4F8E1DuLmvIm3
	bqwXf1bBAbl1k9QXoeb2hBOL0rBOlB5M8E4dt1qdfcQxVd+OVghk1WSwb1FCCr00k54uaFqB/p9
	Hh3xPNGXboLJR9OkVN2HN0FUXNphE+jMeCstu7kdHhyvrxXaISWQX6ScocoEDe32XKr2hlSeUqC
	EK8A==
X-Received: by 2002:a05:6a00:3d06:b0:8b6:1c5a:e38a with SMTP id d2e1a72fcca58-8de2a699aeamr3612855b3a.3.1796447070739;
        Fri, 04 Dec 2026 21:04:30 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f00f0d3sm2829470b3a.4.2026.12.04.21.04.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 21:04:30 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: [PATCH 2/2] ARM: dts: marvell: armada-385-linksys: use rgmii phy-mode for eth0
Date: Fri,  4 Dec 2026 21:04:17 -0800
Message-ID: <20261205050417.61345-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205050417.61345-1-rosenp@gmail.com>
References: <20261205050417.61345-1-rosenp@gmail.com>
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

eth0 is connected to switch port 6 through a fixed link. The RGMII clock
delays are added by the switch, which is described as rgmii-id, so the
MAC side should be plain rgmii. This matches the Turris Omnia, which has
the same eth0/eth1 to 88E6176 wiring.

mvneta does not implement RGMII delays and treats all RGMII modes alike,
so there is no functional change.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 arch/arm/boot/dts/marvell/armada-385-linksys.dtsi | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/marvell/armada-385-linksys.dtsi b/arch/arm/boot/dts/marvell/armada-385-linksys.dtsi
index 58ee283735e0..3005a3afbb59 100644
--- a/arch/arm/boot/dts/marvell/armada-385-linksys.dtsi
+++ b/arch/arm/boot/dts/marvell/armada-385-linksys.dtsi
@@ -98,7 +98,8 @@ &bm_bppi {
 
 &eth0 {
 	status = "okay";
-	phy-mode = "rgmii-id";
+	/* RGMII delays are added by switch port 6 */
+	phy-mode = "rgmii";
 	buffer-manager = <&bm>;
 	bm,pool-long = <0>;
 	bm,pool-short = <1>;
-- 
2.56.1

