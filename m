Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259280;
	b=j49DQWlobuch6z4Howuqj8XP4r/+nZHPFdVmRPo1czO83f0hStuarE8yRj8BUxIEPeq7
	 f3ncqTsRF+g21QBR8aVPCcshcX7/2JSPpM5P67vyGm04hXXAiJ2S3L7028iMPIOlnLvHV
	 WKe4nz2UoIeT76tFTR6wXxLCpyZspFWRUG01FelAPMDgVHilXW7GraSz5eK/dfeRZ6Gny
	 C9lBofBD4vYz6tBUPCMfz1ofKDlhkxRdPJHQtPtQGTNAxCbOu05+72XelK4BYf+CPQ4Vs
	 Sbl5pMzrLsgbEsAtb9abM1LO8cdYKyRCo7jPBRuf6jWBAgXPna+ASx1jqIxL8bi6vZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=0+E5lcrHJEe0NuQXFzkXXK9JbiFmuxQt0bCt+kHNpw0=;
	b=p1P2EzpY/ATMfKJcPIglJ+Fg9PgxEBho6HBBiHsiG9hZ+5R00UAyv0mOr72D/dzrRVqp
	 bn371/fNnYNAZG7j3WcIn9vtEudupcibfqWtvH2f6sm+D07n0jadWgKZ1lqdW+oqXKeak
	 vrhKalYZvHh0GAcXtLvJwDU9xoQWFNju3QBhu887hp2iRyNfWI1J0mTQI35yvyRwajZmg
	 UP9oW4XfTXdTNkdWvM/PEjLkbkNW/u/EmakZ1ec+g9aRo12VGkrIqVB/UCYjN87Z2gLI1
	 zIzuZw03I2Mz15afuEntqS1J60u70R5eDPxDq58+tCfCbKqU22nYYHHa0WW54Tq01ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Dra8wfc+;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C797D606A334
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C797D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Dra8wfc+
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so2491607f8f.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:41:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797259278; x=1797864078; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0+E5lcrHJEe0NuQXFzkXXK9JbiFmuxQt0bCt+kHNpw0=;
        b=Dra8wfc+MvT6wHU6e7Dm+P7LC7oVPbGfASNeemj7q4J7s9tDfCqcmH9EoUbzjtvUnI
         4DwB2PG0WIR6jwrDOtI8wV9EFyddXt3k3R7I7OgwtPYC9UEkXtRIPU/UhFFL/XMXYZid
         rmQc59b20Wwdh0OZuXgpcdVhDdMLT33bgq1nbqQeHmnmq5u7RO4vtLLmt44XOmi2f03z
         2xVde/ni868bJnzd14tn1fPqut9qTuS7aXwtxWwUeoEKmBfu/FQeMzYKIgcXMYSY5dqd
         dBarZU8rrMT71m4E8HyeSRKZM3UGylvrGkeYSR6s59uBcd09YFNZrwzeoh1XnIvW2I9e
         LmNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259278; x=1797864078;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0+E5lcrHJEe0NuQXFzkXXK9JbiFmuxQt0bCt+kHNpw0=;
        b=Vek4LFztgfWzEMqiJY4W85SbGV1t0m3dpJYTjQQ3F91a0MMMBlMNd1+mE35CNPq7hn
         tIcU1FWatJmlMNIuPmhgudPzvg2i0r1YzksFE2lq0212YhcMZQ2H6r79pwmbSYdjkpAL
         YQ48MUejGHtDx3/jz4FH4FLlb+TDXk2C4dROazs5NrB3pdcShozmMx8ZAWsYXsz9+h/U
         csrS2aLVeR9y/wgn5DQE4J3H/z6QemBvFdd6imCT/DMd2WLFx6W+S4XPmKOlyaU0naLQ
         TnZgL69IURm+c2u97yFNXicNOvRLcz1B1vGy5IuiyGIINTSZ9uEzX+c+teo6IgC1sOxA
         nRlw==
X-Forwarded-Encrypted: i=1; AL+hErEtsO5Br4wnAkbOoUiAh9oy/iv4cht7AK38DsRn5GJZSxpW7SXnWTWoiKZ2zFuQyWTNM865wPxQlfSM@vger.kernel.org
X-Gm-Message-State: AB4q+uEv9BgNiT35GKHNKakoOfwIMbumqg48KXBhgbLiwj9g/UafrbOI
	x66GsTvCWhEuLhHYbHzeexi+xUqjswDdhAnzRT4vchwkN3y7vuxHYhYgWMwtyskpKtg=
X-Gm-Gg: AZFdTZcZJpvx9kBjEZySODy0NYdMe43PZgbpZbM7P+MEGfsRJTjJb9q3I+IM1vfjLrB
	DKQSZ9JG1hsBkJdmvKWluSSTnpQ/r0gA4TIB5tJ6klAmWzSEUX/91pmKuABTpMmQU0luFUAuQGD
	Yoru/1rVCHYLOiAtN0quBHNx3dHzpzXiyKpqgy3aFDIgwhsaQuYzlmBry0xd+F1+QXW0AI+L0Gv
	3CVVrIbS1DhwEbrawPm9581wmnesWkylErW54UC3MNFyxnXEKc0Jzt8udorPmFVtXyiWmOd/ZDR
	k5xCDe81bJUsXsQr9j5w4GgECc50pCD5aLEibBPVQX4ODXM5BRitnnctWbHm9e/qf8+kDcbaE21
	9NZQWT5LhSVdXQaveZNe/9Q7onUYjAPxfNBdXsmMLDOURIkUfWIATQTFR+JKrq9QPjy5uSvZeoM
	4IlJ396qjTdOexVhvYhTgkotifc6v7GQfCq4wQW8zcrC5fAYCpqLtP34Rw6OwX1rB66pKIM3u2f
	NZA77hrYA4axEBY010zjqea385OTsWevVlVRyQKmieV4BJHmcyTjEI+g6xkFFBtROXZoXnO+btH
	10HGPecj2mlRWdYbIEWQqWMsQ4504l0IoUdWJhrosk9i5H5Pn6zbKtDQxdLRyegWYScw57DPXyC
	/diXlYRbWlWx3fmtPZNu+q88joPBR6Je8JD8V7jU7l1xfvCbwrIi/GcX5Z/g=
X-Received: by 2002:a05:6000:18a4:b0:4e5:3ff8:841d with SMTP id ffacd0b85a97d-4e5593b0d63mr12398392f8f.15.1797259278141;
        Mon, 14 Dec 2026 06:41:18 -0800 (PST)
Received: from [127.0.1.1] (2a02-842a-aa82-f701-f108-e3a8-38fb-79a8.rev.sfr.net. [2a02:842a:aa82:f701:f108:e3a8:38fb:79a8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261772sm10951910f8f.51.2026.12.14.06.41.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:41:17 -0800 (PST)
From: "Julien Panis (TI)" <jpanis@baylibre.com>
Date: Mon, 14 Dec 2026 15:40:56 +0100
Subject: [PATCH 01/10] dt-bindings: hwmon: ti,lm25066: Describe the CL pin
 fallback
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
Message-Id: <20261214-lm5066h-support-v1-1-d8d49ec150d3@baylibre.com>
References: <20261214-lm5066h-support-v1-0-d8d49ec150d3@baylibre.com>
In-Reply-To: <20261214-lm5066h-support-v1-0-d8d49ec150d3@baylibre.com>
To: Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Zev Weiss <zev@bewilderbeest.net>, 
 Potin Lai <potin.lai.pt@gmail.com>, 
 Robert Coulson <robert.coulson@ericsson.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 Guenter Roeck <guenter.roeck@ericsson.com>, linux-doc@vger.kernel.org, 
 linux-omap@vger.kernel.org, "Julien Panis (TI)" <jpanis@baylibre.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259274; l=1873;
 i=jpanis@baylibre.com; s=20230526; h=from:subject:message-id;
 bh=m00AVlkzXUYtG+2HLTeoBLd1UgJopLaFZutPRTVLE+Q=;
 b=mXJTnT+aHobNIwgp9VXiMPC1OMS78mltfaW/zKKIaiy9pMh+3pElpPLSsTqH3071zHRYCjSbY
 +TRC488jqFfAqybJO/5Y3i4ZBBCBS5zEK++3EVKhg239uMB7SZQbsNg
X-Developer-Key: i=jpanis@baylibre.com; a=ed25519;
 pk=8eSM4/xkiHWz2M1Cw1U3m2/YfPbsUdEJPCWY3Mh9ekQ=

The current limit setting selects the conversion coefficients used for
the current and power telemetry. When the DEVICE_SETUP register is not
put in charge of the current limit, the CL pin selects it, and that pin
state can not be read back over PMBus.

Document that 'ti,current-range' is what tells a driver which setting is
active in that case, and that the default state of the CL pin is assumed
when the property is absent.

Assisted-by: LLM
Signed-off-by: Julien Panis (TI) <jpanis@baylibre.com>
---
 Documentation/devicetree/bindings/hwmon/pmbus/ti,lm25066.yaml | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/Documentation/devicetree/bindings/hwmon/pmbus/ti,lm25066.yaml b/Documentation/devicetree/bindings/hwmon/pmbus/ti,lm25066.yaml
index fe42daabaaa8..30e17bca5614 100644
--- a/Documentation/devicetree/bindings/hwmon/pmbus/ti,lm25066.yaml
+++ b/Documentation/devicetree/bindings/hwmon/pmbus/ti,lm25066.yaml
@@ -53,6 +53,15 @@ properties:
       the DEVICE_SETUP register.
       - "low": maps to 25 mV (LM25066) or 26 mV (LM5064, LM5066, LM5066i)
       - "high": maps to 46 mV (LM25066) or 50 mV (LM5064, LM5066, LM5066i)
+
+      The current limit setting also selects the conversion coefficients
+      used for the current and power telemetry. The CL pin state can not be
+      read back, so when this property is absent the default state of the CL
+      pin is assumed, which is the setting a cleared DEVICE_SETUP current
+      limit bit selects. Note that this is the 25 mV setting on the LM25066
+      and the 50 mV one on the LM5064, LM5066 and LM5066i. Boards which strap
+      CL for the other setting have to describe it with this property,
+      otherwise the reported current and power values are wrong.
     $ref: /schemas/types.yaml#/definitions/string
     enum:
       - low

-- 
2.43.0

