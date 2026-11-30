Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796078012;
	b=WmJbCiDScR82HV4hwj5+Bd3Uf6JztRMD6mKzWM4qfy0PllRdF/pPzV1ITGZMJ54WkNf1
	 I1mIdyqG47FWrIEeZg81X54d0N0S+QJqQeRU5E5yYj7r63BS7d5Hyd+6V2XsJHHQvi75I
	 VzEYQXh3nniAWxGeC6FfRQVSZrlWsfpFf0d49xGIZCfKtTyuQMoltzERI/WYQnaa2/K9W
	 04IbEbW9Wn3/M5paI4GMimnMxC1QOFTx99BUS0d1YTRAoPVzY7IQ3YRKAcB/oY/G+Tws/
	 hpuH96VN9UqTxbanF2jGbBj4ykR5bMuV6g0XxD/8IRsN/jPn863bfgXw2I8Ytl78E1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078012;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=dKtahzpB64VPtn51rP0Tlqan3GILSmZkK99VnDwrT8I=;
	b=DrlvHhDmuERMNy7Ty8QWebdOH+QaKbPascabYvxMnM2OqlAn2WhDR1tYgLHmxG7Z5Wok
	 IsyY+F9TfcTzyk7iEyGbbffHuBLpkFV9qFOXWcaDkrgGdO7chDLDkTR9yoFVQ8k5MK4nS
	 LyphR7tj7aT5dPBFOwLDcbTMf/K8GsrjkZNQcxl3IZipv0vh6o+mVBhqUZmd6eO7tbP8l
	 uQCMerSNQl4akd4W5HZLY311Gr6HP3qVy5/Ze+eYDXn28OCCVZkp9webLFUlptpqXOtXy
	 Aj+mpOwjhMErDBA1D3urfk5mZbCUeriQ65wsOQDXkzuJr1tfU7LKYcZVb1uJrwhkagw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=DpDw+ptB;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 507F3606A33A
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 22:33:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 507F3606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=DpDw+ptB
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so4759541a91.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:33:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078012; x=1796682812;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dKtahzpB64VPtn51rP0Tlqan3GILSmZkK99VnDwrT8I=;
        b=J6rdlGrbFAVwL6SvAnc8AAdm3lpBb4U1UUz3Uz6NkTvTgFfNcTKF9J9YHyl+la86F4
         UzYSe7aHTCsdplywaBMZ408JuWRMn8JNe8BOAg+anqZ+8METPKxtL92KQWdf2Dy/FYoy
         sqwFt/nrUDp2gIC3tIdgfhBNTARZPqGguzwZQf5VMgVT71UHxFxb4mflFk8YPWBpUC36
         Xytyico5zBjccjfgTVjx212b2m2awp7//p6DqePZ45isC97yg6GaTIe9ZiyrreQAIeKU
         fBN/qBUDju3u3Xmc/DJOxqWPglj94XicJPb9/oDVS1eZTRPGIQNurkfoTfD96J5I1Z0A
         kHUw==
X-Forwarded-Encrypted: i=1; AL+hErH0VyHKMSxCs0SubqFwy6r0Fk6mQ6Exb/NSzsfelsBeHnQO980RMprt9RnQjn+mnQ7KS/FuPrBtVqJa@vger.kernel.org
X-Gm-Message-State: APuU4Z82kdGehW7cBQbcQSnLd3DeImFGIbbOxpEBFYe8vLKxPNvzcDGt
	TidUQbeMTLYkzqEgpy2tdpMBhfFh4ZqPG8JhP2EBqJpIYiL5y9MC2MWCiotb8S92vMR6dTdOryj
	48srNpbQCaXr6aMrQqTWhHL6nSGZ5wR77UgSpqfzibOIjbFgfJo5FvDU07DplcJkeZRlrNjJb0f
	vYk2P1k/eL9/Bu1/fX5vHBf3et6ZnsgwLHCEgy1RoCa/lOpM9xYM1ALOVuK3Lzt9W+Qzr4locHN
	odB7kelJZfHVkmSIiB90w==
X-Gm-Gg: AZFdTZe7b40OhjVidwTxJ1u3yuXUAoi96iktQ9EAOmAGC7ntTVrmpJXg0FluLHetiYR
	v8bcYIw8SDRqEh9R1MYFFaqh5CR6nFpcXBE2Qg5/meZcX/Ub90na1ugpVPk47J7rDaKvUR+XVGZ
	x15oDFSqIlz7Cwz702R3JgPgavpcDjGbqwliR5raE+foH3U3ApVQ2mF0gDPPwuA2Zt1yus47xGi
	4Y8DBaMcZb/zmZCXEwzdwB8QOgMT/J/PLGB3fTsa3ux9oUeGULD9lffEVsdQ3y/WgRlBjzyz4rt
	OR2uwGyjFp0ZMeZ5d/+mMs6eobQKrZnr5NIoXSig4DKerhafs9w14VqzElKyOqOg6QFAUb/Wh+W
	4yyBn+YCiTnYslpv0Y43IZnm/3WScIWEYkoaTc/c4B/Tfw4i6WcZVfnrrcpR3E0RIXQNdXeVuS2
	0IzbbSWvouupgrlkQC5Kb6W5JHoRgy3D9wbO9Ky2P3
X-Received: by 2002:a17:90b:1b09:b0:3b4:d6a6:e5b with SMTP id 98e67ed59e1d1-3b4d6a60f6dmr21674027a91.33.1796078011618;
        Mon, 30 Nov 2026 14:33:31 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b54034daa1sm6743518a91.2.2026.11.30.14.33.30
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:33:31 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33713e5e6daso16446310eec.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:33:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796078009; x=1796682809; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dKtahzpB64VPtn51rP0Tlqan3GILSmZkK99VnDwrT8I=;
        b=DpDw+ptB38o3OOMifOzMBtDzplqRRW8NOuG9iOPQZD5zhvJedW/PUrL6vIQ6zyfUDu
         U5brvNRsIejTCA3FSWntITivP0JeM4TVIqgom9sBeLdFvdoFMIxbOQHgmcvn/M7s+L2N
         T/OYZdvKKvXb/Z/4C9bk+vxYdnJ3Cm/coprQI=
X-Forwarded-Encrypted: i=1; AL+hErGOsq8/udf0uqrpZrwmVavUOqAMkqJzbw+cdAQW6bVYxVOFVAflTSMSkn+ooUL6yO9p2W90d1OMy5bZ@vger.kernel.org
X-Received: by 2002:a05:7300:ce8f:b0:369:f035:661 with SMTP id 5a478bee46e88-38570450918mr27778867eec.15.1796078008522;
        Mon, 30 Nov 2026 14:33:28 -0800 (PST)
X-Received: by 2002:a05:7300:ce8f:b0:369:f035:661 with SMTP id 5a478bee46e88-38570450918mr27778847eec.15.1796078007760;
        Mon, 30 Nov 2026 14:33:27 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566fdce48sm110023215eec.14.2026.11.30.14.33.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:33:27 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: linux-kernel@vger.kernel.org
Cc: Yuval Raviv <yuval.raviv@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-hwmon@vger.kernel.org (open list:HARDWARE MONITORING),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	bcm-kernel-feedback-list@broadcom.com
Subject: [PATCH 1/2] dt-bindings: hwmon: ina2xx: add ti,ina236 compatible
Date: Mon, 30 Nov 2026 14:33:09 -0800
Message-Id: <20261130223310.2979752-2-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130223310.2979752-1-florian.fainelli@broadcom.com>
References: <20261130223310.2979752-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Yuval Raviv <yuval.raviv@broadcom.com>

The INA236 is electrically identical to the already-supported INA232
(same calibration/shunt/bus-voltage/power-LSB characteristics, no
configurable shunt-gain). Add it to the compatible enum and to the
same ti,shunt-gain/ti,maximum-expected-current-microamp exclusion
lists as INA232.

Signed-off-by: Yuval Raviv <yuval.raviv@broadcom.com>
[florian: commit message, description]
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 Documentation/devicetree/bindings/hwmon/ti,ina2xx.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/hwmon/ti,ina2xx.yaml b/Documentation/devicetree/bindings/hwmon/ti,ina2xx.yaml
index a79ade3142fa..410d2deddcae 100644
--- a/Documentation/devicetree/bindings/hwmon/ti,ina2xx.yaml
+++ b/Documentation/devicetree/bindings/hwmon/ti,ina2xx.yaml
@@ -31,6 +31,7 @@ properties:
       - ti,ina232
       - ti,ina233
       - ti,ina234
+      - ti,ina236
       - ti,ina237
       - ti,ina238
       - ti,ina260
@@ -117,6 +118,7 @@ allOf:
               - ti,ina231
               - ti,ina232
               - ti,ina234
+              - ti,ina236
               - ti,ina237
               - ti,ina238
               - ti,ina260
@@ -140,6 +142,7 @@ allOf:
               - ti,ina231
               - ti,ina232
               - ti,ina234
+              - ti,ina236
               - ti,ina260
               - ti,ina700
               - ti,ina780
-- 
2.34.1

