Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798217391;
	b=cAPnlpY+5D3+V020t3zbdSowj9T+m4WD7Z7B2Sd//TaxbVPQiCAjic5adzttJRqFGygs
	 l+Gg0XEOh25hxP2sCXcWfP8M1xqnK3LJuNPV3F0onU7f1QzY3VC4aYqbskrMC+i3Qo2+1
	 qUKzMi13LFj1N9V+DAMeuHw55a+F9M/6FBrJ6kLqoZFlHnLM5g02bUqjW7ZxVaAGp9gGb
	 zWVwQn+Wzx/Er0aF1EBoremCsSO33/GpDZQljjkYL+W0MQZf716coUTvMmQVqZxby0vRl
	 IMlu0/zFi9GAkdQ4+LhRZtmw1dZC8YrHvuSiWEY7SDX3ruVS8gl1rsz8VlQ4fZfS1mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798217391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hJYGQa+/KnvHd4u4OvoODxenOETUbrk/gedeJTijuoQ=;
	b=5nR7QGOF/Kcbnd5igIhnlMQHeIBJxdcNX38Vigfb5z+saTnDHtvkRyW6zTuHalFBKexj
	 sEUIwsC6nWpFsLQ+cvvA9nmV3/q9e3gcM+bXLlNXTQlqM3ImxDnaVpVNAQSIfxMxQsOQ0
	 EDon801zGsJwCA1NK+SsfxM9UB76sCUp7AwOXl3o8bCasNTNNyUQlzpoH3a072bAo1IHM
	 7IXyTCA7qDUE18f/cX3LD9dfMF+R4tWCNzqNkKDee0eH6zJTvUpUEh1ckYTUXs8Wtyb+k
	 Ag3dj0RqesSFXe6NTbUdpRxUt9rmkUWqBrMs/5lpjf3muSdWqmG4/KoMx7ypwTm2SWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oMHEQsgG;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E669606A31A
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 16:49:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E669606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oMHEQsgG
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f5a03b2257so25218005ad.2
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 08:49:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798217391; x=1798822191; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hJYGQa+/KnvHd4u4OvoODxenOETUbrk/gedeJTijuoQ=;
        b=oMHEQsgGCL67J/Y9TPIw/gqiowW/R2Wn8l1EKAlDLryD1QIsRojQkvZdT8fjXI9mVN
         nooeCRyAoPbz0ZraBo5Zy22VaI8WyQb5ei9Tcw6edYONXLaa2yllcUU9+ffbO4Tnkx0a
         4aKuAYapOVYcXCOdyJ/VjW/ubrMndQhZWRsf4hPORSAHFbZ8RguRhXuvF1R7qASjUIXl
         S54/yf1d513qKxnOAg4CMBZXql8KuXPaIbAN4BO57NDkPbDo1o48o1lRcOS6QIv0mtIv
         tM7PfrDvjbd5aMU4rglJqe1Ie/WfASspA0ocgVmPqZodbIn8kMmEkMuJb3t8FAXD04hR
         9oZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798217391; x=1798822191;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hJYGQa+/KnvHd4u4OvoODxenOETUbrk/gedeJTijuoQ=;
        b=LXYIgqbC5Li/JzlWqj91cSQWal1dmbbQ0jMh605MmG3akVsCtZikdfpqwu2VgLMv83
         HoewY45GkH8noWNhmv/qMXE3KTsHS1BI3w07gGABb+bDXYbE+s3GWVZzIMpJFyH9yHd0
         XRHy3yAhprcOlVpM0UKLsKRvT2iYwcnQaduIMoc/bdAfCSu97xqjPqG/lSU5jDZa+6Uk
         Fv/3eR/sPC/rvNQLgfB0bSCjY11c5OLilTbOjRmF3O1yTyDcaBnzCaA1WFYxcgF2L3Uo
         DWOqBtwA+pJJk9g+L7U5ZbF6Y4o3RmGnLXjhMudqTfH7yE/YhccQFvqLYaI6iPM4RfYV
         jhvA==
X-Forwarded-Encrypted: i=1; AL+hErGPSKw9hePQ54+FzccfHcyZX7m21fMtL+2VYD40gQYDn5qxpxn8L4Ay0aXHSat/Y3fXBxsDrtTBZ6uS@vger.kernel.org
X-Gm-Message-State: AB4q+uGflqyiTyNSQ5VtFMz1SH7VnY57Z+yGD2GGmwmoH/SZmX+AHmBm
	98bqdQiWHT0zKBvqJxHkuFMLkZwxbdIc5n3vAVspn1NhT0uQikbykQ1tY3J2zn3n
X-Gm-Gg: AZFdTZfKBk8hXNNJbUrMFP7QmaZZXcml1SYbwO1H0Z9t+Y/syHSk29aV2B6nYdmaGfl
	KnzXjpKVdpL8snSamFTbEionX9tNIvoxgUxPZpBLBBbLM5SsUf09+qoSKIghW0lBVvraGPloOoR
	ItegFGzX2G7JQFg03G0vxdSzgS6ub0pd5WSZelrY3C+zoMOUyDxbIA2w39SKnUAPUz1nL+cYP/x
	Ki30ggWUEL9hX/0oH3GhQ3azC+r+zCiHBNNBVhQfD4wxDnvRoGM+hcFMkE2F5VoA3auMDCcjYmd
	w0LFmGBRgEkPI3zRAJ9yMGrNBUFdGDfFzM0D2bkVT3h7uI7DOZ2Z+TbYkvrkfEavVEo0NRLe3ie
	xZKFVkPDwVPzAFgTB2mm5aJorz5ZuDRRgbO2E5fXm9KByeDf1WupF+Mj/QtRbwUNGgmpn6zefcb
	3msCmUaTr07YQ/WYNwrBSPYs+yiP09nWzeKq+55/ho0kVMqra1SUpAg15w+hH53Zmfbhx6xRjx5
	cWKTd6m7fh2uN5AoOH+ud26Dhf2RNadabHj98l4AcL9Y8AvXdY3p7zBnGnvzVjZq3FjBZ2yCSq8
	ISqtQ2bvIYEfIsWEOUf7IezQwOh09mQIWWNrBoYaMbLq7RmneVFhNGkrcqR4ACteOCSL2IaiLfQ
	jaDdJxLXNpU4sKAx1pdJgrBtHWdV+gMrxMcFxkLJn6h8UU5X1JWErFEfK5VB6QUQpYaFFeZMva4
	OOLmiG5l0/tKskQgqQAtYR+a66raYBUB8MkAUPpos70Kx8euny1imM+wk9MUx1gBXRnJQp
X-Received: by 2002:a17:903:943:b0:2f5:317:6712 with SMTP id d9443c01a7336-2f77210dabemr113377155ad.7.1798217390586;
        Fri, 25 Dec 2026 08:49:50 -0800 (PST)
Received: from chuang-Aspire-AL15-72P.tail34016f.ts.net (2001-b011-e00d-d45a-d6f1-3f54-eb44-6fee.dynamic-ip6.hinet.net. [2001:b011:e00d:d45a:d6f1:3f54:eb44:6fee])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0644bf3sm128151565ad.70.2026.12.25.08.49.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:49:49 -0800 (PST)
From: Pin-Chien Chuang <1a2b3c4d5e17@gmail.com>
To: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Rice Lee <ot_riceyj.lee@mediatek.com>,
	Macpaul Lin <macpaul.lin@mediatek.com>,
	Eric Lin <ht.lin@mediatek.com>,
	Peter Wang <peter.wang@mediatek.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Koichiro Den <den@valinux.co.jp>
Subject: [PATCH] arm64: dts: mediatek: mt8195: Set UFS lane count
Date: Sat, 26 Dec 2026 00:49:38 +0800
Message-Id: <20261225164938.890426-1-1a2b3c4d5e17@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Since commit e72323f3b09f ("scsi: ufs: core: Configure only active lanes
during link"), the UFS host controller fails to probe, so an ADLINK
LEC-MTK-I1200 (MT8195) can no longer mount its root file system:

    ufshcd-mtk 11270000.ufshci: Tx lane mismatch [config,reported] [2,1]
    ufshcd-mtk 11270000.ufshci: link startup failed -67
    ufshcd-mtk 11270000.ufshci: error -ENOLINK: Initialization failed with error -67
    ufshcd-mtk 11270000.ufshci: probe failed -67

The SoC has one UFS lane per direction. MediaTek's factsheet for the
MT8395 (Genio 1200) lists the storage interface as "UFS 2.1, 1-lane" [1].
Without lanes-per-direction, the UFS platform driver defaults to two
lanes. That had no effect until the core started to compare the
configured with the connected lanes.

Set lanes-per-direction to 1. R-Car S4 had the same problem [2] and got
the same fix in commit 8dc2615d5702 ("arm64: dts: renesas: r8a779f0: Set
UFS lane count").

Fixes: a28f98103890 ("scsi: arm64: dts: mediatek: mt8195: Add UFSHCI node")
Link: https://www.mediatek.com/hubfs/Factsheet-Genio-1200.pdf [1]
Link: https://lore.kernel.org/20260911073058.253000-1-den@valinux.co.jp [2]
Cc: stable@vger.kernel.org # 7.2+
Signed-off-by: Pin-Chien Chuang <1a2b3c4d5e17@gmail.com>
---
- Tested on an ADLINK LEC-MTK-I1200 with v7.4. Without the property the
  root disk is missing, with it the board boots. For the test the property
  was set in the board file, which gives the same device tree.
- mt8395-genio-1200-evk-ufs and mt8395-radxa-nio-12l enable the same
  controller without the property. I could not test them.
- The thread in [2] asks whether other platforms are affected. MT8195 is.
- I used an AI coding assistant (Claude Code). It found the cause from the
  boot log of my board, ran the tests and wrote the patch and this text.

 arch/arm64/boot/dts/mediatek/mt8195.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/mediatek/mt8195.dtsi b/arch/arm64/boot/dts/mediatek/mt8195.dtsi
index 9aaf8b6edcb5..6f96f89eab5d 100644
--- a/arch/arm64/boot/dts/mediatek/mt8195.dtsi
+++ b/arch/arm64/boot/dts/mediatek/mt8195.dtsi
@@ -1489,6 +1489,7 @@ ufshci: ufshci@11270000 {
 			freq-table-hz = <0 0>, <0 0>, <0 0>,
 					<0 0>, <0 0>, <0 0>,
 					<0 0>, <0 0>;
+			lanes-per-direction = <1>;
 
 			mediatek,ufs-disable-mcq;
 			status = "disabled";

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.34.1

