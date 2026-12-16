Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442645;
	b=0PeB1Gc3yasOVO/qz7rklq2hwVTzDU1qZWGvfwxPt1RJpkrjrgEXt4bu8msfdMH4eRls
	 fTjhORMfrD/Y3DQzWJU9iA0cOXK01pcDthmlCOQfxqsrkImpXRcAkF3EmPo2JcCQym8ih
	 Na2LBeXcal7vxWunr6+GFj5ti0wq4+SXVFYU1L9qll9p/u3mpdJTQiY3+oe0rvTb3vte6
	 UZpbaqBB5+Q26nOdEwxRbjbFsrkA1O9qWkDLSNa0XaKexb3C/Ahw5kM6q46Z67E7ONuqE
	 iXESWlVkDeltLUDtyaYeU6fJTX0unlSdmhJ6CLpKA0UFpjxtwVJ5RGszdb9mXkeRoKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=wPVYiu6DHCBtJ0nibo7SES1OdsW7eekjcgFWcUIxe0U=;
	b=KH0hmd+c8tgvP4Oybn/eqlOdiRs6EayUGcx58nPOJ9xTea5OKWhP1xfRs2ip56es3LYd
	 z2AMbn6hFZHZCDPv+/cawNS9fBtoUDreCb2CctcdO8D0CvmpuDTVul7cJGLKA4c4IVp73
	 yb7RGYz38krt4ZoTw5OO5+g5wVydkuR9esdi6OGbUp8edOobxyuzeaLC7XytnEV85PBU8
	 +zG++c558otWbeVD2fj1HiGAkFYmuPbYzcW+o3oCdIq9MqEWxbQ4UF2JrTdGQltesI9vH
	 SbSN0BxwOep6dhBPAl9CHlFsA0ph7uFsrV2pmwNlwPfeLPAc9ZudHw0NNXUvMXhDosw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l33U7WSI;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13E34606A322
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 17:37:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13E34606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l33U7WSI
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-170135e43c7so2935135c88.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:37:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442643; x=1798047443; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wPVYiu6DHCBtJ0nibo7SES1OdsW7eekjcgFWcUIxe0U=;
        b=l33U7WSIewEeZ/fRYDwQiphuZIugCVncT5PrcPXLbBlOoabLbfrSxMuevsOxVWqTZY
         uTx/xlWqzGZAKvbXgKrArEwYOAlW+/eiKlfnFjt83tKLmrfnSUmm5017U6Mf9l3OMyqU
         FQ/3TMQ6M/c4YxVELSLNtcEmmAlRjJbt8boFlMc3pp/QU22UGRGAaljdZp+U28a4ySnF
         o5fS0JVI+yw8YfaEi5Oe+6dU5Ws8amn7d/Reaj5cBF8B4NJVyfSB5NDaaGE1HH4Gvj/z
         EMNzlB5k1Yz9BNLCJSmyhkLOTtY74buAgTcKF79TL4R6x80fgC00MJ34sDEtKE6TP70q
         oezw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442643; x=1798047443;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wPVYiu6DHCBtJ0nibo7SES1OdsW7eekjcgFWcUIxe0U=;
        b=S61i43APMVPqSG6aPtm3nvd2Vog7Q2+FUkWKm+oHc4RA6iBUVMsQqDabzPMsggbrsD
         YiypaMzNJEIyYk3gGFu+W4AoWzRuGFKXTJgAtDiySTdf/Ykk7D/d5I8jeQO4wPyX0cXV
         WEQHyX3cm/Y446BA6XndISxsbAhja09v/F7eFU69GDvFzW4ZD8HfeKCqpqnsmals2/uZ
         RMrkb+Bbw/8vJsitBqDRRxViGIUqT2UW728fu2KDN5pZ2G1nUrRumbzzj+m8mGkPPdt6
         fBZBoavBBUdwsrVxnDhCoM0dewmqGts55YSDMyzA5jbsVxRO411VuCtQEciFOZSKRCEw
         TYNw==
X-Forwarded-Encrypted: i=1; AL+hErE9RlNOAwdPw2/o0aeadxyYGRIWeiEuMRgeT4azf6L2PkhcMz/OttavDlT82N24USc21Uf98jmiAnOS@vger.kernel.org
X-Gm-Message-State: AB4q+uGSKKVSYHEYwJHv/DAnbYV7SpApAjvAC04sti6+ej7cRGW1ZzDN
	Xwg6UGga/KcitWjT3crdLKcfNellqUh7IEYlhsy10Ds5t13kiQgL11lu
X-Gm-Gg: AZFdTZeEr8Tfp3IToWqVmRvjvr8bx+6EhlIAKFf4YGmVvXC6ketaz2W68UdBxWK4sR8
	Y8Yvy4IbQleI+U7SlOeQDp6Tx4G8qazgFE9BVx6jDw5oMMZ7mU0W3eNXycSsTpJEdXxVyBNeY9J
	iPF04WvkN4mMnIMRrMxGVFKqfSufyR/TV/Ash3j5b154b8y+QRUmEUz8mIdIgeWlWbOaDeSWNZU
	N2sqfbteey/IEKViv7NdaFNQe8Tq82HfHoxqpt7/qiENOBKKp8k17v54zLm1aNwembMlgeKD9rY
	in0ZvUWEBzbDTrPlWAsE0KBh77jAdZeRAoiWqECCTRpA21KoeJGra9tcLVCnmPHfWP6hwrEZn93
	QhioD6UQPfDXzuMrN6ugkAZoQiGeyJ3SfXxqBs+BvyVpr/uI1D9ax41YLVoW/w0tr+S94UYgHtw
	XuX7UGq3Hf4fd5ZQTBCqcH/gxRrZmzBx0cjFqkjeoAiaRr0o5+HHRhww6H0uUGGmBg7Ef7bVhhK
	hE7t8NK63NOzlME0uRLCQdP4xQfQnKtIgIir4xdBTQk7Xmv/p4IYvwH+7pKMsASD2mmqfVBgdz4
	9IRRpT3UvKVSI/pLWwSdt3Y4jujvpILWYlbiJRDotOIehQ43snVU29L0zSw5+lMnSopzFxOd5Fy
	BSlnSjo72MZ0SHeRurWmeSXoOwht2fQ==
X-Received: by 2002:a05:7023:d21c:10b0:1b7:71dc:8d7c with SMTP id a92af1059eb24-1b8e7ed6bcbmr3166324c88.1.1797442642914;
        Wed, 16 Dec 2026 09:37:22 -0800 (PST)
Received: from LAPTOP-7QFHI5BH.localdomain (p1188144-ipoe.ipoe.ocn.ne.jp. [122.26.33.143])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm12239515c88.1.2026.12.16.09.37.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:37:22 -0800 (PST)
From: Minase Ray <nemu1.2500.o.o@gmail.com>
Subject: [PATCH 0/3] pinctrl: mediatek: mt7981: Fix wm_aice group names
Date: Thu, 17 Dec 2026 02:37:18 +0900
Message-Id: <20261217-mt7981-wm-aice-v1-0-f98ec6b99943@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Nz3dwSc0sLQ93yXN3EzORUXRPzpOS0FAsDy8TkZCWgpoKi1LTMCrC
 B0bEQfnFpUlZqcgnIFKXaWgBQZix1cgAAAA==
X-Change-ID: 20261217-mt7981-wm-aice-47bcfd809acc
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Daniel Golle <daniel@makrotopia.org>, Sean Wang <sean.wang@kernel.org>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Minase Ray <nemu1.2500.o.o@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797442639; l=1053;
 i=nemu1.2500.o.o@gmail.com; s=20261215; h=from:subject:message-id;
 bh=5Ph5XaWLCIm6TYAILaoKBagnyyad6YrnZyYi8y8hoAY=;
 b=/88hVqp3EUEkEuqiVnklsE7VX63+FsZmRYpIw3ZXVw0mDaAtBUMVn8yLIRly3lTEyVHLi5+Fb
 nQsEopaV7bfA9osT5Vja6SakptMDyM2KYm0UG6y1MBiM9Ete+QQDEm4
X-Developer-Key: i=nemu1.2500.o.o@gmail.com; a=ed25519;
 pk=9wd0CUTSeF6wZ8XfZxKudI3ko8o+Fe2XFmlv3pc3Q4M=

The wm_aice1 and wm_aice2 pin groups of MT7981 cannot be used. The
binding and the driver's function list both use names that do not exist.
Fix both, and correct a typo in the pin table of the binding.

Patch 2/3 can be applied independently of the binding patches.

Tested with dt_binding_check and a compile test, not on hardware.
Prepared with the help of Claude Code.

Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
---
Minase Ray (3):
      dt-bindings: pinctrl: mediatek,mt7981: Fix names of wm_aice groups
      pinctrl: mediatek: mt7981: Fix names of wm_aice groups
      dt-bindings: pinctrl: mediatek,mt7981: Fix pins of wa_aice3 group

 .../devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml          | 4 ++--
 drivers/pinctrl/mediatek/pinctrl-mt7981.c                             | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261217-mt7981-wm-aice-47bcfd809acc

Best regards,
--  
Minase Ray <nemu1.2500.o.o@gmail.com>

