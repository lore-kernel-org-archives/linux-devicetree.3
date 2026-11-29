Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916921;
	b=hy5IYDweGZTxYTcylFe9/FmxMrJj7KC6AWhkhby/5DcVaS7trrtt2mFz021IJbFmcxz9
	 T5hIYRYMboCmNwujympiVZpCk3hTf24usVCIppPDfMLB1Zb+NDsaGOxQrqLy/+EmTGjaK
	 1ah4wAL7sDxhMq3J0ysufrwFp4uIGV+PBIDIQ0EKm93AFnkvPaSQ9WWNzUU2TvPC1hOu/
	 XaCXDAN7/C/gCRFp5qZr7A8XiAGxJpIMu9CRMxSpv/GEq8iimX43J1b3VswE1XfN7pimy
	 4GDhFt/ZAXvhCc41Hut6Mt788IP0EDJeaQgMZVhXnWlLzGtZ6og+bgmJ485onKvITIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SoIK+pGyTF/yB6+ncd+7RFRH+m8FzRAqw9a6v/kQYAo=;
	b=BE+NqUXK6Riyru8PZhL44UDmvvL2AiXmd5g9AifEcQ35hfnu9gHZC8lcTrPXOk/80wPb
	 BKcaLDDneaxzdvl2CfknbaYkTU9y02SwirmbutNMNfzH7O+F/qepWMc5vVf+v1xfaNjil
	 TmNKKTxRSlsG6WnShMrR4mFe/pFM3YNDIb+yXm+3yizLgJtNptblJh0CP3XQULVoAEhM7
	 ZMdekAfOyj0DWqrK8Wfk1a9BBGp58w3G5hkwc8w0bU5JAgf6u4UpN47IuzFTmK+/UOXDq
	 5DdqvFp01Ekg5nhmAOhoaS1k4HiveFUY9wPt4s/QBoosEMwzXsm4w6xKgSIo/yivw4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=et7ha0sc;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACB9606A32C
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 01:48:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EACB9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=et7ha0sc
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386bd881d39so853670eec.1
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 17:48:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916920; x=1796521720; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SoIK+pGyTF/yB6+ncd+7RFRH+m8FzRAqw9a6v/kQYAo=;
        b=et7ha0scJvFTsJjd6tGSoUWMVxXY+LFPhSDN/Hn7CEkXtmI9Z2Wo/LaEoA5d4x0cts
         YiYzyRj2RNXONdMNOOxZVY/MhUXL09RNVsJlyhUwfkoAh5uycOi8rP9Y8Ns7oZM5E1sB
         XL5OCQwy0EhbgBMI6FFQUN4mw/rKwePUaO9WIaaFwC8COPQzzOPM9xudSNIx2D/1fofK
         NZDgGXEBEeRtVIqBAGl65X2IF6SuOyF1ZYsJwCo/sS2Z7na1Myi44NHBCUAJghaLOhUo
         V3gGbPfndW3CCwi5kmOGEJTpdmWa6x6XCWmPzXzfzCpiJW797NcaTJQ89d5SqlUORF3w
         uFOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916920; x=1796521720;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SoIK+pGyTF/yB6+ncd+7RFRH+m8FzRAqw9a6v/kQYAo=;
        b=mxlRnkw9LnvTPHGh38yAaAi/AEcuMyXRiq3wK3bj2cWBeeOG/eF2Y6cUC9s0fqBRpB
         2R5CiNcumr2Ahj1GWDudUeQZ/XP2tx12bZlUwLWzY9iD85T7hhjHgcOCEIGH6ay57HHu
         GX+OyYWbDy1rccN3Uwb4xcF6zqmyFvQbF7tHDCBBqACqHzbr/9+6biO2prFxBWLrtD0S
         grsJaA8hSAD9+wtoEHsDGm5JCWkkv3WUeQnQEPfQkBIpWfIs+rxFL7Z8isev6QleIHC6
         Cq+jBA3lDNdbyghU6GtlGs12A/xJff7djXeDSYgnTuLkyerH/5i5yPM8sEPUxxcr7R6R
         sZqA==
X-Forwarded-Encrypted: i=1; AL+hErEBMGZXDfdvgXGIBACXesFWWPuBylh51FWjUeNXGkCFYzvkhAsZgro2ZFTNIu7hX3+G4aDw+Cngjsmh@vger.kernel.org
X-Gm-Message-State: APuU4Z/KXGN6MhrHRl5tFNeJciwTdKrD0XzxxPVDVBfK1bytpDvf0aad
	QIgaYkBIaZ1tv5Zmb+Lzvte7rxIR+SH8YNbyDHCLMvcxG0hTZ74szfGN
X-Gm-Gg: AZFdTZdBghQLMLiXoBhCrrISRdya0XmHkEPIbGOkmkXElGogoBp+S80u6W0IwOfzK8A
	+pu4Br8LV49zl6CNOVHe+hV5ia0n2jLhY5PiZ2FrYAEUpgRezi3wGMK6lIalKq9O2rFDsuvU9Ux
	WOMZSj11x4xgQs5fUuEfGclHORmp2EetNDHlBc6vYLGMCsTavT65GRRtf5ry8u3O+7lJ1/Ii4zQ
	mr3uji0TyeDycfYV2ZpA6Wtnb7zLWX9UU3K0VSRaA/S4lR0e3hT5X4O9vsAiY6sj36ky8hF8ts2
	h113bdSNz6MVyP35G2xnnTbgelCCTQZuTxHtN6Uz71EM6wzUy4JFYGZXYr+XUjz5hkdM323J8eW
	s46JI5CUQbrz1dnLPO+E23fYzWStFDyNxvdKXIZzeZrhOgU5R4v6veEKBaMDjGWG5PZGZWx661D
	pFjLwzCxmNiGaCK7tgEtmUXquWJiZjZni5X1NuCzJO62eRJ3t4S6Ptwzkr4u+1S/OYmqiJidjLa
	OH+IhyAvlIimUVkS7A+rO3K34YTqb+1o3Hskr3DJORgrjd49sonL20e9o3eMWnMx4rwMbXJvGSq
	fx5BIgzaqmn5U7YNcYH6cv8BxyysiwDzBIucU2+vcQ==
X-Received: by 2002:a05:7300:bf27:b0:36d:3c0f:cc6f with SMTP id 5a478bee46e88-3856c9a7dd1mr32202146eec.3.1795916920186;
        Sat, 28 Nov 2026 17:48:40 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:39 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH linux-next 22/33] dt-bindings: clock: mt7629: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:34 +0900
Message-ID: <20261129014745.3375923-23-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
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

Remove obsolete clock-count macros that are no longer referenced
by in-tree sources.

Removed definitions:
- CLK_SSUSB_NR_CLK
- CLK_PCIE_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt7629-clk.h | 2 --
 1 file changed, 2 deletions(-)

diff --git a/include/dt-bindings/clock/mt7629-clk.h b/include/dt-bindings/clock/mt7629-clk.h
index ad8e6d7f0154..6c7acebda6e1 100644
--- a/include/dt-bindings/clock/mt7629-clk.h
+++ b/include/dt-bindings/clock/mt7629-clk.h
@@ -168,7 +168,6 @@
 #define CLK_SSUSB_SYS_EN		3
 #define CLK_SSUSB_MCU_EN		4
 #define CLK_SSUSB_DMA_EN		5
-#define CLK_SSUSB_NR_CLK		6
 
 /* PCIESYS */
 #define CLK_PCIE_P1_AUX_EN		0
@@ -183,7 +182,6 @@
 #define CLK_PCIE_P0_AXI_EN		9
 #define CLK_PCIE_P0_MAC_EN		10
 #define CLK_PCIE_P0_PIPE_EN		11
-#define CLK_PCIE_NR_CLK			12
 
 /* ETHSYS */
 #define CLK_ETH_FE_EN			0
-- 
2.56.0

