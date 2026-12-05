Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796455301;
	b=HasvgiJywtSA/j9T/zdgF/ADbFV2ygm8i+8rg8H+Vy/Rbqnu7aKwZV+cTuAqtcREWtMu
	 8SXQShqQGtAwPpnZoqDDoqAYsGVPHvuziZ9UrACEvyLFDk7pzE2LAaNJOE+6ul5aN/IxO
	 4KxtKmfVYHlZ4dF375wpmnMSv3r6oK4MKpsHW/EScsMbjzTfyfCieTzK5JP778U7oOS/X
	 W/05BweQ2aAmuOVSyc6tKLZPn7xbP/p4IplMYDHQ0mbWomBzjPtsQecpekFQtTBHYWoXE
	 G2qOrrZO1fg1DJW/m40n8BGYSaJF+N9HM05HuTpzBHdzy++FJURbMhap93HVTvhvBKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=MjHOqTrdAnASJEku1nlndrQGoKa8Ygw6l5gFHyv4/8U=;
	b=A/u+0Qegv3+xiP2J3T0DZKsVW52OaWuiKDj9vrlo8obnB/TdGSE4W19x8dxmdxt1Ba97
	 fDDCj5Uelj9fezcIBqN/xW6Z17+dse8cLMnpiDRAuwiW9oE0QcAnxqgG9eR+bDsFB2tqn
	 fLYHdHNZd3Q41Dk/Bi89TwJLY3U3qqsmltstlizir3PlHRcMXfhXjayb8VFoSEkxwCw34
	 AklWrCOxfhHlf60K4hM/QVW/3Akki3ug1EIELqqHqh5YJdeRlmQe5aG130omx+i8BsjpM
	 4vv1wIGkONXCFkhGmQudhNZPVu03gzCVYDIwBswZwimZQh0x04HErZOAD4yGlmEA89A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vhy8kg9i;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B0A9606A334
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 07:21:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B0A9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vhy8kg9i
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-385c497bf94so4005478eec.1
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 23:21:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796455299; x=1797060099; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MjHOqTrdAnASJEku1nlndrQGoKa8Ygw6l5gFHyv4/8U=;
        b=Vhy8kg9itYELPq0pwbjMTur2dt0xMt7OBRQAIKXFycLbXAEEVibutuQwhp61xdSTMo
         +tXOqWOPjAxoNdNP0IMi63ZA/K+IQwyZn6VU9clqqfdky7CsyKIJW7zcRBbOTo/TacE1
         q/zzcg1BO6KZd9Xxly3HH11C3stdk8dfISnlZphDk9hB6OtwqJ7MJn1z4oQlDx6wJi6g
         LbaVClZcC1AdrjkzxdXbvKL+taZ0DH0CR4cdfpJqaxdFJl0SAeoh2egtjrVT7xdvt/Gp
         V5m4LcekyV+rdtVEW8z8JEYfPTLOR51Bl1wbLBNRXuJN8UGOOyKyC/LFgq/HOcuUQJi4
         q7+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796455299; x=1797060099;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MjHOqTrdAnASJEku1nlndrQGoKa8Ygw6l5gFHyv4/8U=;
        b=m7xlrWatd64OJcu8I5PmbRbc9wIwZqp6co44CAyhAcbDSpPcqOqIkTMxDD9wgmKwx8
         xlsVeYhiOEeGaWl61RFPhP8lIiB1/xEmICvJ4oWxJJWjLoq8mjkC4FzIRYnE9Q73bq/Y
         Gl3rOa+HEQ2npviUO2wZQP/0xpTARwAe1SJLmhbESwd7vtXTicQVZ3vFz40x5ZJGwzza
         JT/OQXhA/Ti/eu/1xf+jFgDVHx5jcXSvtOzHayMsoja3PQRZQ8Jgaf/VFm6k5Ou1rhoh
         k2eGHs7fb/z6LgytmEj5rJhYySujb3EpGbFEqYZhsgCIZPN0CbeY3N12hINxIJfdA6iq
         jIQw==
X-Forwarded-Encrypted: i=1; AL+hErHVbzBZub8Jui6AL5DpnanmqWt+nwrrwPxo6e58L3eYv3/PcN/XiQQ2E0lkY+KvOO8bkve0H8XacgX1@vger.kernel.org
X-Gm-Message-State: APuU4Z+P5gCsKvabJji6/4csj9p7glnYThO3y6DtCSDx9MaG39DEEaFy
	0qfXNWDIX/5Y5xjfgIHLqH+uo/QFcA9qpy1tlAjXoNv3z0T7Z/chbu5t
X-Gm-Gg: AZFdTZejdvNx/jceq66TwMN4XreecQ7F5Tu8IUmvMbse4CJodXnx3je7tuwnKMsyTSu
	qq9NnqeMOk/DE3jw8PBl0RjxUPo35xum4Zfpws1CZMtUXgqSiTqis3jvZG3XM8fgvIQD6ZiBfze
	D4UGjn2QcL1P7AfCQ6d7ctJ1VvinhSN3NKXvQh5I/rtxqw16B6n+yS++iQ31YU8XHi3s9PmItQh
	r4VHdwhUUGHBtWZizM33BXhpA2E4xJJLF/W0+yrlna0F0KZFJHAv5LMg5gqn7KD1IdBLWDzzlfM
	qErtRKeI5uv9nuL5dUu1f0ck+BzgNGSHxg+fshJma772MdmN2j18wFWbeSREkVLd0TDg8njatXq
	s6P6uI8cr9NFLoCKnXDaSOjTJ+XLTsu4DQ1iGYllxdS10kYjkIjnMuKWvIlOBHGjHilCB80gkCT
	+gqtMpSGKiftGiPG1c+JQNocShkadzLX0Zj8gieF8CVx38hDM/Lj4cAbfxcbYcFiMwa0VKqyD1+
	/lOkYzY++aaTWH9lOhNiiz3goTNoYzy19fwJAXRRH25axvP8QjhqPL/bTQgWdI7iMqvfpTO1axi
	ZnARfBM7PQqTVdLpOzUAyaepueXeUpyq
X-Received: by 2002:a05:693c:880f:10b0:384:bc32:fe6b with SMTP id 5a478bee46e88-387521699aemr4239404eec.13.1796455299550;
        Fri, 04 Dec 2026 23:21:39 -0800 (PST)
Received: from [127.0.1.1] ([2405:201:201e:8863:2c39:1352:d693:d1ad])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387522491dasm16150988eec.28.2026.12.04.23.21.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 23:21:39 -0800 (PST)
From: Viral Patel <viral8854@gmail.com>
Date: Sat, 05 Dec 2026 12:51:24 +0530
Subject: [PATCH v3 1/2] dt-bindings: iio: magnetometer:
 infineon,tlv493d-a1b6: add TLE493D-W2B6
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
Message-Id: <20261205-tle493d-v3-1-19fc44f81339@gmail.com>
References: <20261205-tle493d-v3-0-19fc44f81339@gmail.com>
In-Reply-To: <20261205-tle493d-v3-0-19fc44f81339@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Dixit Parmar <dixitparmar19@gmail.com>
Cc: Victor Chernyakin <chernyakin.victor.j@outlook.com>, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Viral Patel <viral8854@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796455288; l=1913;
 i=viral8854@gmail.com; s=20261014; h=from:subject:message-id;
 bh=G3DOmLo6CeQyb1UGLN4bpicfXWj6QH+XApIWVhYRdDg=;
 b=Sa+bpNQvo8P8/eWWw+p8a9FrTqSqn15fR+FqdWArVmI37GY4YNrYjdu+Sk6DckujoDVR2QpZt
 +ilrZ2u4K0xDFaixGTXJxV8OIl7qQQXbPC+vnLDqHu05PMzLB2+Xl3Q
X-Developer-Key: i=viral8854@gmail.com; a=ed25519;
 pk=UC+UDB53t70pTK4wncXf3tfh0hsYMCqpxYnTaKX3MYA=

Add the Infineon TLE493D-W2B6, a 3D Hall effect magnetic sensor with
12-bit resolution per axis and an integrated temperature sensor,
accessed over I2C. It is a second-generation sibling of the
TLV493D-A1B6 with a different register interface, so it gets its own
compatible, but it has the same supply range and the same /INT output
sharing the SCL pin, so it fits the existing binding.

The A0 to A3 variants of the part only differ in their default I2C
address, so a single compatible covers all of them.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Viral Patel <viral8854@gmail.com>
---
 .../bindings/iio/magnetometer/infineon,tlv493d-a1b6.yaml      | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/iio/magnetometer/infineon,tlv493d-a1b6.yaml b/Documentation/devicetree/bindings/iio/magnetometer/infineon,tlv493d-a1b6.yaml
index dd23a9370a71..fc1163a94910 100644
--- a/Documentation/devicetree/bindings/iio/magnetometer/infineon,tlv493d-a1b6.yaml
+++ b/Documentation/devicetree/bindings/iio/magnetometer/infineon,tlv493d-a1b6.yaml
@@ -4,17 +4,24 @@
 $id: http://devicetree.org/schemas/iio/magnetometer/infineon,tlv493d-a1b6.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Infineon Technologies TLV493D Low-Power 3D Magnetic Sensor
+title: Infineon Technologies TLV493D and TLE493D 3D Magnetic Sensors
 
 maintainers:
   - Dixit Parmar <dixitparmar19@gmail.com>
+  - Viral Patel <viral8854@gmail.com>
+
+description: >
+  3D Hall effect magnetic sensors with an I2C interface. The /INT output
+  shares a pin with SCL.
 
 properties:
   $nodename:
     pattern: '^magnetometer@[0-9a-f]+$'
 
   compatible:
-    const: infineon,tlv493d-a1b6
+    enum:
+      - infineon,tle493d-w2b6
+      - infineon,tlv493d-a1b6
 
   reg:
     maxItems: 1

-- 
2.43.0

