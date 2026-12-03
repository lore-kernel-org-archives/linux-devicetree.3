Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269023;
	b=Zv7coe3rOvoF6cYo5gEAWlspOsnGjQDu/Awf6OEDWFvQHTOvsDmubI8IYumX0fMfLdLO
	 OEdhhD7GwqK6WkjD0vYYrl5yP8DOSx/tpMWuwxxatNzfmsr27XNa+KYvh2OEhSiHH3Tl0
	 o88ANlXm8V0RWQny+cRMd4U+8Ybr/JRVEU9EUsm55jCs6HBPi09kq8WPdbTdA0zifKO/L
	 OpdB3ofWnr6IbccZwVHuEsY1vyEYxRVyxNjUk/5jWzCBDyJmpld3ESz2xycmr6nnyrv84
	 IKI+IPgcWPAwQ1dg1oFW/zIXqruS5T2qHzuvQiJhM0kbtt9B/Er0hYuwIg8Jg+Y7sGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=rJZ9OzDJxgkaATAHfpXlFa5nkeDnNrU3dtkHaHoTvxo=;
	b=gT/haibcL6ci+0/FSJk6ge0vTBRIJLeMN4rNJbu8Ed6py/gDpXmYwE3NHuHeplE/3Ybs
	 dabiUxabWO7CN39JMWiQGZNQcUnPUeS0Iro9MGc/7TmQ6wbzzNeTJRDOoIVoMg0XyRrpz
	 GdYQnyrNCMuG2wSPMudOa2VDj3uHOXQhzMUWh7sVHbkcUYbqwKe9baTGhaFxIN68+PkQH
	 1uhpnH0lx5FxI02dyT9UYYNhWb+uGBJlKmQSIaxpZ65mMhXGwgKivuTGsuXwBp4W0xN+x
	 KJ77GZFTIgxXCHlsWRTJUwDm/BsMGFfbf4wtOcF62bLnGkXxA4oW8HfAneruUf9gA/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ue3iodaj;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74DA3606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 03:37:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74DA3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ue3iodaj
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso8267441a12.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 19:37:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796269023; x=1796873823; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rJZ9OzDJxgkaATAHfpXlFa5nkeDnNrU3dtkHaHoTvxo=;
        b=Ue3iodaj4ifleBluZM2OCPVDAA55OJfWO7PABFnHyEb0wc4XYcrPylYfg8N2pAB3dq
         VhQr9k17leibKtsBrx1b+nQ0JpeJNiiykhGH30HsHRZipxukaaNAdWpn23PeMV6R9jZS
         4eyg6g1H4/OWC4rD+bOVd+zx89pKgx016fwycEwHsEFhy1KJW+baGlApH0ygkxPTpJH7
         EG9L7jAIxUPfQBloRKs7bJjv2m71ixmoYwtKfWaRBX77COq+WkaiCutlKvMd7V3MYGQT
         GplbryWS7ejysde6Q/Ois0WMg976SoMPTrXITIHZnm/jLHeDkM87Ymm6P3l2tNuhiOvP
         hWwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796269023; x=1796873823;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rJZ9OzDJxgkaATAHfpXlFa5nkeDnNrU3dtkHaHoTvxo=;
        b=M26RXoprPaKjenRm8g9pms9YpBJFmqGbSErtE3xaA3C44vBFwHs07c3Qi8l4OretmH
         ggOel7x4B0BKG9amWAgVy2z0XC6o6jR6tHfQsjw7AMwClvPErS8v537gxD9JIwPpsFYQ
         CEa/XywiOvOgJ50RL/PYaHJ/LGEJU2XNg6RHAo9foc9ROBIcfDXy7GwWy1T8lYTERVM5
         b6ik9UK+n4emuGKCHUIk2Q1Htnz/XYtkF5kK75OaJNCvgeM3ahIY2us1ZMhbZZ5ALO63
         HdGfXQ8L9YEQatJS5SLXPb3sUb7wvXgtIRGu9KqX+yRYVU3Tm1B0Wom1cP3cFfe5pAyL
         95/g==
X-Forwarded-Encrypted: i=1; AL+hErHiA1y/vw0ggMooGj6Xw49u13ZeFU69Kmw8E3UoiylYrCPl8svE5RUZBU424G1Q09QNVww1JBmt8Op9@vger.kernel.org
X-Gm-Message-State: APuU4Z+XOppBX27p5wv2ZdaJZhY70JkeuRdep7PF+iDA7BJYGUgtUpUw
	kXWFTMgwffkuAQght+v5ZAd8LcPKG3S5gKgV7iNNDPVaEmqa3LelYRF5fhOZMzOM
X-Gm-Gg: AZFdTZdwwdRomboGexdhBrkpFnLAtBEwRYtzjAh0Ohf9Zjtnb4KRn8q+yOn9zrWKXit
	/QxKsE/SAmp1r0eXQXDPBFUW3fALeuz8h1qTJtyHgWHLjlE9v1P0nAZL6VnbWp5obaO4rxDOrQD
	OWGSjyNZx9kSJSLSmI90TTrDKAEQAcmmYIy6us1oUOU9MUAMmTwpCDP9Zqe/e2G+kDueBs2adJa
	+DM2+wUL+hh0ui9yQuAJ69OOlMhYv4+giE340EveLQmMLUZ8iFyPZSPwFKBxAQ6dFbfBAjom1fX
	PRPFzbaJYJQ5KCUrIUdBhMu4QDQHBtHXtfNhgSIrAxDXaSv0MMffZaUV7C4lDN+O9wX/wbIyj3e
	xw9qX7e6uBFCXlrxZ7CZUaJgQcIoFunkBQyFone+3FGBbfKV2h1EodM0o1ibUK8z9dZEdf1T2qq
	s5CDcN7J/3pkEyBFrg9QX9V4pYdDDCsWDGwnEBRIWxjRmJ+QjSW0S1CfDTC0DOHD6a/KEWzDuIK
	ewICQFJFji6mxEUgKTYVitYwMa+7B9503gnkbKg/zdT0cKL2JqzG4KUD6A0K4MQ0/ZhrnTwgqZS
	uOeyteiSelE06jcO44wFEniBoy0cVTuZhI+Rjp7kGIis
X-Received: by 2002:a17:90b:4fd1:b0:3b3:fc1f:a5ba with SMTP id 98e67ed59e1d1-3b41cafdc52mr41833269a91.44.1796269022624;
        Wed, 02 Dec 2026 19:37:02 -0800 (PST)
Received: from morise.tail.syca.top ([20.89.104.82])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfc8829sm23229832a12.8.2026.12.02.19.36.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:37:02 -0800 (PST)
From: Zixian Zeng <sycamoremoon376@gmail.com>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Yixun Lan <dlan@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Aurelien Jarno <aurelien@aurel32.net>,
	Vivian Wang <wangruikang@iscas.ac.cn>,
	Michael Opdenacker <michael.opdenacker@rootcommit.com>,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Chukun Pan <amadeus@jmu.edu.cn>,
	Anand Moon <linux.amoon@gmail.com>,
	Andre Heider <a.heider@gmail.com>,
	Rob Herring <robh@kernel.org>
Cc: Zixian Zeng <sycamoremoon376@gmail.com>,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev
Subject: [PATCH v2 2/4] riscv: dts: spacemit: k1-bananapi-cm6: fix core board EEPROM page size
Date: Thu,  3 Dec 2026 11:36:20 +0800
Message-ID: <20261203-fix-bpf3-eeprom-v2-2-4e62be7bf32a@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203-fix-bpf3-eeprom-v2-0-4e62be7bf32a@gmail.com>
References: <20261203-fix-bpf3-eeprom-v2-0-4e62be7bf32a@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796268889; l=1022; i=sycamoremoon376@gmail.com; s=20260926; h=from:subject:message-id; bh=UlYD5LZ4OadP95lRRuCug9/Svrmb4iBPtMWDNlmTlwE=; b=3HyNgCxJ111zngswszOzazOANGFopNsAyGypUD5bqwtnyGX1dpDSNjg/lnYO6upxkUrcZXwBv XBFAL37GY3tDkYiMk5le6I8M0I/FTaQ1TPlfLzfzKdY4EymakUv78TJ
X-Developer-Key: i=sycamoremoon376@gmail.com; a=ed25519; pk=xO+BwE3DuX3uCUVEo06fonjJtjMp0vUdCPuPP450qO4=
Content-Transfer-Encoding: 8bit

The BPI-CM6 module carries a Giantec GT24C02B EEPROM on the core
board (eeprom@50), with an 8-byte write page. The shared dtsi declares
pagesize = <16>, which does not match the datasheet.

The IO carrier board's eeprom@54 is a different part with pagesize = <16>,
it is left unchanged.

Fixes: 46a8c01700ac ("riscv: dts: spacemit: k1: Add Banana Pi BPI-CM6 IO board")
Signed-off-by: Zixian Zeng <sycamoremoon376@gmail.com>
---
 arch/riscv/boot/dts/spacemit/k1-bananapi-cm6.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/riscv/boot/dts/spacemit/k1-bananapi-cm6.dtsi b/arch/riscv/boot/dts/spacemit/k1-bananapi-cm6.dtsi
index 81c40df2a366..ee8dd0e6fd5f 100644
--- a/arch/riscv/boot/dts/spacemit/k1-bananapi-cm6.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k1-bananapi-cm6.dtsi
@@ -72,7 +72,7 @@ eeprom@50 {
 		compatible = "atmel,24c02";
 		reg = <0x50>;
 		vcc-supply = <&buck3_1v8>;
-		pagesize = <16>;
+		pagesize = <8>;
 		read-only;
 		size = <256>;
 

-- 
2.56.0

