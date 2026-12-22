Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955845;
	b=f/iOIq2IM4Ga49wdNJecfGWPLsvJQlv4u0ePZgBB6Hywg47KBef6Hetr12cWgKkg5PGb
	 c3UNYAYeOEPzUrxxa4SgE5EuhhilJUKcSu//2m4WciZfAYvxAWP205Gn3EvDd39KgvgLY
	 pqlaqWhc1vemJuuZk0dMDBahzX75XBoZF174geupox/nDlUDNVpYv8Sik9C1i+rQrrCIm
	 ZEmpOHWiW1HRq61J59g28Za3vR3QyPW73A2f1rVpBl7y6YL3AA2boQ8MYPkYj/LyuVOhX
	 MZfwS6YZ5q+tK/344apmpFmMaZDebdB96C+irr2I1aX6U/HthkBr3G06FWZmt+Tm7gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Gsr3eeWRboRSw5NN4uEzEvPytWFfKW5h82KADwx5zKo=;
	b=kONBRmFxaadzoXtx7SgUUZljdIWWcX2w4wYrmy2Ke5ZZZbNjFtLxdgN3IxP/cAfcHTm6
	 rRX1+Eh1UuwkBUwWQa1FUYRJ1jPRgyF04fpUCyCDnhzSoeEgBjmKoc2w2HHai1dA6/rvC
	 Kb4oyRy6UI15f+F7PTJRH+9joec6+qshFWb863MtEiVi6qeDRiP04wBgAaP3xMajCM0na
	 YVYgHssYiRHS3yOO03//OkFMvsXrb3abnhO05pS6nrIa7WfHTg7xfh1LSw8GZJ2jUzwHB
	 kloi8DixDtjrbzKoVUePclH8LSPfigkGwh9WCdkPtA5WqsO9n2q6vR43/nzw7T3r6RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=miK9Rn+F;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 540A76071B70
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 16:10:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 540A76071B70
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=miK9Rn+F
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso8283255e9.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 08:10:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955844; x=1798560644; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gsr3eeWRboRSw5NN4uEzEvPytWFfKW5h82KADwx5zKo=;
        b=miK9Rn+FR2paFJcGzSFWbNrnSSDpk/YfnE3nWfoy6hHNFuN/svU5+FwH5elciOQOr1
         MjE0ZBu4wkn2zAtYA8KYzxbwEflco9BkUis7SVFrvoXsMUP7E+HFQm1esJV8Q6HRytLV
         VphgHgYn5RxPXP98N+DgCwC0JVm0Hb5fOlAsFjEd8cim+f/5Fv1XXsecqcNBdnKcOBg7
         6wz1+jhi1Cp+FaQdoghakv9ObCHPGKxCZE/4cXUH9lx2IXdMTAtfOMGSOoGOnaRIQNqc
         HNi4G5/uEO1MDLlAHUdAqtf3sLruTsAgjt/lYI3lDpxQ+yakbSPif78B2XuozvXjhcCx
         KfDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955844; x=1798560644;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gsr3eeWRboRSw5NN4uEzEvPytWFfKW5h82KADwx5zKo=;
        b=cOg2ZZljceh0aIv8ooJkr2WfAgLopcpRecaBHxQhUSs8lX8UFGyANMBTKSiXBJWhyD
         kQChkhPIaimBpugBZQpRLsHi8Gwu5/CgLmykp0nRzqgvMxT11M9I0bisDspLCTffUxYC
         vfbMOlwUcWK7Y8qynh6z5jn5rMwUO2otu9PyHQ775awerbWGhtJ3KBfG+p5A6IRykC5T
         ZwQrejmDi4NTZEa7lpSSKa+/C6uilZByznTpuWnr85j8Kz1ciapEcW/eS0iV0T5MxC7h
         Ym1JB0dmFeBD/2PjAzvUwVjeGb51CBL2+Ugn8VpJ0iYmQPpDqTfiyPzAl45rn1QUIaK+
         NmKA==
X-Forwarded-Encrypted: i=1; AL+hErFww9qI/dA2bb//qum1icmNQ9YP6m4lwHTOdJSKEa8uUxNe3t0SZWxuOLAKnd1HOFjGx8zpVwdhUnd9@vger.kernel.org
X-Gm-Message-State: AB4q+uFdqzndxH6W9vXTBetQ/WbxPUtQWx8RVBC8yOSmCiHV5lGV8JDy
	bL/gnfx3bDSJcdrxInsCZj1T/hloKOesxgU4YlLKfmK886BjPCU13cSQ
X-Gm-Gg: AZFdTZeRY9Hwk0k6kJLSq24c8ahgySIZlA8dypZDsVLRyPvBQvT+7XamzRBCXAvy+YW
	zPFcAUpiuVYWZ6QNKrBbpUaUXjR9xxC0HNLzgf7zCX6xHtTx9tTzx3s3mjfKP54WiSbPwznJdgW
	I7/gVVOF7A1wwdihsF+5y3e0SV17IfKVEf+khk8v8wfksAlProXLaSPZdFcop8+OhnPXNgehOoB
	4lx5aOSohP0mi9I09Chs54FjVTpC7/q6DcLuQC0gbjwkSPlr5EH+5b7Twck4Z5acgu+ihW/JVAt
	ZW80BhQZ098QC21IapvngGQNYiXgKFXxC5VSyy3PGTKdiYrs/D1ATuEsFLBnIxrr7JgZLopZkKE
	MOTB+wYCt6DyQ875uto+/xVk00sfEh69cqIzMYi/Uy1HBt3IWZvjyKvV0dxbsjH664IyBW7GfVN
	ZECuvWX1KBK8aaS7ycmxd3XcpJz+qXvvT+8Ms2COCHhcPtbN29fteFtko07CbTMUR/kz/WygQOt
	fIOkDpedNfVshDGH2HjBLFVs0+0lYU538LlqnFTeDa11TID7FkFOYUchrT1wL4+wqVcYSpPYYXa
	k9H2qmSwMT5KHZK7Rzg5TaDxKsFDgB0eCX0CMDOlk75QJQhAWv/n9AohYzsrxZx75E1KpJd6aua
	9440IMlo=
X-Received: by 2002:a05:600c:1d29:b0:4bd:cc48:2506 with SMTP id 5b1f17b1804b1-4bdcf8cc1f5mr43647785e9.15.1797955843402;
        Tue, 22 Dec 2026 08:10:43 -0800 (PST)
Received: from biju.lan ([2a00:23c4:a702:d301:7ddb:5f94:bbb8:c0d2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm194715885e9.1.2026.12.22.08.10.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:10:43 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Biju Das <biju.das.jz@bp.renesas.com>,
	linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar Mahadev Lad <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Biju Das <biju.das.au@gmail.com>
Subject: [PATCH] arm64: dts: renesas: rzg3l-smarc-som: Enable HS400
Date: Tue, 22 Dec 2026 16:10:33 +0000
Message-ID: <20261222161035.378936-1-biju.das.au@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Biju Das <biju.das.jz@bp.renesas.com>

The eMMC on the RZ/G3L SMARC SoM is connected with an 8-bit data bus
and uses 1.8V I/O. Add mmc-hs400-1_8v to enable HS400 mode on SDHI0.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
This patch series depend on [1]
[1] https://lore.kernel.org/all/20261217-sdhi_hs400-v7-0-16833f932065@bp.renesas.com/

 arch/arm64/boot/dts/renesas/rzg3l-smarc-som.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/renesas/rzg3l-smarc-som.dtsi b/arch/arm64/boot/dts/renesas/rzg3l-smarc-som.dtsi
index 7d4d32cd9d33..e69113fda0fc 100644
--- a/arch/arm64/boot/dts/renesas/rzg3l-smarc-som.dtsi
+++ b/arch/arm64/boot/dts/renesas/rzg3l-smarc-som.dtsi
@@ -449,6 +449,7 @@ &sdhi0 {
 	vqmmc-supply = <&reg_1p8v>;
 	bus-width = <8>;
 	mmc-hs200-1_8v;
+	mmc-hs400-1_8v;
 	non-removable;
 	fixed-emmc-driver-type = <1>;
 	status = "okay";
-- 
2.43.0

