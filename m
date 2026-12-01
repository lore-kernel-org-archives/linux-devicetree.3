Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796155825;
	b=RnF3dhlS2WK3nTLzTlfnJnSakCG51epzBKHo9qrz9V+f5whuqkJoZEBcquuc68NqZwc6
	 DPMIMgzxgv1pginnFanutMvYoM0D68X8HqwCJZ4vZ72GOyaD7JtqNy/bKd8QYJ7wL/AE2
	 3I+9OG8WWd23XWSoYlDLEJ4i1caiwwGb79dYzGJdk69snYDel9MIwFiHJnjyTxmCYTuXG
	 dNNLyZ591sWk6rnbIbQdSgeotoqWabN6iSImhdN0Hun548ajRUbsy4BmPceIZnEFm+n8N
	 7OHuCevQs7zhKUwSNz1F5Zn0xKCB3c6yPPsoCu7cpXJurd/rw3yeYbhXHp4bzgtXnlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=fhdQyf6FbFbh0WyyBUC7EygAiye6PpyKpdmvafidO2U=;
	b=p6McwELlFnnJ0N89YdhHw0T/+aNdx5rgah2cZFMC2aWJp8RwYml2Xs/zu9oyHgGwubsG
	 j+6o8y8tesusiO3juJkCvYod4BOf74jiw0YlDkJmKvpkx0HMaT+o4M08tKU9O7TMknNpG
	 OrRzMA40jY4e8kkTXwoYHaExUCj8wMlh2eFXyMwHK7WtyEOA6clKbI0W5NIMLV8km0ics
	 Wmd4NKFf8bBQCGTSSUyIfbNa7D8fKsfgEpiw5oac3PowpA1N5GdoPQni5YzeJUhUYiTD3
	 UePyDwODP0KnXcqZsQ7YXFS/NX7RLqSmi9y7/yPWAPJBFW3D3H8OKM1YDloAYp2zBkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U42KpPsX;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF3E2606A337
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 20:10:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF3E2606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U42KpPsX
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c51d158acc6so751566066b.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 12:10:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796155823; x=1796760623; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fhdQyf6FbFbh0WyyBUC7EygAiye6PpyKpdmvafidO2U=;
        b=U42KpPsXB/XwhZKNw92wX4X0MSYZNA2lVwmnAuXoLXqEmRXC11MNXrdxSmpCTakcvi
         qw2zpLqA6RrDkEUyvnkFYW6KpMFi+jpr2ixYD5B+xfCmFevIoWi7uOupOyUL5TzPeSaY
         Npc5x2a9qprVmCMyRugaDBykb7UMG5WhfZG6HiVg7qDjwoafnkVSFPZ0/4+Zfa3beRf9
         +swbZTdSR2KqZ4XLyHbzXct1NKPLzWUJZDtEjZZ6IgJVJTfkWKMFAKbOctlg6ZPQWAxs
         5IwQt5m38xtIQ1PPW1Qiip585etZ2vlnEl4ohcklSG1IfKNtNJCMR3saT+fB5Tm9yKHB
         eD3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155823; x=1796760623;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fhdQyf6FbFbh0WyyBUC7EygAiye6PpyKpdmvafidO2U=;
        b=SZH+b2ogIKNGIDP6J4uak0wOGGkm5C3IMniahu+/44aLu/lTSSeCsxUSbckY9FYmgm
         wzzK1BPlepBmX/SOViKAe3lNs2o/LD808cc1ydivWaBmg8sg6zKvAhNt1Uw8ChjEt1uJ
         YkZtJ4fzwni7/qXsJ7VZ6aNTl0lKNhrCMLJS6YqAjFA5a1hlLz3ZZoGzwUQOTMac7QcV
         gydSnkrjUfLnGGJEjr0Ftcclv6dH2YOLBsa9k/rPyH8vRsbRWyoFeBFISfgrmuX98bu0
         yj51eu9raRzvSiVd3M+lNezmxYIUK9wF6CYXM/NQDq17X3UXWQpc0V4ptJkNiMRgyh/b
         zfhQ==
X-Gm-Message-State: APuU4Z+CTPalEn9JE3i94uf503+r7ychkW0TV2flky/cItYf0OtzNjAK
	F8sdfuC0HrJfkyaO4pie6Rzpk3RB0yXTqrHprqzmeUB5D3MKWK9BuE+u
X-Gm-Gg: AZFdTZdzocbKhPfQDVze/hfh4fQvtAFE/8XG9QmuiW/LXLqv1p/rFUE1KIKSPPmhe3t
	6iADxNpkoUBLRMgPMqzPnp0b5fw5KJx8YGf1H7/4tC5Bg9QtG77BH2hIWm+ZNFw4UnjHiA/APvv
	KNZsnLCcQjlHoiapanJYes42thxwcDMrY778dM414uuDUdUVvtK6WEOsG8y9225oM0bXk4JY+H0
	e/fs+cJpPN7qkIlAcOp2dc0anH7KcOwz3eKg0x2eSGU1nlIB5+PmYQrCWOGULPbsfjgj35nQzot
	nF0YM7rqm8ofNwCzBTYTwXFA0WAS03+bOQ5tfIhMTrqoyqvfLdCrEwGdBRPxHQzGAEdsISPbcqZ
	FGEw8roOIEtQHK71PinNScX5nIA+fj7E7lrrFUXkRHS3q9iJMD0ZFlKRMQfomdCsWnvqnrcOmlx
	N4oHTZmld0thaNJakR1jYbLMVqZhxMHvKWDx8x/dgYzNQPmW2I0yS1qLlE+epNxR2Ca56c6xmZu
	uhxVTQPQxqyiSiAmRc6dOtT8t0Rt01sHNlCLa+QXGi1Ya/N5slyLKgnp9koUA6S7ib9BaA9U8eG
	+RtJ4DgCqsNRQ3CUW8BI8VM2ocEcTuI2hXtldVTgRQ0g1wlwN670rc33geOMyvTg
X-Received: by 2002:a17:906:eb56:b0:c40:36ca:9d1b with SMTP id a640c23a62f3a-c513aab5575mr2417289366b.40.1796155823390;
        Tue, 01 Dec 2026 12:10:23 -0800 (PST)
Received: from [192.168.1.100] ([163.245.50.13])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fd431524sm299863466b.32.2026.12.01.12.10.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:10:23 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Tue, 01 Dec 2026 23:10:06 +0300
Subject: [PATCH v4 3/6] dt-bindings: timer: mediatek,timer: Add compatible
 for MT6895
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
Message-Id: <20261201-initial-mt6895-v4-3-a7079f1d94db@gmail.com>
References: <20261201-initial-mt6895-v4-0-a7079f1d94db@gmail.com>
In-Reply-To: <20261201-initial-mt6895-v4-0-a7079f1d94db@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Kees Cook <kees@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-serial@vger.kernel.org, phone-devel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2

Add a compatible string for the system timer (SYST) of the MediaTek
MT6895 (Dimensity 8000/8100) SoC. It works with the existing driver
through the mediatek,mt6765-timer fallback.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 Documentation/devicetree/bindings/timer/mediatek,timer.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/timer/mediatek,timer.yaml b/Documentation/devicetree/bindings/timer/mediatek,timer.yaml
index 337580dc77d8..ee4af54c29b5 100644
--- a/Documentation/devicetree/bindings/timer/mediatek,timer.yaml
+++ b/Documentation/devicetree/bindings/timer/mediatek,timer.yaml
@@ -40,6 +40,7 @@ properties:
       # SYST Timers
       - items:
           - enum:
+              - mediatek,mt6895-timer
               - mediatek,mt7629-timer
               - mediatek,mt8183-timer
               - mediatek,mt8186-timer

-- 
2.56.0

