Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851040;
	b=CCAuw0vdgzQ5HVURzbGfmf+NoqzdX5Ex5FRoWQEanw68XUN5yCnyGhTfRP4mzz65mvrG
	 n4hbk2u8rthjgeAFAo2ewdgjcUc/plNfkT6ud0ooQUbWW+D+Mg0bN2kHSZ302azeMAJE6
	 Hn4Vlx2u6E6iswQJopxY02GRALBOofQOu07xMeoGM8M1LaJqyF/qWrQYip7GZHoW07aLm
	 KdPnFn8hIbjXmwfcagq5Ibnd8F5774iY7FQtDyxmAQOQHqGKOqoBEAP08HUXWL2NOTLha
	 RxSCuoV9Gld0U8Pab7vV+YiKKG3ppqCOD4DViItCAItXS/P4hJy78uKQHsdTeJlGRag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=TKxogOx2BvHpC0fSDrE1/UCQgd9KirkQ9fRUasp57Lc=;
	b=AcJo9vB9fs9PH4Ty4HmlVKFRUH6cqANsFf6ndi4KJT3RI6nhPABXP8G5a3p8okIcgBk7
	 lJE3N0AZAU9y9TcoxL91k7aa/lmP4HiwgTdqPDaFvNLiwYASnNNWOQg/HGm8hWC8Se+cb
	 BFGvGxK5fkBVSdG9ybJYB4xoGidBCzEOwNvLDfsIXVgJWCP+6ot+qhP/PtuIQIBfQF8Ge
	 E8uCoJkFq290p4B4H4gIv5Si8oIyyZWZv3W9w2kpcxN3ymhwav0tnJADjYpGoQhH+FN7h
	 pQy4mZPqbtUyTN5Yf9rc9f+7T82ybKfkkVpddiCwr097CJaBmT79dMxG1KEPw0mwyjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="TQZWxCv/";
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93B7A606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 21:17:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93B7A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TQZWxCv/
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-33c10faf6easo213438eec.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 13:17:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796851040; x=1797455840; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TKxogOx2BvHpC0fSDrE1/UCQgd9KirkQ9fRUasp57Lc=;
        b=TQZWxCv/KRGzcGJgwdyMPj89+/99wd4fZovg6MCYK4cMzaB32sm9+P7rCc7lKiS+NR
         9ERBHG/1jCyaBj4FeyHpm+wHGaMkyNrQAA1osb/bsDtseFtoVqSQgzrB99Fte5u29zlJ
         ZNhOFRJ1hD6tsZ6DgppEUQP3P6z/k4bHmv5boVrqOC01EXIGEsTtGhyFJRFWrA0Evnsa
         PqeLIrB2ZuVI1eD0ZZQPJ1nLSxZZbM3gsC3f4mhazkKcB/rm16ssDSYz0YEf2/f/FWMn
         gZmshRoDJ9GGfTB7jAFxz96aDn72KBeEXReXmwpYik3m+ATRXaN5RX/X8FuZh0afupBp
         CtLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851040; x=1797455840;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TKxogOx2BvHpC0fSDrE1/UCQgd9KirkQ9fRUasp57Lc=;
        b=itU5Zl2npu0Nh4RaXyRdLXXOY7rz44Ik5xN5kI8FO6539ccHh1wU34HpPGJOX6X0na
         ftqBAn7KtCkcPthp5328RLZX779lQJmjlfhKnAJBkwzh/tel7NCr1ZzRsR9euIlhVAdR
         VL2wm4742uFAwZjqskEctMNIqrKOSThXvP6NtKw3cBWBfi0RZ5LeuWIHBMUnWrZghydq
         PS0faO5ebHVDBBdC+Us23DnkwGjyJ+OVirmM2vQXzRnLph/+j7j3fQk98Jz40bOVl/CC
         IU098UHlxE9nk6WyRso0nZbBdbtdgndBcg/3fSN77YGPHt0xBleK0Ht4YWwJ7ZZ4WPtD
         X0jw==
X-Gm-Message-State: AB4q+uGNHguUvLCd49rcohjEbmzcjS8kFaG33kQtmBf7g5qUTiM0LiOk
	5IgSo4ZmU80mqSRmDqJoCasUHg0Upt5UOpuc5COFqmKLtOtphDTn0SkN
X-Gm-Gg: AZFdTZd5BxR1wkmfFw9crhBv/9sXo4KfGFFuKK3RZN0oC5QTUgu49qW68JiOWjlQYxC
	mJCzKQznejCRZzj+UO5BoOHnlCH30QUNPUtt9DM+x/82F7CmcZjADiSKcBRJzmylZpx2evE5f9O
	Q2m6v1Phn2W7Hrf+Mf8mtt1Avm5AuuA2hqDryyjJcL7bH8tLGLUWy48eQU8zFHDzv5aj0kfwDhX
	LRRM9cjxwxRbwIiFLDDQCltCcUecqONSaLzUL9BykWhDG+x/3NjNUU5pb4qkjSJyV8o+WRpeYh5
	5z/symEHHjTggYNtF05uDdblPdW5jH2GdECcj5eugEnrEE+Taca5c/rtTw0Ig91ozZvUcUhiayD
	BDo/pha5JzibAhmuvP5DRYMEV9ofpTlxYhYD0HoDAZzDhFlpDVOQP6FP/7BSnQqLePBIgHsnSge
	ICEf18P4GwNZSLcnFzNgA8TY7p2NF/mFkouqPKT5ex0KjmfRx8iQ4shREtk36C7yO24fdcR+/95
	HVtptkmg7JQ+k89EXp9btFCfrKAr2/+9F9Jsq34IoCpvrpCubIr96XqU83Op/eUyNKDrSS+U6Dv
	aMzlw0mBXWD4zl6tVZVClsKwJVKHYsZloVJCKmsV5g==
X-Received: by 2002:a05:7301:c00f:b0:36d:5fbc:8c8d with SMTP id 5a478bee46e88-389c3b9d136mr3728852eec.2.1796851039632;
        Wed, 09 Dec 2026 13:17:19 -0800 (PST)
Received: from [10.176.29.252] ([2409:40c2:5058:c651:76df:dddf:593f:7c65])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6ada5sm11624282eec.10.2026.12.09.13.17.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:17:19 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Thu, 10 Dec 2026 02:45:14 +0530
Subject: [PATCH v2 7/8] ARM: dts: ti: omap: omap4-panda-es: drop redundant
 fallback compatibles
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-ti-omap-dts-fix-v2-7-4b0904c4688b@gmail.com>
References: <20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com>
In-Reply-To: <20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Mark Jackson <mpfj@newflow.co.uk>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-omap@vger.kernel.org, Bhargav Joshi <j.bhargav.u@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796850955; l=897;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=SmNs409/H7+v1efIkeAHUNJ+HwrPcpf9Bgf7WKxy1H4=;
 b=fh/e53DhUrwqcoXXmxS9rw0Vh+m8pdV8l35g+al7ZGp318ANlF9yFP1gkqBYnk6juwCm5b6Wn
 p24uoAyD9KTCAOeJ1ZpIuU6FU/oK9DnWuucc6VOszqikkAbeZjHNhYz
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

PandaBoard-ES uses the OMAP4460 SoC rather than OMAP4430, and no driver
matches "ti,omap4-panda". Drop both redundant strings to match omap.yaml
binding.

Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
---
 arch/arm/boot/dts/ti/omap/omap4-panda-es.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/ti/omap/omap4-panda-es.dts b/arch/arm/boot/dts/ti/omap/omap4-panda-es.dts
index 70c609811d119..2c7de0bb02d55 100644
--- a/arch/arm/boot/dts/ti/omap/omap4-panda-es.dts
+++ b/arch/arm/boot/dts/ti/omap/omap4-panda-es.dts
@@ -9,7 +9,7 @@
 
 / {
 	model = "TI OMAP4 PandaBoard-ES";
-	compatible = "ti,omap4-panda-es", "ti,omap4-panda", "ti,omap4460", "ti,omap4430", "ti,omap4";
+	compatible = "ti,omap4-panda-es", "ti,omap4460", "ti,omap4";
 };
 
 /* Audio routing is different between PandaBoard4430 and PandaBoardES */

-- 
2.56.1

