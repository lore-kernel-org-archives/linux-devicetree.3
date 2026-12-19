Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697315;
	b=JInhv9zN8GO0C8xTrXMR1Yb7PoqBCsRU7sIvHc6MtaTlNt8SPY4ZnBVxMeAlGpPH4/q2
	 JtvvXsJisRJM7QjGRcH7y4nbwwn3jPSGjYvFPly3c8StctqGOVwRRiEfWZail2XkLvEQG
	 xmlvuG8/NHQryDIH1IhowX0nvuPVRZHeWnXCsTlQMGD36tfjAaOyZUAL3w6JYC86fXEpd
	 Ia5RYAY/pl0mlarRTo873aLhqd58YUL9vtHdzpSV0f1QDXiKDfrFXetg/J/Je3eJLlRhE
	 MbwUIqRDTBg0jvX/qNJjoI5RdZnFgGMNpILlaR4qIXgCtvdDpSRMZC62JmdWvT80rrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XF2qu41LKTUmyjf7572cov9s4JPpizpVS/pggKQ51ek=;
	b=VDqmmZ67T7m0LiMN535r0uO8lcrnh+usLuoxvubgQiJu7VukMtr5Ni1DDOSRjFcAMaiP
	 jOMycsZstpBtVHqHga725pur7KTiAJ0ihkn2QebmNOtpbSXwZl/hC7Q6fZRiVbgkFVSCW
	 XyoCuV6n73oLuHMlT9jD1dcghK0UK4r3My+1xEqPTM+NbF4dgl0ryQOR0D064ETu47HQW
	 lD9v5kIzanVKw10AmuvUudCSw5mJCzqrb2JEMlMOOtO51o1u2HrJGvLwoyOnwkbv1q7lx
	 0Qi7jfPq2WWrZjLqDGSZXCTStfXfgL1P4z9E8H0MNlZzfsLJS8BF1kKuQXoxKgVbuiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=phvMO5rq;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B08C8606A337
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 16:21:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B08C8606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=phvMO5rq
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-952c36154ceso12107585a.0
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 08:21:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797697314; x=1798302114; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XF2qu41LKTUmyjf7572cov9s4JPpizpVS/pggKQ51ek=;
        b=phvMO5rq3SyMEYR+J6HfusKyiCOz/htj79GKhrkPJZ/7mSyvF22368hzMSgKI0Xvb5
         I3ENIdeHlY2YJPebrldcSA4bJ7m8i9GAkw4bO8fh9qk3idU/pIoeCmyaN3Wt9adX3DTs
         8AJ9sQuxYp84o4VzcysRS0dm3mb9O6QwyR8i3H3R9o4DVAusAbS+cq/EizAhHyy9t3rk
         5dRZHqFDz0GS/Jno4GDeLuHEt7WCljVXKvlkFkMUnllxwtQ7yGjU1goiCx/xreHlexu1
         FadDdWFQsi9eHs8Uq5vK32Wc+47+vAHGKiKZtLtAmu92gmhqbmP3/7bA7y9pwq2km+Mc
         UtDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797697314; x=1798302114;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XF2qu41LKTUmyjf7572cov9s4JPpizpVS/pggKQ51ek=;
        b=LSTSrlgDzf7wEVinlJVSCGpcfRAPhbnR2SRQQPzBtu30nV3ZI5eKsx/AL3XgVoMqbi
         tIl8rSCe39R7n5VW49KcufPNlZ1c/iS6i1F1LVQjFCaLkYHYRwVWiZCpRkmt63doutPC
         8OfQE5N6gE5oKS85smPh9IB13/iyhq666FZeidUAwk3Lzd2djFckJ9HcvEComDEO9YWE
         p9iW/UNvSyzvQt70gUj9O1XAZzAsW4NZPHqmbxCVlRh2EpnHIT6XEkGAOR+RoHpJpDZR
         mrdN3cdsLjSQNgZdDWI2F067Ds8SHG50xolc8+7FDtA3QOywzXVKVjJXI1cpAKlRH36z
         UD1Q==
X-Forwarded-Encrypted: i=1; AL+hErEfvfgrF65ylzb/JHLTyPTn2YkvPFfnwKpFBi5iaBm60AkRLGSfXDjGMxTbVNnRfhh0/HLEn0ZIa6pW@vger.kernel.org
X-Gm-Message-State: AB4q+uHvoJ9JmzMHuEdxXRphGteE/44PEu1Ltp1NjLKUrcHujUr8fO+o
	5BvtluIuLmQ7G+regcNqO36ZObtg14la03j4V08dd1R5Iuy+/Vl30vhb
X-Gm-Gg: AZFdTZdbdqY9MDS2a/0ZknXs+ncpVTPg9fNvklu6fYMbUoVB10amLZWJUJ9FVfHkRRp
	vued7Cb6MeEaho2FtF2+U4zrhhPWhZOIm5meN7F6PViSYOguC06rzVdtzX/oAE5FJ8Hq+bwmKS6
	c5YCGX1lkj8u2SIBr6CMDMDQQnarvCUQnukTwd1LFi8cVagh7Z/PS70FS4SUwZ3xABh8w8wiXu6
	9VqnuBJVWt2VT/v/eJXWGDgd3rehGKxyP4DtVq0qg4yMgsv9dy7hK6o4YEDzeRZo2HK8RZa1Pvd
	w65FNHrDL7SluVQzQtuQYkCgM/s3IsS8LNIRT+bXaBpiuXHjt6XNpgBaL/UK6eEUd51F9DmceB9
	pkwZPUJfeT3Iu4FX/2LNer5pxhNRoAR/Iy0AyNa3EY7xHHWRc3oi7ABWQ4Uf/u/aGVUxFiDU452
	Yj2uVXN1abF00uNiiMm+QP8IsaqhOY5eoafkliF6ZmXrSBl+NpL/Qj2iezLDmM//j1/8tmmzcAT
	mDTmRLLCWu8NMuXNU8QwiSv+tfCovbCuDvF1ybxf/JvSCHeRBZheWSGLgTDP/MKjy3xutGMDn09
	IovmQSFmJ8DfT7dVpyuy0a+yzpljjKpr1R/Ly/EeqjDE7Q4CLwd8cblWNSDeNSrIqSycqOSgNO4
	E
X-Received: by 2002:a05:620a:40c7:b0:93f:34b0:4880 with SMTP id af79cd13be357-951dd4bd992mr386884485a.22.1797697313589;
        Sat, 19 Dec 2026 08:21:53 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c091:400::4:1ffe])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc350e64sm156636885a.5.2026.12.19.08.21.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:21:53 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>,
	Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	Alistair Francis <alistair@alistair23.me>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 3/3] dt-bindings: regulator: silergy,sy7636a: add #io-channel-cells
Date: Sat, 19 Dec 2026 16:21:02 +0000
Message-ID: <20261219162102.25791-4-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219162102.25791-1-pmazzini@gmail.com>
References: <20261219162102.25791-1-pmazzini@gmail.com>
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

The SY7636A measures the panel temperature, which a display driver
needs to pick its waveforms. Let it reference the sensor as an IIO
channel.

Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
---
For the regulator tree, on top of patch 1.

 .../devicetree/bindings/regulator/silergy,sy7636a.yaml        | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/regulator/silergy,sy7636a.yaml b/Documentation/devicetree/bindings/regulator/silergy,sy7636a.yaml
index 06164d6191cd..a2e386e74907 100644
--- a/Documentation/devicetree/bindings/regulator/silergy,sy7636a.yaml
+++ b/Documentation/devicetree/bindings/regulator/silergy,sy7636a.yaml
@@ -27,6 +27,9 @@ properties:
   '#thermal-sensor-cells':
     const: 0
 
+  '#io-channel-cells':
+    const: 0
+
   epd-pwr-good-gpios:
     description:
       Specifying the power good GPIOs.
@@ -82,6 +85,7 @@ examples:
         pinctrl-names = "default";
         pinctrl-0 = <&pinctrl_epdpmic>;
         #thermal-sensor-cells = <0>;
+        #io-channel-cells = <0>;
 
         regulators {
           reg_epdpmic: vcom {
-- 
2.53.1

