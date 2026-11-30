Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796039206;
	b=F/B2QBMHbtPQdeSMYU0Z30Cqe9ku+YTqwIMScIVmfHItVns/VIOtZGHpHakkrEf/3sgg
	 rzAfvcvgTKzo22JBCBgP81tYpCpvo813IwnsNB+ri+OjNryuBrDdVZHCqjPk99vbnmKwX
	 s7XpxYSn/Q4a4h4itQLgIphhkTid/lOtDjVISUhbFlGtI31Bzt7bureEBfCN40/j2FSHy
	 E/eSROVBPynP1sg0h235fLQeYE+VuJ19hfURrwyUdp3slU6Z4Y5blV6K3NkXwYZjEwog+
	 lTbrAP7H5jyzcMx3vvGYDjAaRJHLqAX7VPNrPsAhR6k7nQ/KNDSeXoXnxbcUEKhXQqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UOQ9z6tlQSSa68IvfNfFMDfKx4gbjzyfoB2hejORsyE=;
	b=kf18kqK1L1mXtRvItSSw5GDH730oRgHh+GIBPHg4itqMnnMQItcmQLvKefQlkJu2y9KB
	 e+pSwq4smnBb/Yfv72siXNeDnvAvwWGK4n76bMWq8Co4tg/AhZer//pX0w/Y0EkYmepnx
	 7pYxuqX8Igj59ATsxcvFzC5VZeBCwKnCt4LnvVqu4NbFeiF2WP0wv/NKWxkYjs0k3QH6w
	 LIl9olYWnyG3bLmR5YBpzQbfaFjvy00qcM9wnvygVOT9v+XZgKQOwf1VTfn51kIvjqa+I
	 woUq0KTJziFeLmUtcnvrx03u3RL66y4Nmv/ZX9qBSmE9qFO237cybjXj8dplJRBfE8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vccWUOUu;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 236DC606A329
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 11:46:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 236DC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vccWUOUu
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c506a231b88so1362065366b.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 03:46:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796039204; x=1796644004; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UOQ9z6tlQSSa68IvfNfFMDfKx4gbjzyfoB2hejORsyE=;
        b=vccWUOUu83lPJbcLcXpuLOhTl0m0bekYLuFL2ZIip5rm4DABPwXu6oDKrgEo8DC9+Z
         DYNq+BNkWvs+lwgwggB94eHqsiEgKHzP3TCU7wGrz1ZBrXRDzDV/62ovV1Emtlrh4EgS
         0WqhEu21vGzWihxmCt32LLE4x+cWGEHwF76I8kJwsyrZLezXSeJFBlAyLCYJDU07d9oH
         B8ajNraBHWZPuItK+3s3G6dL08wx+XYUFkE1n7ZF4zgl5J51DbOt5TH/Q7T0io+q3ixF
         Z/7W7EArt/SSt1DHriOqxBg2q4wOiNxWTzfBCHZyz1tJIvX9/cLIR72IkFu+nbIedl6J
         VzuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796039204; x=1796644004;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UOQ9z6tlQSSa68IvfNfFMDfKx4gbjzyfoB2hejORsyE=;
        b=VWM92wsm9OBUW+f1AQ967Hkh7oAASWM5sobAa6cJaJTUX7OEAoUIqJEKTaQU+zf1Pf
         K57FLp6xIqYPR3qhr2jS9EYORAN7AeXuVJ8da+0fbXo55o1WFJeicwtyxw0WCM7dQe+e
         Ew5luxNbRKyVk20XdZJvzDqZHuggVJPtw8WxRXDRj3YMxS5VkWcf7Eyhrrit16U6dn0z
         w4sLhrcd+bVQRlKo6px719wdWeR0sHTsmHOt2cZrcJB5rk+vlcb7K0SnGPE9Hm+2z7l5
         9FX9/gd2mdAaQCaBK1O9Hvfy2mvxPg1UaF++ORUyKXdpu1MQ/5qlSe0YcAQPbe/z7CtL
         6gdg==
X-Forwarded-Encrypted: i=1; AL+hErEgAe+jDWJE5Sb6dgxK6P5giYwsA77dgLRZkNKE+cP/B77XAWXoP6BxA8bi3MdVf2Lz7VxHQHNjonXI@vger.kernel.org
X-Gm-Message-State: APuU4Z+s1JbTW6m1v4BTyGHWDrpfCJ5mm62g1HFkKSePa0sdCpI9I8Lr
	jXFbqqHUsnpJPUio8dMp1ZAFTqecPtiPwXMWdRFMSHWqrDYsJepRS65k
X-Gm-Gg: AZFdTZdWHO+cZknuuVw3Ff7XF4RFujqNjwB+EqZpzhPq5ErDa8GqNIUCQZls5ZU2CeI
	993DmzhikPT0FRPfm+tM/UNBkE/LFDs7uwceUA7mBGj48oXa967jXFZtFHqMxiCGSX3ygnWTTNJ
	ORQvAXXWC3xxOuPmbHD/5floWJgsWhV3yZdmY3nMJVbD18/lerF4YgF/24yiM1vXmUrciIDB2qo
	kT5m6uEdKuYYzKFZX4myO/2X5NV5e25/cjladZuzoEonPE0Y6d8xcIXgWaXqdRO8daT4BusOv5P
	nKRdSjOABy/1DfeOHkx69MlkEti8tq+4zmp1c+HQHeh9GwdfOYDz9L/mpWES3FNjubqeN4txyOU
	C0xS6+1MQHZWAWxNAtcqbMZhhuv25t6yRZ/i31r2yy15MtcG3jC76szojunyX1B4GMNbALwaBRO
	j9vG47nimf/SEbOFq7VZ8DH52QDZDovhCcjuBzWb4Slt3yxn9sLoN7Du6PzbCoSjxPo+NUa5z7u
	kOIyXbOvNzSndFZ1DUabKhBr9wUNJh0xR31nizSSM6/n2jzUd7WyzwdumVqceILu4OZk71TBTiQ
	GOwdt3M4qTYal2tp2uhiub0Pzq0DiJT87w8j8HnFb5N61GliOFewAUvSMB0k2Z0KiDwlPHbpAPW
	P4g/X59qRgd5RpiKjRXcDpMV6T3uWZDz++T/iVQs04Xxrenv1YW839Cz51lzHUI4P2rS9RSYZGd
	Z/n1uhxQqJfyLn7Mr7BrQ=
X-Received: by 2002:a17:907:c08:b0:c46:88ef:2e46 with SMTP id a640c23a62f3a-c513a433bf6mr2720648766b.1.1796039204479;
        Mon, 30 Nov 2026 03:46:44 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:92f4:b3d7:efee:dbff])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b33a596f9csm35093838f8f.12.2026.11.30.03.46.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:46:44 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH v2 5/6] arm64: dts: renesas: r9a09g077: Drop GBETH filter properties
Date: Mon, 30 Nov 2026 11:46:34 +0000
Message-ID: <20261130114635.2828952-6-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130114635.2828952-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261130114635.2828952-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Both 'snps,perfect-filter-entries' and 'snps,multicast-filter-bins' are
discoverable from the MAC hardware feature registers of the GMAC IPs on
RZ/T2H. The stmmac driver does not parse these properties for
"snps,dwmac-5.20", and derives the number of perfect filter entries and
hash table bins from the hardware feature registers instead.

Drop the redundant properties. No functional change.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
v2:
  - No changes
v1: https://lore.kernel.org/all/20261125121448.180847-6-prabhakar.mahadev-lad.rj@bp.renesas.com/
---
 arch/arm64/boot/dts/renesas/r9a09g077.dtsi | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/arch/arm64/boot/dts/renesas/r9a09g077.dtsi b/arch/arm64/boot/dts/renesas/r9a09g077.dtsi
index 674e35e4f242..1be6a7ff08aa 100644
--- a/arch/arm64/boot/dts/renesas/r9a09g077.dtsi
+++ b/arch/arm64/boot/dts/renesas/r9a09g077.dtsi
@@ -567,8 +567,6 @@ gmac0: ethernet@80100000 {
 			resets = <&cpg 400>, <&cpg 401>;
 			reset-names = "stmmaceth", "ahb";
 			power-domains = <&cpg>;
-			snps,multicast-filter-bins = <256>;
-			snps,perfect-filter-entries = <32>;
 			rx-fifo-depth = <8192>;
 			tx-fifo-depth = <8192>;
 			snps,fixed-burst;
@@ -722,8 +720,6 @@ gmac1: ethernet@92000000 {
 			resets = <&cpg 416>, <&cpg 417>;
 			reset-names = "stmmaceth", "ahb";
 			power-domains = <&cpg>;
-			snps,multicast-filter-bins = <256>;
-			snps,perfect-filter-entries = <32>;
 			rx-fifo-depth = <8192>;
 			tx-fifo-depth = <8192>;
 			snps,fixed-burst;
@@ -877,8 +873,6 @@ gmac2: ethernet@92010000 {
 			resets = <&cpg 418>, <&cpg 419>;
 			reset-names = "stmmaceth", "ahb";
 			power-domains = <&cpg>;
-			snps,multicast-filter-bins = <256>;
-			snps,perfect-filter-entries = <32>;
 			rx-fifo-depth = <8192>;
 			tx-fifo-depth = <8192>;
 			snps,fixed-burst;
-- 
2.56.1

