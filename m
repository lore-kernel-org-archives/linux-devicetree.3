Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331426;
	b=qOmlFD20p05769BqZXA0f/Gl0iZmM5WOV+k+A0F9QG9sM8VbqkVaTpCTumlDFEOqwu2d
	 hcHVNlO3DLWbook2nAACl/OWDXvYP4TswIdC6Kj2E/EdupS/5UbT800nLDsAiXpeFoTiP
	 RhbpkipxRRLJI9Xx5DC2ZMMBz3jNdmM17WmnNRWvKrcvbZULCwOWz8m9k6m4USVwDWaMZ
	 QJ9n153NuKKhKaAFM7HqSK3k3ai9RRBRCHSSSvnOx9s0jYdR20LHgE+uRo82wy6faLrpx
	 DlzQ6Qmg3U6DtDBtbv6vnCombz25GQVtYn9rwqoRnLmpyGNRKSZN12Cujht7R8bfjEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NHb5M8pQ9pzJFP3bSGAwOSIrc1b2Z7SeWh4jgm4uuS8=;
	b=1w0y8o9Jlmssh3I5f6RNaP4Og+J1NUHQyuvbFS/1nzxgeIBY648wocI+Ao1z9BqmHqEo
	 lXNsUMbZK3RUXOR1yOjTu9D3cS6MQW713WYJKY3PEEcPv2gPCaCF5CGPvtb06YXiBG0hj
	 Aol/kMCPt/NMomRO7t95K1xI43viIQVKwYSd25xjlwQTGVWTo7+zfgZPwxgzzLSLoYDqT
	 ePdB6sbYebnEZvWY8ISa6L+oHU6Mco6v3ldtmjqRK/hxiTpP8pKOMDhOpnkdgPm4YyBB5
	 iEXjqYB09IVLmEtVfavfOhIWZY9aaiegpSIoHmG2rp94GyazCwTjOBnzvlV5ymMp3fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nDebmPgi;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D75C460A262D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:43:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D75C460A262D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nDebmPgi
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso415323f8f.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:43:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331422; x=1797936222; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NHb5M8pQ9pzJFP3bSGAwOSIrc1b2Z7SeWh4jgm4uuS8=;
        b=nDebmPgiJj2x+4XO5pM2QwUAC4RU+8tU2gtFCZQZ1Z4cFnV4QTXsz6QH5/x6iTbE0m
         bGGIwzhVoHrAiqNmKXeCGBlUOGFP6ZrEGTpd/4O5qnYzji2aW5Is3Pg+iG43h/i/ZKd8
         iRgHNZlAl0sa3vpzQkImGqURRLzn6kSJkYOHh6jmTl+pgUKvsiEha2PeVdIQZ0J0J/Dj
         uDcPQLw+Su/ah6eqLd00jltyjg1IOwKgVzb51IXf3osvY6Tfwi+f0uWzR6I2graPW4gl
         MCHUUMnFxSxX5nCzMDEjg2jgVzRJXl0EIW2xXTzyJq0x61f28UQTswTzjBepnpZIz91g
         yPaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331422; x=1797936222;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NHb5M8pQ9pzJFP3bSGAwOSIrc1b2Z7SeWh4jgm4uuS8=;
        b=w9vdecN/nMjQe18Zio1Ct5xB9c2Ge95Gcncjpk4I4b/eG3YuvLj9c6JuUaP6aFfp4D
         7zQTwPwMYoBfyRN/RZ+0Gal8Nzr47rzkjPpz9WQ8XNuvFYnR3P1d6ZiWojTDP84+rZsa
         vKauqPxgEZKt/39GE6LTZGDjl1gXRxvthVLN8Zi5jzNs1zjD02icvACpmcmT3D3Giral
         J/UpHhoTwLOVKmEDqd6DcU2enopjrztRf7yg9w5bVlVLUGw2KhAfc8o3wN2NsiQiBnwk
         aliqnI78BM/fk9DNLkFvndWm9SK16ZsXG7gCEk3hcWgTNDUH2eRSg54WjRKvfaCHJ6Vw
         ByZA==
X-Forwarded-Encrypted: i=1; AL+hErHNp1lbrcm7MHddtTEcDN+bXcKrpWOMMjksXbiWPWkgqNy2RCTo4G2Z7InSDqbkh1XzsvrCN5VwB32F@vger.kernel.org
X-Gm-Message-State: AB4q+uFEpIibi3QyoGRxmB7u8Suq7dIpU8yfwRP+WONApGNDiEHnuPzF
	7PlChykKAHAcrpYE7GZeMqCKzAjJooEB538Nq1KcYMuYPJ4x7mE/Qp9x
X-Gm-Gg: AZFdTZcxSOZkAaa1mJliPp3nE/iyYuCtyByzEjR4Cn8fEYFjaoXQ1KpnaJ02B9nMmhd
	3i6er5GxcybWY0I/ktIyT/Q9Lgqqc09GxhKcrE6RGQku3pRs8jcCkWDLXpceb1s4j+8qVXAsryk
	9YIndG7cHB72LoFazJwJhmn0RzzUU6e3erd+I0tgPrnj85A1nsXUn3C+bL3QyUot9JXcKyxlF0O
	ielPUOmOsx4jYrS7XxYmwVG4Kf59v0//fN4qkZpbNWOwmU/ysPWR0lfoxMlLcL9UYbX7f8KiP/k
	oNRepoF6WQT08SzoS9vigc5ttTY3TFrZ9V2lBd5iDOhvnfB09GkJ8dJkHGxTsusELwsi38vsRre
	Tmk0VW6J0STFLL112kWRzrHOsb51RWMK5mrsZPDvzUF2itrGyLNHDRvNH8B0OSPAYOXcFlaDwDF
	OcYSNrX6BsAledvJVwJFUkdnaLFhoehovsT1iPfOFQilMKBh5cvxg9UQXcjigCeZegddrtCaWQI
	Y7CQxfS0+6U4GyXRLFJFJum8SwHCsOrxvmxHeq32aFGHoomSs+gqP9zBqEsCmDbarZvtqKhs0Mr
	6eYQbcJRTSp2lcT193H6mij3eMLeT9kuemIrfDIzxB28nj0rio/ktB4WzEm4oDgYL6mh8m8JD3S
	/i04SHMGm22Gy3zy+1fUd
X-Received: by 2002:a05:6000:2386:b0:4e5:b38:b720 with SMTP id ffacd0b85a97d-4e55bcf25b3mr14032259f8f.54.1797331422217;
        Tue, 15 Dec 2026 02:43:42 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:41 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	Midgy BALON <midgy971@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>
Subject: [PATCH 11/15] arm64: dts: rockchip: rk356x: Use the RK3568 IOMMU compatible for the NPU MMU
Date: Tue, 15 Dec 2026 11:43:28 +0100
Message-Id: <20261215104332.1959585-12-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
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

From: Midgy BALON <midgy971@gmail.com>

The NPU's MMU is the same v2 IOMMU as the other RK356x MMUs, which all
use "rockchip,rk3568-iommu". With the generic "rockchip,iommu" it binds
the v1 ops and their 32-bit DMA mask, so on a board with more than
4 GiB a page above 4 GiB is mapped at the wrong address.

Originally-by: Jiaxing Hu <gahing@gahingwoo.com>
Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
index d10934c47..31e020ecf 100644
--- a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
@@ -600,7 +600,7 @@ rknn_core_0: npu@fde40000 {
 	};
 
 	rknn_mmu_0: iommu@fde4b000 {
-		compatible = "rockchip,iommu";
+		compatible = "rockchip,rk3568-iommu";
 		reg = <0x0 0xfde4b000 0x0 0x40>;
 		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
 		clock-names = "aclk", "iface";
-- 
2.39.5

