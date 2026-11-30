Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796039205;
	b=3kpVy0jrbonvhBYuMEnzGdyciqa/m2EZpZjDj+oBRd7edsLjoORc6fF/e+ifjUTjxJ65
	 FmhEs4iC96QIl4SZr4S73adsqPV4PqOCDGmIfc6k6AT78aO68ZrNLh51ZB7h6CJWqV2zX
	 Ze0QMa0DToPth824vmqEwoNqPME4bDQKrqTyJNGeuX76NS2bk9mYwWgdhkLPbiMoTNc8P
	 xVwI7sn/1Nwke9sAuoedwNoe2cDPJ9C5RZBIZ//YKKwUIvgfILhKDvGqMtrUbILoHDMNh
	 rlNUnmvxU29X6gz09yBScs1LG3s4Gzyfu5wffgc7WOimJWLeDt04pzx4A0Iipw+cuXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=b/jAe91Vj+PeL2yrAVEzLWxVnFnGgHu6MPpUyRPIpp0=;
	b=1JYXTdjgs4PlQz6XUMHBoIm3Aph9+DCoy83rruVybIjq0tE5HgUAEmcT3LQab/p7SG3p
	 jGdI6J/lLhez+1q0KTxI1GkFfOVIuAlJppPV3T16/eHHcqDu4KwyidScO8vlumfTjs94H
	 de8gM0CaNA8Qje3MLQmYUhnRaq/S13TawLFg2gcGTa6G4oGABrG4qESiVmYLPu713nzGW
	 189V9ynFdPDTKtrrCyyJxOmoMYfH1VE9H8uenNXAiHAR8WlZ81bpScIZOZZ7QuGO089J3
	 OxunSNQ1tn862/m6GvXzWFg7b04N9mbJ9MRf95BB0wfxPC/AhUmiEJv9X7lz2VIhZyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dUZeMR85;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF33F606A327
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 11:46:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF33F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dUZeMR85
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so9054242a12.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 03:46:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796039203; x=1796644003; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b/jAe91Vj+PeL2yrAVEzLWxVnFnGgHu6MPpUyRPIpp0=;
        b=dUZeMR85WD3VsUum9A5JlbpGDDjUoE58vSicaMh7rYC5620OkA76ePqsSraru6mcvX
         7Q3bGUKBOfy8cLREYtqFezmGRqkFrboX0Je1UNRA89DWwdQZKQEZeGIHq1xrb+pmbNRX
         q6Bms2da5eKa3gY/Y1LDBOlfxaJRde8pI42IEOeUdiQXODT7bBlN1SfuEnhZsCjtKYZ9
         6Awtw4ihtBzrfVKvQHIdiUshD4v74yezrjAHaHa3Bj5gRMz+7HC6Fo/6OLm71uhn8Vk4
         qcXnyUvExiQA6jH4i1Kqkpyb2mgSPsmHcwo5+pMrL0rWXt6j45TDINnxQC5oBQZn1SEa
         T5mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796039203; x=1796644003;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b/jAe91Vj+PeL2yrAVEzLWxVnFnGgHu6MPpUyRPIpp0=;
        b=fSJVOwjmoudTiRBYM2IbNYKxv5dQhpH5J51FBZPJlZuJsH0HC5jzLlVKkE1NDbkzRk
         sNyR1tefddD7nrebe//Wucy5OZcktoWIJjFvDOHbKMoP1IeXzyW2nYgcrEyPdyi+NK4z
         uHiUN5yv8SFgBOuq9UPbx3LRn/gzZcmBztYxYCShxBaGlA3MZcgxLq8I4rvBKZAezevF
         TPlF+NaSDU02SYmIMooTAQ7WMFfokbymTF9OYzQA4S8K1iAXagWUV96EjTSQlQ/2WQAh
         JLt7gok5tNi/X3mWkSNamXlBWBVxglltMq+MCUjbktM/t7RbE3qcWqUmLWjy99nEVlzR
         fhtA==
X-Forwarded-Encrypted: i=1; AL+hErFMhPRF+uc8TBrVZn92ERdSOGELNdMoqQ31yYFbzI/35fHypj7yu3hzCM20drWnxugrKWYT8RFrbWFW@vger.kernel.org
X-Gm-Message-State: APuU4Z/cNEYzVROZO3XfjkciJuAD9fpqVlys3Nkw0S2bk+FHaEGKZ703
	eyJMs7aDa9aWX8o5BLU9WAjSkkqUgo3/yVKHHbgomEF2dYfLAIlu9Qm8
X-Gm-Gg: AZFdTZdzu/iQ8W2FR2cQG7Z+eDdnlCThZVsztD84wOdKBh1EIqunHW/wL+5utFWz1vU
	iCxiRdJF+yiLxlkdI0gTDEXYaPTZXPBrBJrgg6XKJI+19EZrwN8iQWD3hKEMXDZBlyqldL/aA0m
	4n9J8IvFW4S7Xyd5gCOZnh87X4LO1k4m409F6eZgmpHA7M8NNVCfBuLpgRNNdkxBymWKAumfyo4
	q3NCeBZYp3cqie9709PAAey8Hg3f5XY2q4y+JCtixVvzDCh8CE3HNqQtFokIQsV5AZC55zpdA4R
	dq3kFf4wTG2/qNdpFwI+lElRZptt0Jo2RL0DVKfikMik6lnhd6kv1KlkWa+QdUi9AedELi8EAgI
	naeBuzsDgKkdWn+rBj6H2KsatcvSBurFEWDpcdmiwdui4taMNaxmKoD6dmEa9KSmn5XBBAZ1nP7
	6F0CFA9qwEO+RIYt3Tph6RKOCZcEzFmeeR3SQTFanAKTvKf90pVC2flVSNLrOcnFl5Co3cMA72g
	bNhMWGIPUPWTCDsF5uwj9vZCxUASTmrETJOiyDKcJRCFVOCaZxuTgwJKavy3OlqjKgqTvc0z5nc
	9cSmJIQeT1QN59NPHnlN6MdGEo9uWS+sN0zixeX0qLuEMox3yeY6PncWJ0FJgK3Jf3kxinAiJyJ
	DV75+m1gNk1gAGHGAeZ1+fEcMY1B/rlR1aYnvZMISqdjsgFbP9e75JUS7GVih2eqqBwQcbos1lA
	==
X-Received: by 2002:a05:6402:13cb:b0:6b8:6f89:33de with SMTP id 4fb4d7f45d1cf-6ba37f0633emr22321304a12.44.1796039202973;
        Mon, 30 Nov 2026 03:46:42 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:92f4:b3d7:efee:dbff])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b33a596f9csm35093838f8f.12.2026.11.30.03.46.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:46:42 -0800 (PST)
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
Subject: [PATCH v2 3/6] arm64: dts: renesas: r9a09g056: Drop GBETH filter properties
Date: Mon, 30 Nov 2026 11:46:32 +0000
Message-ID: <20261130114635.2828952-4-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

The GBETH nodes on RZ/V2N specify 'snps,perfect-filter-entries = <128>',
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
v1: https://lore.kernel.org/all/20261125121448.180847-4-prabhakar.mahadev-lad.rj@bp.renesas.com/
---
 arch/arm64/boot/dts/renesas/r9a09g056.dtsi | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/arch/arm64/boot/dts/renesas/r9a09g056.dtsi b/arch/arm64/boot/dts/renesas/r9a09g056.dtsi
index 175e24c98e11..f4bc722d139e 100644
--- a/arch/arm64/boot/dts/renesas/r9a09g056.dtsi
+++ b/arch/arm64/boot/dts/renesas/r9a09g056.dtsi
@@ -1534,8 +1534,6 @@ eth0: ethernet@15c30000 {
 				      "tx", "rx", "tx-180", "rx-180";
 			resets = <&cpg 0xb0>;
 			power-domains = <&cpg>;
-			snps,multicast-filter-bins = <256>;
-			snps,perfect-filter-entries = <128>;
 			rx-fifo-depth = <8192>;
 			tx-fifo-depth = <8192>;
 			snps,fixed-burst;
@@ -1640,8 +1638,6 @@ eth1: ethernet@15c40000 {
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

