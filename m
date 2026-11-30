Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796039205;
	b=E7hXoTVfcqgDQCPNabCjX/JhBCviWZiXATMP7FkeOest1g5mcWWTnE6F+Pi3mIGZXlZQ
	 8ZeUQyxajfxHWpP2L2IjU14j+g07N4R4gOg82jNcCkh220Pf+xZSRZJzSlhiXIEkBFspm
	 OfCsnQu2BkhmTiNp4j6LOxw3fYIUrrOV6hRWO2e8Ynatj5eVKjKFsjFDGURcTC5r6pDYS
	 8vf9WymOqPDE/olx6iA63vItVKZIBUwikwzfOuM2QHFoRidw3YH77j3T0APrBv1TuzmH1
	 wiGwZkvAs04GX39nViykrIDowWNEwt6o/zV/NwZKFhun3smifYcQpJ5RdErqBmm2IMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=r2JH3uAYRe6fuCCoZf+I98jUV+WIrWpwItY5WF+GozQ=;
	b=cl1GRInVCeELAySMVp3+D4/8B8t8eF+JKwiMGCaGJwTIcox3fRlWlJQqSX08/jVd59oW
	 uUieTd6ymworDw6WqPURjDxiXLogmb0lfTYhmobS5f9woqfdN+rYc/wjDCmwnGpEOBj2R
	 qYOpmcpmA1+QcokshSYcoRf8PShReqSVpOJXJdJ7Dg9IaiGtdDQ5PYWTTufYduehpZBps
	 8pUaDvwZuLPoMNfFv7NiRhHBhu2yKSgRifTwh+EHlSzGTZr2DjcUwkGIgOCSG5C7ibgnf
	 lmZ1WBG6J3ltQ00XiSWVtB2N/mY759vwrAS5bjmjYj8ENdhQIYLg/DUcXsBz7mG9WEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QGNVKrjJ;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DC4A606A325
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 11:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DC4A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QGNVKrjJ
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso9230286f8f.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 03:46:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796039204; x=1796644004; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r2JH3uAYRe6fuCCoZf+I98jUV+WIrWpwItY5WF+GozQ=;
        b=QGNVKrjJ7ZJRQJa3yvbLS4jtyK+RI/+vHaJUpW9F8UyPBPzWLU6v/yXE80RAShADDJ
         7fVPG96mhW7oI87eUL/+fkpvZHVOvyDl4w1VWpJKQU+eCKn5IoKGHHMiHfi1H3pbn9kQ
         d2eNTuNRG1UYQsB6cKtl/in4Q+zXBbSbAAZqMxbHvp8LYWzCuaKuO30ioyzab/hp/ENB
         Sgg4JCEaUwpU7OJ9XXhGUtoOyVf2ftXgMp+o4AOVAdr0lxCVFyFoRIbkcQRH3JUrZ048
         JtZCx62RDx2dfmH+KOXWEow0BgCCsNAuetAI8uVpgQSUz1YOKpjB9lSTqgn6+5uyb+F+
         FeNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796039204; x=1796644004;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r2JH3uAYRe6fuCCoZf+I98jUV+WIrWpwItY5WF+GozQ=;
        b=qjnpn60UvGXBS38rbsrB4rPjHLcCSBSsi6/pEuZ5AYcvyZ2LrTm1uWRCGmq3Zk4ufg
         EzMOWHQp0/FQb7wFCWEq8HHQ+GMfkwDhqx7dIMJmKSNkPnIFw/rQXks4qXD+2wQmy6sB
         bPRxNVMldT+jl1WY5KnuvM8DaD73kv0vePlGomal9goCK2RGWTVcni2/tfFofuY8n8Tx
         QuJG2JK6znbqn5yNG1VAVawXHCgdFkLRHhIdEdvuI1/VhKU5q8daNxqMEbykyfh/IQPG
         nG3LmGdHGL4DZTDTVax+EVl9dxfR9dtA0bsBdC6TRKso+XhCDQVHRcaGpeTzvnhCwP4h
         Nw/w==
X-Forwarded-Encrypted: i=1; AL+hErHNfB9T3tzYvJacgo7u0HPQNQ+Hkfp4Ma2WlM4pZT7TyS/o8u+6rgm5WCNII64kfDJapqjacWY54em+@vger.kernel.org
X-Gm-Message-State: APuU4Z9IU0ShBVJjddffnYAuqDsh5ZJc9EzxaizIWaUYnueFB2eXNMGf
	RM7hnTEbSUk0J/wOs2PtJg3n9k4tgzlG9Shn+DiMcILY6QYoqPdkAtop
X-Gm-Gg: AZFdTZcNsNIXFjuSHBWNJsDoEZQ+9BGAehh+7Z11WmkKbgrHxJBxZ/mPJ0xJSHfSl+S
	cr2vIInoltcIZlJtOdCDbyyhxkSz3tcw1fq3ip4SM77Tuh7q6u3R7qIyCVOti9MHUI0fNpjH3O5
	fm6nxyubkuLsvoZWjl5vS8CHKZwtwWJtDRAKvshamQfz/tiAliSopsDJMxSrpc81uASQRg4k9bS
	EL0LQmQYJcyu88dAufb7XfcAije7biYw0ZKh3LnyTpaJINkshI9ZNyvnP3Zsk2S+V8BJNw5CWNT
	T8MzBf04Eh2qOgzs7iKGHZscxx6iJZFl9HSizXikWDOQkhUkz57rz8LRzQ5leQ8wkqvZHXP9rz4
	M5Wx7Zjaye8ftqA39/Ge7lbCaJfVFZYEvtFlJ9LtLZ5QRLj3dFXM508h7TG4mX3LyuqkPJRgIaM
	wzee1eEoBFMqVrMqsXXVJmv4Xmh6WQI7Sp0OpjUfK6v2gatsOOcwtFMjksjrG1xg1/mYSlDg8Rk
	eqBRMlQL53DIBDRPeHftuNGL08MDwL8M/amQjAsPVx+ywc2jsyh1kc/z6QrB9ibQEIG8LDT72jC
	q+9QxMk21rH+9pvoPJ9XsuGrN8IhznWLsj/P3Dog45UIiDCOWCvgBFUCW/ZKJkumaBN15Y+dQ5c
	/fa3wj9ykpqyvIaRF1Erdsz29H4jUj5Q556vFjRyuYfiEeQ8zTbddXHhk7k5bYWRu01Eck5oHow
	==
X-Received: by 2002:a05:6000:2c10:b0:4aa:5ecb:cd59 with SMTP id ffacd0b85a97d-4abb96423e1mr62596874f8f.50.1796039203790;
        Mon, 30 Nov 2026 03:46:43 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:92f4:b3d7:efee:dbff])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b33a596f9csm35093838f8f.12.2026.11.30.03.46.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:46:43 -0800 (PST)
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
Subject: [PATCH v2 4/6] arm64: dts: renesas: r9a09g057: Drop GBETH filter properties
Date: Mon, 30 Nov 2026 11:46:33 +0000
Message-ID: <20261130114635.2828952-5-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

The GBETH nodes on RZ/V2H specify 'snps,perfect-filter-entries = <128>',
but the IP provides only 32 perfect filter entries.

Both 'snps,perfect-filter-entries' and 'snps,multicast-filter-bins' are
discoverable from the MAC hardware feature registers. The stmmac driver
does not parse these properties for "snps,dwmac-5.20", and derives the
number of perfect filter entries and hash table bins from the hardware
feature registers instead.

Drop both properties instead of correcting the value. There is no
functional change for Linux.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
v2:
  - No changes
v1: https://lore.kernel.org/all/20261125121448.180847-5-prabhakar.mahadev-lad.rj@bp.renesas.com/
---
 arch/arm64/boot/dts/renesas/r9a09g057.dtsi | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/arch/arm64/boot/dts/renesas/r9a09g057.dtsi b/arch/arm64/boot/dts/renesas/r9a09g057.dtsi
index bbaab75681c2..ee8bcd2bc767 100644
--- a/arch/arm64/boot/dts/renesas/r9a09g057.dtsi
+++ b/arch/arm64/boot/dts/renesas/r9a09g057.dtsi
@@ -1664,8 +1664,6 @@ eth0: ethernet@15c30000 {
 				      "tx", "rx", "tx-180", "rx-180";
 			resets = <&cpg 0xb0>;
 			power-domains = <&cpg>;
-			snps,multicast-filter-bins = <256>;
-			snps,perfect-filter-entries = <128>;
 			rx-fifo-depth = <8192>;
 			tx-fifo-depth = <8192>;
 			snps,fixed-burst;
@@ -1770,8 +1768,6 @@ eth1: ethernet@15c40000 {
 				      "tx", "rx", "tx-180", "rx-180";
 			resets = <&cpg 0xb1>;
 			power-domains = <&cpg>;
-			snps,multicast-filter-bins = <256>;
-			snps,perfect-filter-entries = <128>;
 			rx-fifo-depth = <8192>;
 			tx-fifo-depth = <8192>;
 			snps,fixed-burst;
-- 
2.56.1

