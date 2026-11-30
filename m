Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796039204;
	b=EM1U71J1hHL8EhunVqcijVdSWkHjmIe8URkmyx7/WEf5s9RYudPTkBlavxeSQi7+fJeT
	 hHceoAugg7JV5ZwY5l/w68HIlnQ1vjnLg2LbyZrzPlvFbrbCc9yWGlQ7PAK5bRIIGKaeJ
	 NUlXtRGEhomvJ7j8mHlSzdOYxEUt1EX0K04fE3cUzojn19dCOM8jTgEklGUQpHY7VhsIH
	 FwzQbhsNwRzXKunEpNv79G++SNrWfn3Ez9IsO/Pqn6TLTPaWKWQpuyNDlCWlh4FE2ETsa
	 Cr7F3Icb7N4vxpU3SZXimvk3BUy63nhP7Unrh5p+AUMIoMcG+BdGgMlc4Oj+XQ6m7QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=awvbNZENtEyTMCNPZiR6dDPWsgwH5sArCoLk3O3Zi/M=;
	b=qYx+e+GCmTxsot+T2XlFN8iR4yaQLpbX6N94WymGWEAIMkcbdd4UabdXbxgpi6vMHQF8
	 hqazXR+/oZ9FJVwXzRPtLrIyuKhSScLkxDgL1C8akug3Mq0OdhcPHDqDpKzsoIO6987e7
	 I8o4gI/ur8nugUkxHVic8r5W+X5FEyahaW0SSAR7Gq2o7nUHoHuDQjQItPJYZg9dkYdea
	 KQBywAEawIejWUSqsSc6E9dQxhZ9YwOAz2CvubwLBxZkGTjFdqqTQhgcIXmSuKzPl0nbo
	 7lDpPr78wmcCGbSfigRlxmEJnyhF1tSW1lByel7iHbz5Rtg0CA0HXqDfA2f7lUjqM3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LV6cw+OZ;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB699606A327
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 11:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB699606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LV6cw+OZ
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a2f4ca0dcfso6009447f8f.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 03:46:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796039202; x=1796644002; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=awvbNZENtEyTMCNPZiR6dDPWsgwH5sArCoLk3O3Zi/M=;
        b=LV6cw+OZi8t4faI9e9l9FrEGb6FV9gwSRyCpMSMwfPhzR8Ck4BxzDiyWP8osnpJbpf
         KbgjhhhBap/0VARe84EqzmDhfp8IvHWrGv0Lv/PL7F+jVevUhwglmsMslwMN91JmJBAq
         8oTXl0O/Z9g3sZdWEaADC44CzGpbo8ePdol5DHdTk3DlASDFNX9no6d1uuS9VPCn3s1I
         H0Oh2CWijgXtjABIHmjpufybKAZ3ZTKhoXtjPAg3J4aEYoSC98koANsIUDhxTG1D2aOG
         AvprnImciquzreShZLA7JAM9Vn6nIMpJT6ysinkp2mdOa4dBwdCFItxOos5OMxAmPvEe
         +VXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796039202; x=1796644002;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=awvbNZENtEyTMCNPZiR6dDPWsgwH5sArCoLk3O3Zi/M=;
        b=UMEualfdy9yQwQngKrgHgG9jf2kPHIvQUO/O35dP0wRYSCXRjc64OruLxF3icnplh8
         8vTVTm3/31T+MdX9gOZROJDF+Dtcu8YN1D7oUtdDa65vKfhmJOgfibsQ5R7HeyN3FsW1
         94PDHtK0w0DEzDlKAXnY3W7Ns1aPtjDfnK9CSOBYeT0qwbmxtZU2O9wIRDRbAZPkSw10
         5IO7lPC071CW4c2FenlN7gzGU4A+zufX/4YYwlO1pBDoAVKV3kZ/8x25/Nz6MeJ+aEbI
         dFGmrb63PuJre4WZTBHp6L3ZFV4QRZFgb4D97VR7ffalihTghhqruQSE2g5E3Q29U6Xu
         48Vg==
X-Forwarded-Encrypted: i=1; AL+hErE6qMJjNEm2CCeJXcYsKr0M5ct+/a/6dz8E6Clm/MZOZIeBe9OGNS8JEVKguRG97kAKJhExTx2I2YlR@vger.kernel.org
X-Gm-Message-State: APuU4Z+LEAAD09quBLbRwZ1Ry8P6lykJQrUNfV8myZXrJ3kUuaIfFSVW
	fs28q4K6VOpk8JYjm12USlGyNhsC9xoA6ZxMgpoYaXAIvf2p/sw+b4lj
X-Gm-Gg: AZFdTZfa125uITm8UYcpRaBd2CpvkoaULlVb18lXuZUwC7UvbUXL24dvaswOgIpA8vP
	VfhcOFM11I+uc9zSJZzUSX8UhSgIseiiE5c8H0itafUqmv+2H/G3TQvnptjKTFHkRIQSdpHlSn/
	GO5d6W9+e8yIBg6oQqOeMhQHz88QXXKSo2it/Ch2YfBQGvqSpCIzRS5IenrpAMKjYS0Mqko2DUN
	xWvwSy8GdBdEVeBvvPwzLX6k+FXm1inbdEaQfBPSdhvZSunUfOTvxDLxpapbzJ/fs/spVLuDZ6S
	pMMAeijkXdZhWC6EeHbGKGJpNEVjEZcN+qsnQFUXiDdfg/+R2ZhJDs8LIZbR9Kb5GXHQ+YbvHmf
	qZR6o5x4nq3EpRDX5B5OeyFs6oko74kLJyYkGh3KPeeo+oqJkW0vr7Oj86fPht5IjfgNqabjHNS
	rMeJ56G7gvYzkGEEKxbjCMykzElxym1mTRmov/wKcbetIwYu/4F23oGA6mHOwiDFVy/5kVTe9XH
	hmzwFs3XaB4w+j3Wx2Qmxz8VkXTxlZUwAtaQcFPICisKFivcPXGzkxM3AVYl68jaEKyDyi0ShJT
	PiIuMzrrq6qsp/Wt7rB2uP2pl3N1rpZqC9Sy6uTTKye8TsUr4GorRN2MOXwUYFnvq4ZNMOtHj5A
	SXX9bZ00kE1hQPpZNLVy4YIC12CpvrXODypWSDoWtoRQ5C18ga7rJIcP38RNq2nX+cXihlchLqy
	q6yMHq16aGKz1brJhde1k=
X-Received: by 2002:a05:6000:2003:b0:4c7:d3ec:39a2 with SMTP id ffacd0b85a97d-4c7d3ec3d4dmr2584354f8f.7.1796039202297;
        Mon, 30 Nov 2026 03:46:42 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:92f4:b3d7:efee:dbff])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b33a596f9csm35093838f8f.12.2026.11.30.03.46.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:46:41 -0800 (PST)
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
Subject: [PATCH v2 2/6] arm64: dts: renesas: r9a08g046: Drop GBETH filter properties
Date: Mon, 30 Nov 2026 11:46:31 +0000
Message-ID: <20261130114635.2828952-3-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

The GBETH nodes on RZ/G3L specify 'snps,perfect-filter-entries = <128>',
but the IP provides only 32 perfect filter entries.

Both 'snps,perfect-filter-entries' and 'snps,multicast-filter-bins' are
discoverable from the MAC hardware feature registers. The stmmac driver
does not parse these properties for "snps,dwmac-5.30a", and derives the
number of perfect filter entries and hash table bins from the hardware
feature registers instead.

Drop both properties instead of correcting the value. There is no
functional change for Linux.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
v2:
  - Updated commit message to reflect the correct IP version.
v1: https://lore.kernel.org/all/20261125121448.180847-3-prabhakar.mahadev-lad.rj@bp.renesas.com/
---
 arch/arm64/boot/dts/renesas/r9a08g046.dtsi | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/arch/arm64/boot/dts/renesas/r9a08g046.dtsi b/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
index bb69e5e3528d..c67a9955d03e 100644
--- a/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
+++ b/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
@@ -1111,8 +1111,6 @@ eth0: ethernet@11c30000 {
 				      "rmii", "rmii_tx", "rmii_rx";
 			resets = <&cpg R9A08G046_ETH0_ARESET_N>;
 			power-domains = <&cpg>;
-			snps,multicast-filter-bins = <256>;
-			snps,perfect-filter-entries = <128>;
 			rx-fifo-depth = <8192>;
 			tx-fifo-depth = <8192>;
 			snps,fixed-burst;
@@ -1228,8 +1226,6 @@ eth1: ethernet@11c40000 {
 				      "rmii", "rmii_tx", "rmii_rx";
 			resets = <&cpg R9A08G046_ETH1_ARESET_N>;
 			power-domains = <&cpg>;
-			snps,multicast-filter-bins = <256>;
-			snps,perfect-filter-entries = <128>;
 			rx-fifo-depth = <8192>;
 			tx-fifo-depth = <8192>;
 			snps,fixed-burst;
-- 
2.56.1

