Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400145;
	b=tCg1kH6vZYP38GDuuw0Yt5J/x9y6c19D4ZdlHoUd7ratruPNdr5MtYdoRZkn6Aw1XNX7
	 lr4qV1YSF2Du9Et6p7J7UDOrIOEWgcG2Be1gE2ylqa3aQHl9vrg02I/GhQwB8r5T1nI+h
	 450oOStq10WcAhE8Q31mAR+bA3UEVE65IcCGvgVrbOLxedYIFAbpeMGbYumWroa2lAwXt
	 4O77F5LMMgAz905slNVwFa1iqfw6UnHCnxKMdf3ICktR0mB1T1mATiP1ohG0m6AfRZawE
	 LzORBJLsHMu0tRC/BpxrvZhRA2luTCRVsGdkBQdLaMLcW/Qf5hXNdaCLrQXf3HmBahA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ftc0LGBtSc2488MAat1Chqm7QBcrjE8sESGZCJnKhNE=;
	b=aIW6YfbroN1ph7/OH88hOgI4unD0ny7pz0dRIBp+PGUhZ1eFGzN9XVn2gQ1driqs+k9D
	 ZOeOV8IepNRyKdryfhU1Y3SvVp2tw/jD2ydEB2ufZok0TkE7z7vWERK2pARyLMLtv6eNb
	 JRvroe/zBCrQQIF9OQfjzA6iRjLju41zha3fLEGCW0wJsRW3/rF32508Ct+kPF7IKCsUM
	 XPntWvrqs+ZeZIXNSSD2vl0DgPkg4/48IQ9me9AbxthnS+k0Vm+UFsO2wpW/3Zr7ES46+
	 9TSPVcLg5hgxVGQxSjIN2cgxb8As0YZptcM+xoVZBncGzFsgMLB2WIp7VBT4fuyVYgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Owi1Vevs;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F0C1606A68D
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 16:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F0C1606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Owi1Vevs
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cdb684859cbso753992a12.1
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 08:02:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796400143; x=1797004943; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ftc0LGBtSc2488MAat1Chqm7QBcrjE8sESGZCJnKhNE=;
        b=Owi1VevsgdgpkLnMHIbMw196rf3dhZmRZtC+jGkpUEF5zaw9zSaOaZoqAogMMeWtm2
         J7j5XKldm1926UUnjj93ySifGldRCZoSpfyJVwC4bMBiNK4bSkhsYn70Aw2/bbXEElnc
         UIK3OanC8xOdzDZNxWnUep2pDh+QZ6/5gjCfdmfhu3K+0t2JDkHDIWIGX/P1zjdVRUCd
         aSRD/u+6DrTuh9WGQh3l0/LCbZDfrOHQRKX7TZw5MPgDfQxJnAGoeeZwHzyteHoYy/90
         alTxNpVzpTd9x51czRB20eYo9vq3s5Gc9ZbB96u+cy4+l+pCloSfvbXyU6w4y+hgLbRg
         5bBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400143; x=1797004943;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ftc0LGBtSc2488MAat1Chqm7QBcrjE8sESGZCJnKhNE=;
        b=rSLHHDuBihM8Y34vKS+OkpDk66eO8tMumD3qAFxert/RP48OrkUPr+G1GdKl+w0Bkx
         e0REQiy8+g9NbLTyhHv3gD9PqMtL5DJJNK5ju6tqiggSW/uRg1tOguhnOqtITsA/k0rM
         9Nxf3u5vQJB0MZExL6pu9AsbqT1wOdjTNXN8ELWXd98m5Uwbar1G2XhSrOrESax3fXvL
         o5MPTjHiktPrryJDfs8x0JHT5gvp+V83nSE6wAs5/f8c/2OT3TUKQ7XL+4sLxeGE9dNS
         MamppuZXd7LQ+lX7UVB5GsIFZTwqnfHfFLgDfOO2Rs9dKc2GkPxnex1UVPV+SV/KkUnv
         HCnQ==
X-Gm-Message-State: AB4q+uHTsWJNTlgI8vyASeLhATyZEdwWiLVxZuN4KbrZ35imfp9luK41
	Y1p0qcKwlpWshmkyQct8tb10YXlCtKEtv7PIyfayx9o4Dc6GjzOyOI/x
X-Gm-Gg: AZFdTZd4kZt4IuYy2kytvhrSMD37OiIdhRhYPjnBNSB58QO0KClOxwQF0eMfb4ryrAc
	z6y70YAVj58xKryMfUWawiMPKenyRlztWktbTjSDmmBYLT8c0UAowXVmJ6J1wezpNSGKqYUw93N
	XNOv6ujtT0CSgkFjZUOGZbfo/1bWqftTdevSU+hkUjhBORYmEGrw7ywiITG4pdg/RdDGZHHyXog
	UEEmXYpfYOECd5PIvnsEAT5RG5pta+V7lzQ+vuhk8if2MCSfcaeNB0M0IiDRWKI2mDHeSDvbhm4
	NVNYD7zhtCJq8v3i/Vy0kx7C+ofQ+cMujht8mwI0rGVHh5/jaxCpSSk68+VnQH1Rcxv90owBxAS
	8N5PqVrX167LGVMYLqiKpf11H94mzUC8bWdiC48XGcaLE7s1urLj9Tx2hu4ArxsjhIl/NCvCTrp
	d9/mf69KuTMzrKhmv9Ry1K5r/FuFkkCb99nKYDac1WA8hEQ4+/pHpyLQ/juECfvxmnQFoOw7A75
	ZI5QQilQdsrepIbeZ9eYqewoG+qN80sl+Jh8HtqqxOEbccyf2MtAVXLaNKVWBu7e47jVV1/uXnS
	Zrc8YlbJkUfKakvZcHEwoQ==
X-Received: by 2002:a17:90b:37d0:b0:3a8:6045:5a19 with SMTP id 98e67ed59e1d1-3b5e0690dd7mr2156206a91.37.1796400143328;
        Fri, 04 Dec 2026 08:02:23 -0800 (PST)
Received: from archlinux ([212.192.12.80])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d7a6b5sm9886080a91.14.2026.12.04.08.02.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:02:21 -0800 (PST)
From: Mikhail Kalashnikov <iuncuim@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Andre Przywara <andre.przywara@arm.com>
Subject: [PATCH v3 1/2] arm64: dts: allwinner: sun55i-a523: add I2C0 and I2C1 pin groups
Date: Sat,  5 Dec 2026 00:01:42 +0800
Message-ID: <8489f8669cee9778a6db7ada124ba9a6acdb9b94.1796399781.git.iuncuim@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796399781.git.iuncuim@gmail.com>
References: <cover.1796399781.git.iuncuim@gmail.com>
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

Add the pin groups for the I2C0 (PH0/PH1) and I2C1 (PH2/PH3) controllers
that are used on some A523 boards.

Assisted-by: OpenCode:DeepSeek-V4.1-Flash
Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
---
 arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
index ced544154..eda571c8b 100644
--- a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
@@ -156,6 +156,20 @@ pio: pinctrl@2000000 {
 			interrupt-controller;
 			#interrupt-cells = <3>;
 
+			/omit-if-no-ref/
+			i2c0_pins: i2c0-pins {
+				pins = "PH0", "PH1";
+				function = "i2c0";
+				allwinner,pinmux = <2>;
+			};
+
+			/omit-if-no-ref/
+			i2c1_pins: i2c1-pins {
+				pins = "PH2", "PH3";
+				function = "i2c1";
+				allwinner,pinmux = <2>;
+			};
+
 			/omit-if-no-ref/
 			i2s2_pi_pins: i2s2-pi-pins {
 				pins = "PI2", "PI3", "PI4", "PI5";
-- 
2.56.1

