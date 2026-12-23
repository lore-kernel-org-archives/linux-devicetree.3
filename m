Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798019821;
	b=Bluzg7w/XJXx+XhAJ852m8PtQk35X890zD5utyo6he75BrcRaapyQbrLKPLIiGtrBOtB
	 JiNNHhHauKK+3Mr4wYnwbWsTZ+pNdgBHG5LOqTiC698LkRDdzDC9IMGJgq2/mMCrJyV/O
	 89Ye/6vLJUbdXsKjsVk2m68eHDU/FJdbRUDynjjAskTIVH+w5DGo/JfHxfa1fKCYHqKsp
	 Dm0S2A4rSVq/bbINSF4vNMIoeJL5AzUAStVaSI/65uA27Or0rzEh99DET7oqmlKAoRi8w
	 nzMyn9nF2bRYm1Y/qmnqKu4rnnw1ptjvNGvtzB1HCoH+GXoiAxZkLbh9Llk6j8akojg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798019821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UMJIXRSHxgvLTWoQq7pq0iU7goHK5ZcngfrBGuVEje4=;
	b=ccA0H5kNEsnvNt47y2HJempBz6T0brww/tqNxtx0jwezCWr+rCUKe/tAdd09u2gVe+Oy
	 h5iifZ5jLD477YQv9msYPSYEHbmJOaBk0iT+HvVOtutdGMpI22/4N/qD/kHsu67WYN3fh
	 lNBx293QINlwEnCswi9JMwCuo05JwT+jh1aCf+/ltJBrEngJNTPVYB5CCHaq/aOO0TpRU
	 gMB3+YZ4UNSzgN80Ky5KuFoUrVRcH1DrNq916ASgdq1xUI+LQWLfdF+mlRqNN2+mHySvn
	 QSUPdde7TKUW65gf+l2vyY+oGjlAwZDe6BV/agm8NZegkovWxmP1duPHRRs9n7o3SVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cOTL2MeE;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27366606A33C
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 09:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27366606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cOTL2MeE
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so704458b3a.0
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 01:57:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798019820; x=1798624620; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UMJIXRSHxgvLTWoQq7pq0iU7goHK5ZcngfrBGuVEje4=;
        b=cOTL2MeEzrlltfnMQKXt8ipI15elp83KM1I/VRtu272R8+QcbePciPWFRLDgFYwpPT
         GzrPnMTxLkLvdg2a+GawzBR8Rl5TlPjd0xofSVzsLsY5nc3mA0kMvwR6DSkuCzxiyQP4
         sq7RrJ9XASQpN4CDKhWo1hYnx+dW6Sv0la4vf1cFh5x/cRjQLP2pK3RSzo7sJhPqEJtw
         4UiZpBOTGsG0uHHqJRckQttu/23BM30/0BYTV5LFvW8ji5jjzOi0JYgdYeCuHakWUU1P
         rd6J4uvGlDFfaPtsVRnOTXWkXSg1zkZDhZUY3d3pq5BxBclLvmpA0lDPUZK8fvrFk7fY
         S1DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798019820; x=1798624620;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UMJIXRSHxgvLTWoQq7pq0iU7goHK5ZcngfrBGuVEje4=;
        b=GwmxHpicEKPPoyv8KOBx9zIvNFrtjYpF8YX3spbmKYD9kiQpxM/U4QKRB30wl2CtAJ
         PGNK4EAT/xT68tHB6dl2YUht0eTd1+rGFMBScTmRsZJrg/81eEWkQtHyroL6C3TBHivU
         6EZIMhpc2tPnSrwd5cp42bt128CdIY6xtIjDJwTjv4Jf8spWWk/jaT7lxuc6ygqeS+zE
         KLeBfVJbzCeeIyO+62K3keTNYn3tu0VHcYoLXLsWkFztGwxhxmhBLICIuiDd4PEoPOYA
         4z+C32hE9hDiNaPxooMvvtt95RNLq2gyl27aEGIO7v3Lfl9xH+Ywlc22kLi51Esxbxyg
         v/bg==
X-Forwarded-Encrypted: i=1; AL+hErFjFnRg7ryePzJmGbNDBbU3YmqYFUu7gmSu0jUlScqfxfzji6GG8i73PNI5ePEWF6ccwn4Mv1M7xVfN@vger.kernel.org
X-Gm-Message-State: AB4q+uG4BbaUuyfmdMtIEe1Lw0fu9ApEhpQXI2FF/e6y+VmOtVF8hUcG
	Na0KQjomVpP8pNFRPozCyAJrpFyZUHWlE5jmGbEJAV7yodi3hLf+Xplg
X-Gm-Gg: AZFdTZc7FVViwOOrCHPN4z1WAd94ianlgUhcYlCr/2l+XOeOyJRoXt27jaOQcjsD+XY
	OjN1eDeJX5vUA4Dn4T6A7X7rwxG98WUmKVXmbg88n5g9W1S6xXLGDv51rYxNgNcVyXq0ayZYcWH
	+emxxEttJ+yq6TJ2Pi8YxM8kzcHgzvOM1iAjR+P9bxqC3rY5t4WGCgZWcUUc9oTFGp9a5isph1f
	0JFjP2mRLETfCUJy9eclkh3jGqWj45uy87cCNy1ZvesQpDw0QI80ucgQv67kqWg4eW9scsn/Z3e
	TXvV5v0XCzK5DzQIGtu0nzh/6FJHcwlqVWnYvJOL8RfpBifjc1KqphlUPIkmsfEIokqjAf3YHPc
	XKWN3QMdDjA3t9gzRAn2sfp9bgRltvPg+Qr+FIJ0lHbjX1AKyDM3wo9N5bG27omwbSAZs/a8ELt
	bxRykQtp8PqreJ7RwkaxHxK5aSafWKWgAfzm+VWNUcxXrwq8PXiU+DZZ/qs5w/ESsb1CSc6Y0JX
	KI/WozfZvwaq+Q2K2Y1elxPnRbTlV9mL75pbVXjJNzT2k+BwWbqXHoheQraw9TYao2PsTFMs1bU
	5OI1p2XkNHBqbamNW7L0cEq0lUz4LsKNVavXEQ21fX0tr27spg6V3r9QbGTvJQXq
X-Received: by 2002:a05:6a00:f97:b0:8e0:89a7:201e with SMTP id d2e1a72fcca58-8f274e29aa7mr4298827b3a.52.1798019820442;
        Wed, 23 Dec 2026 01:57:00 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460984d9sm10315005b3a.5.2026.12.23.01.56.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:57:00 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Ryder Lee <ryder.lee@mediatek.com>,
	Chuanhong Guo <gch981213@gmail.com>,
	linux-watchdog@vger.kernel.org (open list:WATCHDOG DEVICE DRIVERS),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	linux-mediatek@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	Akari Tsuyukusa <akkun11.open@gmail.com>
Subject: [PATCH 2/2] arm: dts: mediatek: mt7629: Drop MT6589 wdt fallback and add reset-cells
Date: Wed, 23 Dec 2026 18:55:29 +0900
Message-ID: <20261223095529.953352-3-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223095529.953352-1-akkun11.open@gmail.com>
References: <20261223095529.953352-1-akkun11.open@gmail.com>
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

MT7629's TOPRGU reset configuration does not match that of MT6589.
Remove the deprecated MT6589 fallback for MT7629 and add reset-cells to
to expose the TOPRGU reset controller.

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 arch/arm/boot/dts/mediatek/mt7629.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/mediatek/mt7629.dtsi b/arch/arm/boot/dts/mediatek/mt7629.dtsi
index acab0883a3bb..6ec10a295f0c 100644
--- a/arch/arm/boot/dts/mediatek/mt7629.dtsi
+++ b/arch/arm/boot/dts/mediatek/mt7629.dtsi
@@ -141,9 +141,9 @@ topckgen: syscon@10210000 {
 		};
 
 		watchdog: watchdog@10212000 {
-			compatible = "mediatek,mt7629-wdt",
-				     "mediatek,mt6589-wdt";
+			compatible = "mediatek,mt7629-wdt";
 			reg = <0x10212000 0x100>;
+			#reset-cells = <1>;
 		};
 
 		pio: pinctrl@10217000 {
-- 
2.56.1

