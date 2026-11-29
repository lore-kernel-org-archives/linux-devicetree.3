Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795911225;
	b=eGTCK7AlPP+u+o6HJUUefsrQehtxgR1ra51TaIJ1Dg5Hg8iAG1+exQ/iR75uicn+DK+K
	 zHslKMY4CfNo+l7YwPNahIpcy2NUNHHgyXbNtR/acwsRAgeyZhf47c/m2lcB/4ReVwSvQ
	 0vrarNNBTuM54JQY/Ue2yJDk5rcYfpomkN7VXXIsfYtxnQR6ZntRpUxrrWSEO2dA0GKML
	 Cyfp202wJx5Tf2l3JBHYJzFRDapRnM1QTEjhlr/30/FWPrLbJNejoe3Fqr5kYqt39eKBv
	 08wkXBO5DuO6Y1gmI5uNYFuALUAfcFvA1DeevBNZkxdXCn8FmPANfIVe12rxu8l5MvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795911225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JzARBBGT7qu02SqrrS73WJA0zKgHi6WmWmKRlVd6YOo=;
	b=sSDEJAsNC0IpkaoYQP2BLIJCke9dW5uhGwuQt8HIFvIAnskiIN9ooRtT8HuTxbBMAaeO
	 XLz2piKYq+4oUhMcl8ixo7ayzVOdA2lMgPePwR0fT6aKgUhYbrOazwnkwNlHd3Y8oqr84
	 5Y1FqLGllhReeXXReCEHJOETVrRyGVEQM4M0w1AlYeS8p8KXSAq4a+w7wOV2JcE9mopmU
	 V+XlkvNiS74W3k6QuBi5urW4S+/IAUAiRWL0AqIi/guyzIW53AZGUjh6MPRybq+Ca1G7q
	 4J5BU6XNXM5xth1L7owye9gZ1cJUlLUXvpkEgrIj9HyBB9/qGYvkjxPs/aK2Pq7QLlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bqHJd2ls;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A954606A33D
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 00:13:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A954606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bqHJd2ls
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb61185057so58943735e9.1
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 16:13:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795911223; x=1796516023; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JzARBBGT7qu02SqrrS73WJA0zKgHi6WmWmKRlVd6YOo=;
        b=bqHJd2lscouVG1rB7tza696WqyNF/IgQJfYELbfmZh10FuecxW5yPO0kZ80QWpyfAs
         OxzO7AKTySumCKdyWenvdNZeuZv5hwqYi4NnhDIX0GrxTGYm8ekm18W95PyB23RJ1gjx
         uF1oLOEK4tsHW2W4BCM3V/jUDxwwJjYEip7AWqBRnvvq698CsPjACPtzpIX5bkRGeSIb
         zjoSdQ/2tmqYhiMxrfbcKFBKFHobNbYU/6uj5G3tJO823Tt+eA/Juq7PskUYfSctC07i
         0/bIL1k5nYUpoj5u9HaySKHp0nR748gk0gVtZQox6oN7bu+jApRbEfkmgE1pmbehORUG
         NIqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795911223; x=1796516023;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JzARBBGT7qu02SqrrS73WJA0zKgHi6WmWmKRlVd6YOo=;
        b=Jm4ylduR38Uhm+SIuIeguVwM8GdtjBRqW8ILw0xrnWx+Hh/eVobKU3nJLFsUvcaJih
         4RTDAClt29bLQyxPHI8fn4Fij1XVEXSzoMfi6mdf9geiZ0uvKKWAa7wjplwR+kE20xgX
         e9XyUHe0TCt8d3Bk2JR9klKixPsHpp+h03C1Teku1QziQVJa6JDSDN510xe+uYlmnBV8
         z8+MOk887dYSQtoINKczxWIb/dL9XdxIgAxt87EsIhFBDxTiWLM0Pf43q8QRlYPIGay9
         WjKvBNLMyfuBsOW3tH0mMJYUkWBeQNHC9rXcnvqIudtOmVSz923NwnS1pwb08sFpTJ4h
         Llqw==
X-Forwarded-Encrypted: i=1; AL+hErGWqAAA/710K3z4dKiF8CR6wZcWAHrBNUC3D6o9JooRXvpmoYpDKrE3z6oOhWh71jDJ5TR3Vn3lpGlA@vger.kernel.org
X-Gm-Message-State: APuU4Z/kAiQBiZ3yl7kuHrxYhRiEcuG1IagnlF5W2WjebPJOfpDetib0
	sT+CGhDlxdcfbmdZ4wDlBaBjajzOuVz6qLG2lGHExelHwCBkPpgs3+3Z
X-Gm-Gg: AZFdTZfDiFz+kls/A2Cr7RJTID/Mmwbs/NRUayjA0Qgsj10xPaXDw2Wzk82CcKI9Gz7
	F6W8La2xBrAUzlTIZX8xpT0Zcu6bd5gQsWPOgAg2EH3ut7p4RteZFXeBfG1w0tLJKts64Hbspf8
	sqD7VrtWxlPpkQBanxn6c7FhzfL6b0op05Xg4ddcCoJWmSndhbl+LAjpS62oS0UTnOVuvp6Aq0y
	wrB7JPi37HnnQbrmP/nmnA4v1/MCIcTkGv4PXm8gOZjqRaZreM0TW0GGVjmgK4sIkCMwT/1P0kS
	sGd42jqD/Lkdp/WA5a64yKACNGGzfNW4e6f//gvcZp+t6+JSrvOW41L3/84rrKqoAYqslSaaHFI
	yCrU4+HylPoUhbR4v1aDNt5Daeu2HJKFXi446EGHkQ/H2RFtT2q7pmuDwAipiqFLskI6TJpId9i
	99n8zCj/6N7SBSwCuPH4MBPxof/r7p8sA3S/FFp9ZvwBH51eufjwMfYaCNp9w4hpo6dYlDiuj8N
	h5CpSpUk7ib+E0HJyshWNTHShzKPHFSswYWYVd+AZeMZI8Ns3TB6VTo3Z4xDUQjpBqyUIjYhYoL
	KDypfr6P9ASqQqy+qIkivEvEjHKWitbmJlr8WL9RWvCv9ak4LVTMVTnz7VMz8AhO3OwlaE8WCSs
	=
X-Received: by 2002:a05:600c:1c08:b0:4bb:7757:fe6d with SMTP id 5b1f17b1804b1-4bb88804c5fmr724753775e9.11.1795911223404;
        Sat, 28 Nov 2026 16:13:43 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d1bsm57854451f8f.8.2026.11.28.16.13.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:13:42 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Stephan Gerhold <stephan.gerhold@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH 2/3] dt-bindings: arm: qcom: Document Samsung Galaxy A3 (SM-A300F)
Date: Sun, 29 Nov 2026 03:13:33 +0300
Message-ID: <20261129001334.988276-3-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129001334.988276-1-vlwwwwww@gmail.com>
References: <20261129001334.988276-1-vlwwwwww@gmail.com>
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

Document the compatible for Samsung Galaxy A3 (2015) LTE variant
(SM-A300F, codename a3lte), which shares its hardware design with
Samsung Galaxy A3U (SM-A300FU, samsung,a3u-eur) except for the modem
firmware memory reservation size.

Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index a71577958..025f5651e 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -310,6 +310,11 @@ properties:
               - yiming,uz801-v3
           - const: qcom,msm8916
 
+      - items:
+          - const: samsung,a3lte
+          - const: samsung,a3u-eur
+          - const: qcom,msm8916
+
       - items:
           - enum:
               - xiaomi,riva
-- 
2.43.0

