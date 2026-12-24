Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798124280;
	b=yFuv1jXhWxHV+NK7jiX/GTVQIIAJ2nMULgmWXNQrdFhQZqb9oc9CmTrojKEVeqKxtctp
	 MG1AHjBWhqK7mCZLwenu0U8z4JhZFWHArlOlQlv+H7HUcrmfAQybJosJchdNMueXXWNJN
	 mrl/eec6k4Z6EK+F+mOtp96uirMgcRYOqIfZ1BN3XnWAdRXRbb73ylMyIosep6z81+wju
	 SYFb4NWTuC/+s6ndlQ/2wicEj1s8TkrjsaoyICEIlkJs2KcqiakJFbFZdzWV7NX05QfTE
	 Yb25/QVmH6X4hGDnmSY2XC+ZyhWUrJ1iE6/ieWwKlve84nnqLkaIN42GmFgZTn+qx7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798124280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HE9Iu9eWiuL7a0ETlRZXvhaidLZLwYzgHoVqDb4bajs=;
	b=XN5DMuKijWi0yZ8rQ2/OTRNKVG1D9Mb1L8A6zP5C10aFYWqMskbHQYMOgZem/nB3gmh/
	 GNx4qbAA2t5rJpqUxI9ncEprFcL6wsyjm6MSkhFZJPTva8FQ2Wlu9dvXwQpXit8wvq+9k
	 x52PeA4qDAv0raixShKzKSwO9LHGiQ5OcXD27V2NNRaSu5XWTBFxPqLrdXT2XjL4tdy78
	 /jkwwHactEherr9aZYs161Wu+QGv6l//9aCTBjTek2cc4ZJW3i/75qah40Pb1SQXwcpvH
	 JQypnvCaHolSOKDD7fzXUoFQSVsOiPrZDvuJc8qTpTnHNAAil3GJzWzVShdOSMYNGaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KfQSwYn8;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D110E606A31F
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 14:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D110E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KfQSwYn8
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce14d974ca7so921612a12.0
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 06:57:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798124279; x=1798729079; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HE9Iu9eWiuL7a0ETlRZXvhaidLZLwYzgHoVqDb4bajs=;
        b=KfQSwYn8AXySzosfrDMFgo5Ax/j5VP1s2xbpUd/W5XvALMrsnK1AzdZ9ZcYrkEJdfh
         YOt9A3akm1ppjPDYfsrMCLSHm8nySCkysrJa7ZLDOC/Lp9TqXWi1GMQvd7QW6a8RTNJH
         ZdfXDlOGjk7+S9EfdDLh5ODpQvP+BdTyEGmyos/wQ4OllR0RMLCF6Kk4eaAncikSj9hl
         CckRqhp5ojwzkXJlAyJ9bDkNzYhpVFpCTdHRJZX2G+KEKokJFliSJUlCvxCS6mfQqLyB
         bJIO4vemGixlqeCFZlWuH277z06qTigvPQnCUwzbkMxmoCGlixiFV629nvvop0Z8j3Lv
         KRjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798124279; x=1798729079;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HE9Iu9eWiuL7a0ETlRZXvhaidLZLwYzgHoVqDb4bajs=;
        b=yUHzqdEDVaJyM6gMbQqe0dDLO7z053P/W7BT+jEXHGjz2F1ALouqrW4iOGaN0kHJpt
         n7qbL3Lsi7c81yhldpWw0vVEZmNXzQao8GTf6MJR57aczrAMwswbfaZDO3quqfyf+UVJ
         eEsAvu1AR2EVn7+1n7iMAoZVJF6wN8F7z2JawmXcPsVUNV4G7Q60b5+aBybe+nBFQCcI
         Q9FNXYz9RJMnnX1wqR2M3LznnP6OY89+fVQsvn75rIOtCPDwb+/qOix/INfTxo9wjeKY
         YbuulIJy0d4PJvd4/Gl6Mt0qR0+2J7TYHYnJUPIftsQ5yCxgiRtT8KThK7uHj2t20581
         xcqg==
X-Forwarded-Encrypted: i=1; AL+hErGdYP22zi4syhn9UxOZGXL8wZ8xG1LJ6NLc9N1FIi9mrto1+rAtZhi8/W0qMN6HgrsiYehfBFhtJwxr@vger.kernel.org
X-Gm-Message-State: AB4q+uFjYvjc3ADXWut/Q2anuzq1tIEHQfMgJ6+6W8bn6Ur3SdziXQox
	WIJ6mYpiRRq9Nw734XxYlveextG+mPnuYwsGiZyfA60AnxAEal5J58Iz
X-Gm-Gg: AZFdTZeqicSPif3qFOUDuW+jFh6zdkE2rcDucjM0u1rwJchiDRngIaYSJovNox1Od1/
	WaR4X98PS35LFWLSlynrtJKlosjQ+xQQvuKilRAY6ZUccQ+wSTjNOONfEm8oL3+EmTTxgWkgjez
	cfwrMuZ57E6gXhWmybJfNs7BFw58g3KFtLiQqU/56cH9uUXi8Uqy682Knq8O91MQkgQ8kMcB82Y
	7A3ac4FfGSSF3Td+7mIAlHlQ6ndso1apm+z7PQlUKKgVAjGSjkt6LeRmzolBYDuONesn22CYcT8
	eE67BEFPFB99zpN4Um4Vql1y6rBXdilCwddoO9Zi5KH1gMY4SwvfocIxHH6rh8g6oATcmY3Cqxf
	35It60Pcgb0Ob/Xogkn9GtBVh2rnlicTrqD2lWXXMMCWesI9+zth8b5cbPxqdR40Fa4Yq58g+aU
	ww16oNteh2GHPZ4Xo6O/mrY7SMFQTt8znlgt3FqA9aJxvgF7dIOvnH6oS66KeQTW1EByYbD7k2M
	OY3dWSu4jadsvAP8X4YbtuabWoSlGxjX6ZBouVGS8uyRXdCyLvPq4gh5lLzoQ0W4rhumD35VTj2
	73AqtDiqAV2VW7Eh70jS8nqz8aangmEr3D0v6+vQspjoWU3Llb50WcB7g+AX34bIFgQC8z7zd85
	W44K6bkg8GKZE44PSXfGz/xcyr/x+OMnboewiLWN5Aa9T4Xn1jhj8KyydItADgKvekiyvYII=
X-Received: by 2002:a17:90b:3851:b0:3bb:884c:a563 with SMTP id 98e67ed59e1d1-3bbbaeb4882mr7697879a91.1.1798124279119;
        Thu, 24 Dec 2026 06:57:59 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:18ea:31bc:2e02:6ee1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm20644037a91.3.2026.12.24.06.57.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 06:57:58 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Sean Wang <sean.wang@mediatek.com>,
	Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	devicetree@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Aryan Sinha <sinha.aryan03@gmail.com>
Subject: [PATCH v3 1/2] dt-bindings: arm: mediatek: Add Google Tarkin
Date: Thu, 24 Dec 2026 20:27:44 +0530
Message-ID: <31a0a6a0840ee72855bf6fc915d4533f1eec4295.1798123859.git.sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <cover.1798123859.git.sinha.aryan03@gmail.com>
References: <cover.1798123859.git.sinha.aryan03@gmail.com>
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

Tarkin is an ASUS Chromebook (CM1405, CM1406) based on Google's MT8189
Skywalker platform.

Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
---
 Documentation/devicetree/bindings/arm/mediatek.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/mediatek.yaml b/Documentation/devicetree/bindings/arm/mediatek.yaml
index c9390d2a8..7050b97d4 100644
--- a/Documentation/devicetree/bindings/arm/mediatek.yaml
+++ b/Documentation/devicetree/bindings/arm/mediatek.yaml
@@ -391,6 +391,10 @@ properties:
           - enum:
               - mediatek,mt8188-evb
           - const: mediatek,mt8188
+      - description: Google Tarkin (ASUS Chromebook CM1405, CM1406)
+        items:
+          - const: google,tarkin
+          - const: mediatek,mt8189
       - description: Google Hayato
         items:
           - const: google,hayato-rev1
-- 
2.46.0

