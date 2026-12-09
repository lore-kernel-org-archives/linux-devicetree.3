Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850992;
	b=jWSXq7MZnA7yqiujyoykfXgWr/UBzQqBLSgKi1/g6rCb1HLCDofu4NArrw06cOJw3bie
	 2lEZfM9pMk1hV8TSn3gQOMUwrk0mgM+UHMCvs4zeEkOZB7a/VYs9shPVMkbp3AmMqNhtA
	 nImBZkV0e7RUIEYnf8ikujLeDijsVG1oMxkarRS5p/Q/lj3z03edvRqT/nHDSLE4mTFB3
	 BySOyy6h5b0TVoXNqGv8gT3oot4rLALXSeQcRCEviMzjj91rXRk+KlOFDKaTK2Tw3mjUC
	 d1K/FWTPu3+TunyMuyOHyNxeaxFTYh62oay23wjqxNMEDCOQfLt/we43v7nBRKqdrKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=nCKlINStfEqmzV0eKS8C8N2yWwcg6J+QZVr8a0fBgYg=;
	b=t0tzVrnhICnXnVCk7TE1NghpP8Yowdo4LcN3EzAdtTGH3sl+LY1v0rPqEjDvCMGaPvxt
	 iqkRwPvyuWLyKQodkOZtko6aTtqFdPxOpS9QNKspUDyu7Vq9fUP2okqQuuqN9rCrkeGKJ
	 v+NiIf8/m86vA4yc8T6d1ViWhCOJhI4jVu4LvvV0J/1UmIsDNNnxflqO8wdRhzkvT83m3
	 pIQx3ItamZqu7FX9LtFaFQVER/JwRU44ZokG81Uh4vsBTVz9SeaAJ2WUXX5w5AVi8H6Py
	 DFQiXwcsTodLc1rWHTYMUaChykYgmrymVWa6xQyOtm/UbMGaAMmI1kK75HlgH8W+8iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MSwiiQ3P;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24FFA606A327
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 21:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24FFA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MSwiiQ3P
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-387504e3f72so145132eec.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 13:16:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796850991; x=1797455791; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nCKlINStfEqmzV0eKS8C8N2yWwcg6J+QZVr8a0fBgYg=;
        b=MSwiiQ3Pd4dRd/FdV3W2fD1OaztkCd1EBwaqDDj+Xpcpe5xAj0N3X4/+ha7cUk/tOi
         ba8t3r4/T/K9/kLLKwAJXXhNJsFEDrqXerxXJXKl0F8Ngr3sTjeFiQzaj4MVvnrWtOP0
         ExVurYulupLrmGNKV+0zs/x9nqHfDFgJxaWdUc7Msk7nje5NJVdIHZ0qhvP80N3ExiqB
         vl2Ei8YibUJW7OKqInIXao6NSJyfUq05LuBwGWZyGWk6L28vAnm/9vPJr/db4MAXNhp2
         bFmitDLC0di40+Xy/2bDkEvzIPtsvGY4fmrXQ7zOZLdyEt8vCL/mEfHAXKbG+ZdLokpr
         VaUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796850991; x=1797455791;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nCKlINStfEqmzV0eKS8C8N2yWwcg6J+QZVr8a0fBgYg=;
        b=EKfwrVcb1cAa1VCbGUfuCG4SaPp6OAacdRqbxqpa1GQeo9S7F5uLlEgT3G7AFp4k1c
         Bq4umHHSHlpaSnu9UpGnC1jyt6KKfzTlan/3StenvmFsh/0UwBm4y2xlGaVxb1VxARU5
         e0cCK51FyxtqxBtCnVM1/cWPh4GWaDq2QAfNCErEXtCwxPluvyr88AH5NyDSx7DYuuiL
         whgZdxxBoHlpFdyzJovFFilQlnf7IGWKtLG/ZOYpiJVHnA2GtpOS5yYy4wrI9i7aPx2y
         flp47TZtIbXenYFkJflEkId8JMqGahEdarcUYHNOeHa13SfSl0wQtwT3TESUklTsrzEr
         TRag==
X-Gm-Message-State: AB4q+uEEEcnbrFLeKkJTZnFZHS6PTca9RLhFLAbYRVM+/Gk6t+5n6ZkX
	NqCw2AcYxnMtgyi2qqlFQ1bxmVN7kA8A4+TeyWwlZISgxBIWm2lTy1+t
X-Gm-Gg: AZFdTZfDBNqM9p7PSnFeq5Jj1ByodSzBL6Q/XsdN2irVjGk9VUgp3mtAKiDueHbDlMS
	754Bn0WMT6zWFTApxw80N8LlSd1kQ4GSiu5pRc2/yzwwz/sRCqt3e+Ad5B1+Mh2zkcJsC+/DjH7
	zjX1yAbFJDltdwMWIoT8LOPyeyVa6T9XOVrEfILQzOpUw7HRvA8OKorxMCyT60msVpRrHe5I+A4
	OhHgXHZD455JdRtGeKMIWS7FJtZ4mICwRq31+2yhXKko9p6RkN9VHkDncSFkSybOKWOW75AbKD/
	tOm95o5tMAsdbG+2lpW7Fb4Hipp9MD0fo9vSfD8GBnGMIDYBcdEBw4KP9HhkxP1eBaV5EHCB1ta
	6EtUu3lb7KOUjrypHLv+7YVolXX0Vvu0AFy+C/GHXiKw5ksKXrNRrY0rELdwsgAyFJn3c1TCk7+
	+GhY7uhoBkyeM34knPnJrWMDiyX5d8RIyMCpz+WKwLpF2RJJCzx+xaF3yRslFWMmkd5ZShnkGR4
	hs4RnVD2tKx8I7GDxe7xQiNSbMX1ohymcsEXXNi4i68sOdmTrro/it4502QCJaIlP1IJgpOFUgS
	nhR3uBwoRlVu0500b5P8PHIH8h8FJVLe1Z623V2dvw==
X-Received: by 2002:a05:7300:a94e:b0:36d:cd5d:d809 with SMTP id 5a478bee46e88-389c3a8332amr4982815eec.1.1796850991165;
        Wed, 09 Dec 2026 13:16:31 -0800 (PST)
Received: from [10.176.29.252] ([2409:40c2:5058:c651:76df:dddf:593f:7c65])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6ada5sm11624282eec.10.2026.12.09.13.16.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:16:30 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Thu, 10 Dec 2026 02:45:09 +0530
Subject: [PATCH v2 2/8] dt-bindings: arm: ti: omap: add EETS PDU001 and
 Newflow NanoBone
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
Message-Id: <20261210-ti-omap-dts-fix-v2-2-4b0904c4688b@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796850955; l=992;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=5WrVHBzqWY7QDdZBR/faJ9K+walJIwAhIWosDWrRIvA=;
 b=u4xeyEx1P5K7xiimAalse/UoHu/N/NoXXgVA47f6FXJiN73cWTrviG6WtwNLq4NWL8Qzr3f8S
 s1iK/HJF4FnCwcwGWFxeQUn1ttKmxaHnpNjyV0b6iBBGY2LalhFNrwU
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

am335x-pdu001.dts and am335x-nano.dts are in tree, but their root
compatible only lists the SoC compatible "ti,am33xx", so it does not
identify the board. Document "eets,pdu001" and
"newflow,am335x-nanobone".

Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
---
 Documentation/devicetree/bindings/arm/ti/omap.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/ti/omap.yaml b/Documentation/devicetree/bindings/arm/ti/omap.yaml
index f694dcbf23486..80fb9c3a95df5 100644
--- a/Documentation/devicetree/bindings/arm/ti/omap.yaml
+++ b/Documentation/devicetree/bindings/arm/ti/omap.yaml
@@ -105,7 +105,9 @@ properties:
         items:
           - enum:
               - compulab,cm-t335
+              - eets,pdu001
               - moxa,uc-8100-me-t
+              - newflow,am335x-nanobone
               - novatech,am335x-lxm
               - seeed,am335x-bone-green-eco
               - ti,am335x-bone

-- 
2.56.1

