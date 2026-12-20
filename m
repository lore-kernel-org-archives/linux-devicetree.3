Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808394;
	b=h/e0jax8pM9VZeZ/Dy0tMjWYX/rGOiv04CskOcssEpXXGHV+96ESjwRN2pUg6fhEjpEH
	 pCPjMCOFJd20sOgHvJgtUKbX0IVbmVTzeqYKDXjgtP7dcn/5BoV9pZlIKq235WjNY4FcM
	 5suyqD5Tso2ezTulHD/UCpkMNbG6fq6DXkjtgdeTH/QqMOI5xPu+7jFfahAMJiXSKyp5h
	 SzLfI+yS1Iq3/j8qU491saa26Pjv+Pb9mKrG+mdqpHKgmp6GUfECcC1W+buIVJF7UV79t
	 Ou4ayTf6vJAgKr3X/k2PMNNr2BJkCxOc/W3jPeW6MjOfTisTiWXxCghOQGfvjtDjJLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
	b=dN17WjOfZ4dVDcli6vLX1nd0J/SuJKDVs8vf2wnFZNC+Rkx4eADzAL00tyf3pRTHgihP
	 LOACmluQIi0WCX7JpHM4jzfUHOUsl+vMZ/7MJzxZiAqSvNYQ7ZgOtB+LD4nLBH6DAaEt2
	 DwbyjCBRG4PfBPj194bL7Lr7LJNPikXmKQ/LOfOkL+YVNiY4oMoLDYedT0FlxDnVizCRC
	 5zyQViwW/TI+FOBHZjkXwFNT1m1ieTf1KYRYzFWxuXoYhpfow31ICXA66u4TBHmZfaqGA
	 J5HciGSSUDxhiYRYAQqfSIzGsZf8x9dr8clukoKn4dXbluZfdmsBvJJT+RaQD/gIi1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gPN0HLce;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DAFB606A68F
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 23:13:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DAFB606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gPN0HLce
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso280073f8f.3
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 15:13:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808392; x=1798413192; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=gPN0HLceZg1oAGRmEVsCnivMGOflBcCXv/af/1zciOdcF5cyPAFjELQDsgssEH26cx
         fDIY+bvLLSMkgU4f4Yj1Jdsno12rcUQB16C9bz41mU7sdZr19Thu9wz4lkDWP0qP9DVg
         xSSDLzDFnVyzxax6m8SA8HyMlvp6NXRGZB3jvPk3TPs1vX90n8A9fZBhFuPPnIv77Mgf
         rG3DAFvhBMa6jgn2mAmY5CgeAZd4eEi7LjYMYz0BvByi0/3rkBeOVH6SSLcDKX5z+hkM
         MHV8UIhvCTUj2M3/bkbrwLf8UeG2BT+beE9XHzFKJF3LiRwILW6/vKpCwkRCjXxMH00H
         9dvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808392; x=1798413192;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=dRJ4cMgLkN2+7K9WIfYx+glIgRAKCoXyT4OjYq9td3/zmeXJdJBIQo8yRU9YKOIVGN
         YNCdkcCkPGJ7kJJZQYB1xviajS5B4txQXSiSwJqvgls4O4EIBsj/XcGg4vz1VOyVhswc
         eXIxSwR6UfOmu/GSrhdq4bwDU2XbG+L1BtbfmFAuCdBJwyrl34cypKHChc41L3/b+iJZ
         IaAzJ0Xt13FsqVPpOScDU+qrBVuM04MYQIpn5fpmvMy1nHBi8idxSPSCNfuWVaZRIk4H
         vpUv/HtEIHm9Rv7Ak+pBZ18QCf2jYHbZdHWcca5h9b04iSke1CBDkhhp++JHxyaJReAn
         MPqg==
X-Forwarded-Encrypted: i=1; AL+hErF3j2IqjjT9x3u8s1mo4ygnQwE56ZaN9LCphorGXyqNv3CF+pMhyROP5Au8MaBn/RZYwPi2eMzBApDY@vger.kernel.org
X-Gm-Message-State: AB4q+uG0EyqrEPxV1Y7b1fOSBVIe4yU/I5cax4GOJ5c5M42OUdByofpm
	dWQNISfuhAct6mbT63eiSAAUWtM9V3AAN/pzBCcZdWc5NlvflT2O/lL+
X-Gm-Gg: AZFdTZfq8sdbjmXWLK038AAdQQMCqxzM5P25H2db4GNs6aH4DQ36nUg0VNvRjK7Iaug
	E9POF62c4BgH34f7law2lnbBqZ9b6CLYdqX/FnoE4SntdbtyFAzJvpfWlvlZxHIm40g0+B1P3wD
	o2rMh1AuXVHgnz/wc4daRZnaR9PT7V0JODNg44F81rg2yDwgP31FzfeaeWBl5V9coCTD+UcI7jr
	3S6l7xTU3LfeVLxFdFLw5Jp2g8rMqj1fzXBYleJ3TjTWvVUcvSxmJ/DSauafCeefk8z4mFsn6Oj
	H32Eln2q07nWudbr3iogYywm6WhUw/5PdRTfesQbkLGuzvm0KucAjH3rvy/njozUC+jwZKHwK4i
	pmRbvPfcV5IdrCyGP3fkIr8TSR2NSWPbSapFcC2PrZG/K6SZx0EADPrtlKiXCT+zdl8JuqvvWtd
	mHVj/nbv/lxDr2CdlLimWe+dCvn+R3SVEkDV4pwyXDQW1p2T4p+ncEyRePudNClNSujIteyPj14
	E1lMrQnQ/bCNB16CsUfFm0g3zmtMxzJTHXyw1kYRfNJ0oc0Yv49zBStYdbpqLRUuC81qLmMzDv+
	53Aipfh9R+G38UHDWaPpkk8KMhpDG/kKTjpP25rLNfkxnjFNciaxXj0khyS8HS7iu3j2BZHA7ZT
	2Up7PiKl6j71HaWGmI0tMJ+xx
X-Received: by 2002:a05:6000:2c04:b0:4ef:db55:68cb with SMTP id ffacd0b85a97d-4efdb556a2dmr1460498f8f.29.1797808391974;
        Sun, 20 Dec 2026 15:13:11 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:11 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v9 03/13] arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
Date: Mon, 21 Dec 2026 00:12:58 +0100
Message-Id: <20261220231308.40951-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261220231308.40951-1-midgy971@gmail.com>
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

Enable the NPU and its IOMMU on ROCK 3B and wire vdd_npu as the NPU
power domain's domain-supply, so genpd brings the rail up and down with
the domain (the domain is marked need_regulator). The PVTPLL compute
clock is brought up later by the device tree's assigned-clocks.

vdd_npu's minimum is raised from 500 mV to 825 mV, the NPU's operating
floor: the bootloader can leave the rail at the 500 mV default, and
PD_NPU must be able to power the domain up from that state.  No
regulator-boot-on is needed: the RK809 supports state readback, and the
domain powers the rail via domain-supply when it powers up.
regulator-enable-ramp-delay is an enable time in microseconds, unlike
regulator-ramp-delay which is a slew rate in uV/us, so set it to 500 us
(the RK809 enable ramp time) instead of copying the 6001 uV/us slew
rate, which would add ~6 ms of synchronous latency on every PD_NPU
power-on.

The RK3568 NPU has no dedicated SRAM rail, so no sram-supply is added.
Keep the new phandle overrides in alphabetical order.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
index b9f09087b..bb3ca4cb6 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
@@ -384,9 +384,10 @@ regulator-state-mem {
 			vdd_npu: DCDC_REG4 {
 				regulator-name = "vdd_npu";
 				regulator-initial-mode = <0x2>;
-				regulator-min-microvolt = <500000>;
+				regulator-min-microvolt = <825000>;
 				regulator-max-microvolt = <1350000>;
 				regulator-ramp-delay = <6001>;
+				regulator-enable-ramp-delay = <500>;
 
 				regulator-state-mem {
 					regulator-off-in-suspend;
@@ -620,6 +621,10 @@ &pcie3x2 {
 	status = "okay";
 };
 
+&pd_npu {
+	domain-supply = <&vdd_npu>;
+};
+
 &pinctrl {
 	bluetooth {
 		bt_reg_on_h: bt-reg-on-h {
@@ -721,6 +726,15 @@ &pwm8 {
 	status = "okay";
 };
 
+&rknn_core_0 {
+	npu-supply = <&vdd_npu>;
+	status = "okay";
+};
+
+&rknn_mmu_0 {
+	status = "okay";
+};
+
 &saradc {
 	vref-supply = <&vcca_1v8>;
 	status = "okay";
-- 
2.39.5

