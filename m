Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795952221;
	b=Dpv2HXJBGb/G8RyapI/D/gejoz3YBOsiT6iFMQDWUmj/afbgieTGK5KDCpVmZ7skC4/y
	 vD6SxtS13Omk2s455O5ZiUFvZR6msF9jXqZVbCqEOSXQ3AyUT6HCJFF215rcwgVO+86VV
	 A65sr6MfJtOYOSl3mIF3JetB4i3ICfJXtVKtUOj2V/AmHVhMA3OD351vs9Iq9pNjCLaTv
	 vg7EWQioQ7+IByED+k75VSUuIRr9StRDy7MJ982Hs+AfB6l6ISgIhGPEjDe2TgoO+FI0P
	 RcU/EG+9MwPKVM+rc3TU2cXsSHTgzgz9dTyIAZNGr1pb09dnh9GDMBdbsw+nTesR7tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795952221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=IPxhcaAoHLOv2Tw0ZjYVkprTnSL5JjqTI8pXQQM267o=;
	b=JAjdASBfJLLhnG3LLJlHJ7Hzh4Q6iYEUJuCHqPgkaD6vlA2EyAPR5Db6c7DK3ntW0PkB
	 km2WkQ2zLXwQ5dTU2cnVxvGkws2VQK0ar7pMLgiSQn14Fd8UfCk5qcl9j850tqeYUdS3G
	 y7OiuSbNaBO86GnhAoVcFs8pFBI8NDQ2i+eRmFWI95lR2iTQJHIscFRaSmN9WVt/wH81Q
	 qhMuzKPQcebnbbHIpsNvWZCuHnzvrmOqXyhHhaC7j9xpZB2TgPBbJ+qtfJQ3763GeRsRk
	 0lWrXU/z4YLimDG4Hml3cNZqY9hrB+NEtm2+kFH98WStReOLmsPCdxJ/pBGGFWmv1XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cS3GBw0f;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9E21606A33C
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 11:37:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9E21606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cS3GBw0f
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4b467581b98so89334155e9.0
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 03:37:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795952219; x=1796557019; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IPxhcaAoHLOv2Tw0ZjYVkprTnSL5JjqTI8pXQQM267o=;
        b=cS3GBw0fypg2UMxtiMDBFyWqRvpO/EH08GEi/kL7F2NTPmkDOd0T56ZMengB1NWUX7
         gxy0yakPlHUYMJlWDEtiLVNovnI9ZG4H/72TaV9n71ROZKvZYtly6nII02EU0AWca3SJ
         Q3BkmH2ih02997VSQkpZz7ipzaR17fIOKITdtaOyPC4TsTJRjnLow9RScRI/W//Jw1xE
         tBCmTPVwWje26nHnuWbVqcpomYKWDwZvLKvtwPkonYKJQn79KvqvJf3FTxmiEo+PNeGY
         A2DhWgDL+ZSOi7MQMWxvOVTVK3G5I0PIVhsOaZUDgnVNcwSXvWJGI6V7EBvFbK7acLed
         TLCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795952219; x=1796557019;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IPxhcaAoHLOv2Tw0ZjYVkprTnSL5JjqTI8pXQQM267o=;
        b=Y/lprsGcfHTpVADSmRzCXLRm0V5neYv/nZLTyk3h/oQAPfakuOpn39OuZotUt8wdqH
         QQaL+PUq74oqCHUatpljy/fAv8SO4ha7pMZFxqub6DLVtNTmxR4EYbfEQHffpCEglP83
         9h5zZ0cVdwycYNo4ajUiJU15iwZo3OwQT1/NUQlDDfLcrPMwuXveuwUGSZaQyu5mDbWB
         /Mr67PuGWPmsmIogqqP84G5Cu7TcErCsgXoyiWz4R2CVftb0yQFsMuFEIkfQY5Fx8/Ve
         flgZmETWCqifBhsUTagpLOOcsTV+dZSJ3BiPw/Cho50cJDKQbXWpVlAdLNNQdN2jzE64
         Babg==
X-Forwarded-Encrypted: i=1; AL+hErGW0sS3I5JPkXWnCdIBV3Lrx+OANTdwhCJPYcdsa/TxSD3obq5ea3K3xbASV3yyjbCD7LSs8mDc/Gw7@vger.kernel.org
X-Gm-Message-State: APuU4Z/79H4kNC3EEHwgoeB+i5HlIfq7VRVD079c/b6DLP1ALD6vEAJe
	PoGuQIi+8Q0o6e9ffFz91SCG1gE4D528jM3nqLUTt9sOLO0PVIyCVkuDqXdrA/TWggU=
X-Gm-Gg: AZFdTZdFLU0Ui4WTgZXOwPSKHhi9bZffBr5z0uuZwbyaRiQpWyNDWHGihkRdw8XwDWR
	48kn/E03hT0YCFBU8zqfSTjKNv2sdYNj5aEBpHjjmq3yk9kHrHntfnPs2X1UNZEeluRcIHv0I/K
	oqTiZLmS54T+p+9yR3+6bLUw1t/rNyMVNVZSvUpVanThPeM5XbUNTVpWOmNxEtvRRme6T0AqqOR
	2IoFNeCGgezKyNdDjbZ/48A1z/ojrSHtXBrhbFpZ+cqoNUBLfJ7NOUsSpiFbg0yLfMJRyY+jXi2
	Gtgrfmr2owhgSvV+hec31HUA16mrg4spJu5TVXMVuS4dHwHOL7Vn9O3DxGY0xvvCTML1WN6+9RZ
	g4eC5kU2ifV9mqQcjKHDR649pzXeJrh8zJ05tb/fjEH/FAx+IGziUDPn+fPT6rCSjsDOhrDbCJm
	32tVenSYTikhvhMNkVxFB442UU48jmgfr41hRJEJxcvi9tGYOik35Lcj9yfFrUL8wkOv7ptt2KR
	YJanlIBqh9hsOLEptRWl0Cr9bYKAFwuwVG20OydUrBEcj3HYD0m06082TsxZ8+rzViPUsTKj0Ai
	nRpLB39tukqXZpr61WhFwDT67ZzRhsKVonYOoJCh2E2EYD4eQBTD1eDKYCAbu1iH1dzAGYySII1
	3BPkLKnB3vKCIESBVbhcuzYHQsfdc1eayn86/hEmnuJlsDAZHXg==
X-Received: by 2002:a05:600c:848d:b0:4bb:52d8:73ef with SMTP id 5b1f17b1804b1-4bb88940f1bmr599635895e9.34.1795952219141;
        Sun, 29 Nov 2026 03:36:59 -0800 (PST)
Received: from [192.168.1.22] (cst-prg-55-250.cust.vodafone.cz. [46.135.55.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm43301748f8f.19.2026.11.29.03.36.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:36:58 -0800 (PST)
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 12:35:34 +0100
Subject: [PATCH v4 01/14] dt-bindings: remoteproc: k3-dsp: Add the L2
 auxiliary and DRU regions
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
Message-Id: <20261129-thames-v4-1-003b1e3365bf@tomeuvizoso.net>
References: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
In-Reply-To: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
To: Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
 Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, 
 Andrei Aldea <a-aldea@ti.com>, Chirag Shilwant <c-shilwant@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Oded Gabbay <ogabbay@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, 
 Markus Elfring <Markus.Elfring@web.de>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, 
 Kees Cook <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Philipp Stanner <phasta@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-doc@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
X-Mailer: b4 0.15.2

Besides the existing L2 SRAM region, at least some C7x DSPs in K3 SoCs
have an additional region called in the documentation "AUX L2 SRAM".
This is just some more SRAM that is accessed separately.

Also add the memory region for the control registers of the DRU (Data
Routing Unit), which allow starting DMA transactions and polling for
their completion.

The two entries are optional, so existing device trees still validate,
and are allowed only for the ti,am62a-c7xv-dsp compatible, the C7x
generation that has them.

Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>

---

v3:
- Initial version
---
 Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
index 8b1ed384ef22..278b88b7f906 100644
--- a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
@@ -122,11 +122,17 @@ allOf:
     then:
       properties:
         reg:
+          minItems: 1
           items:
             - description: Address and Size of the L2 SRAM internal memory region
+            - description: Address and Size of the auxiliary L2 SRAM aperture
+            - description: Address and Size of the DRU real-time register page
         reg-names:
+          minItems: 1
           items:
             - const: l2sram
+            - const: l2aux
+            - const: dru
 
   - $ref: /schemas/arm/keystone/ti,k3-sci-common.yaml#
 

-- 
2.54.0

