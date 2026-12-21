Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860730;
	b=rCx9dX65EE5DDUPiX6nd0Vfm8Zs/8BVipeNbZkjDFs5jZhp7MmqZKeiJAn2gioW0tKEr
	 Ess9DK0rPyBFKcoFvSmwHVYWj+Gimyto5Y/fdsuwMosStebrbV+ZvSmzg5sDUHJIm/FHZ
	 RepzH0uSpiyXIT0Oc4XgWJggFbYcybBWywAXWShpFkTyUvlLq8zvCP++97fIzKjMV3w3+
	 GaSIPVYMveVY+IG5zQAXkZHM/HwXF4lBPWofgLXqvW+AWOIi3Q2WScrlPv7pkaKIWd82n
	 peyjwxuiX21sjI6+JKKLtya4uBhR/bMAhHCmPkrOralQkoMQAmThbwGMHfSJHQJItGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6OkpS890DzaoYGkedhlCvi7l3czPLNUwE4jWD17AV+s=;
	b=lRHHqbkRSCsJPFBW5HkfcJfTp+1/K03nrRqS9potTbIOFrqw+WXTneLNUTdzc4/LlFED
	 y/mrAfwPDE/XUasPu0Oscdv5CE6HfzZiSovY5Nj/Vo0Md8ca8XoW1fG+MBAeuSmXvtpQb
	 vKYIQuU01ulwuQ2um3sHhJpg40kZf0ywTLrQENdCss30UjP4alVJVPza+L15XR99QmBIm
	 fLfpjJ0I+FFAYNz1uF+k1heT7IrHu10ZVqcsaAvJBPvJOXNUazbBmhpDZJ2dHrIVoidsU
	 mPGu6bk95N0NDCP94fmNZVWjuuBAZ3Hhj7mTtksnV5knzYPj38LfusjxwXhWgbEo2Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WiWgteXt;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD596606A68C
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:45:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD596606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WiWgteXt
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so5458208c88.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:45:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860729; x=1798465529; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6OkpS890DzaoYGkedhlCvi7l3czPLNUwE4jWD17AV+s=;
        b=WiWgteXtHPwpHucAlCg5ArX+wElR1fbDagMbg1YTanX/Rr5Mi997si8inrvmek+rDI
         /+sBaOCmP1Ste4XBV+qMye7vR2Yq17jMLXCQyi6jbetf+OTWAEWjtx+JCEWVeMS5pU4X
         WCYppawo6lFq2Oi+7J9RodzfUMeIi1RwTP7p9Mi6svJ5HiQVVEANv38GuzTc3B6AIks4
         56BdkNr5HDLikKI9ZSYwHVg3p8mqQY56OnYyix3M8XQUkywmy6AccGZbeoljdrNFJOV2
         Za7DcPzjC20VLFXbVhqjj0SlJjxRk3JRhnzF/qDg5+tI/vHBUOg5zQDE0HbcCaXY6keT
         QhIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860729; x=1798465529;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6OkpS890DzaoYGkedhlCvi7l3czPLNUwE4jWD17AV+s=;
        b=DqhgbBwkxm/9NDVkn7z0UTIf0MbZO/RP/hlCU5Kwfw7uffzeOfroY56qJ7uuNkzvkg
         tgomO8LRfuQNon56zGRHrjrf69gV61eIhIU9Ie0MUaxL2TDUw1qCLmPQrT2LmRfRg+Ia
         0eJILuRBk7Hsn2jwCbcmGAZVhZLi9omu7oGamGVpNWr2sFVDnx6bY6QYh+x3/BTooo37
         t+/aUsROM8/HKYPFXFy4LElLP72MUj06/OuJaBljQDsJ3N2gHRBZ+EN2+0vH9ENLsrdx
         gG2snB0qCpQKyzrzgt+OqL1XQrx1VS0FkdxskKmDY2r7cixCU2dToaW4w0+P3kWcmZYA
         AnVw==
X-Forwarded-Encrypted: i=1; AL+hErF1Ia+opVrrLuLKUnUGqf/ZXwZeo0FqniW80LU2k0qUNir/xYtWZ0/tYoNX8DFUFEhw6iA5ZruRzh99@vger.kernel.org
X-Gm-Message-State: AB4q+uGSAWJKn5u9L4RXhg1ESC9uQ2wpkwPwxKQs8IgxfWDHXvmcczk2
	PZmjxdJS+kxQKOLDq5PZnxDK5EFVP3vp50FTZVsgWcY+5OyuT3rDhbU+
X-Gm-Gg: AZFdTZdSOSmAdE4K7laV6/QNmMZ+MnOirAoguSIsELmkhxOWdZRgQX2WWji1gRFrxGJ
	ZsS8MKypegdplGbH8PHnRbWaHUQTKxM6Qtxg8gNTwUEH7wrIvNWN+BIEfh7SE8oXOFj4HzxkyMy
	DpeK1K9FWI1+GKOsP4Sb7lkVhEN40csQGRSaMBqrBhlcvQSDG47M89kpqJPcG4DrKbDTN2k/7em
	LrQbZkxpa3PSGJu4Rn+ThVp5mYV1YwrdKqSS18X9G6+/eUtTiA9X0jjkFVfZ5DszBHWXqNXxIIH
	FDMx7dNqzmj0C5liALfa9WrQXq4IRpDFXFCc3guAs7I4RdmXIClDWBzs6QpY5pTbxx4NnhGaTje
	TsXxKmsSc2YMnSz6iUPVdbNjW3ttMp5lyP9VMHUyFWU4r2JfHLncySaW5LHmR2p5cgaqQy6ybsy
	HsTJfIjwb8Wou3j/sriX4sqkYn8S8wwg4GWz96YzV+oF6sHqkHlI8Kef6tqnedxXVUA4/DAAyNh
	ZKBB2Xt+Nu2iHTOOOmhCaBVIHCTrIDBS9IDkHzlWOZZX+KSLJsjCVUHpvWoFehD0IGEaxHLkaqV
	APvMknC6Yol+eVV69C1a/ycWr3jSMqt8UVklcHURTtcoPNkmX18Gl8kocODI8NU=
X-Received: by 2002:a05:7301:2f8a:b0:38a:3cd6:10ee with SMTP id 5a478bee46e88-38a99fedb33mr10078289eec.4.1797860728694;
        Mon, 21 Dec 2026 05:45:28 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.45.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:45:28 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ryan Brue <ryanbrue.dev@gmail.com>,
	Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Jianhui Zhao <zhaojh329@gmail.com>,
	Ryder Lee <ryder.lee@kernel.org>,
	Sam Shih <sam.shih@mediatek.com>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH v2 17/18] clk: mediatek: Fix MT8173 onecell IDs after common probe migration
Date: Mon, 21 Dec 2026 22:44:01 +0900
Message-ID: <20261221134402.3672780-18-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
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

Migrating the MT8173 infracfg clock driver to the common probe/remove
helpers stopped using CLK_*_NR for onecell data allocation, causing
a out-of-bounds registration due to an missing dummy slot for ID 0.

Add the missing dummy slot so all clock IDs stay within bounds.

Fixes: 8c9dacbf42f1 ("clk: mediatek: mt8173-infracfg: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
Tested-by: Ryan Brue <ryanbrue.dev@gmail.com> # MT8173, amazon-suez
---
 drivers/clk/mediatek/clk-mt8173-infracfg.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/mediatek/clk-mt8173-infracfg.c b/drivers/clk/mediatek/clk-mt8173-infracfg.c
index fdd994736e83..2feba32da252 100644
--- a/drivers/clk/mediatek/clk-mt8173-infracfg.c
+++ b/drivers/clk/mediatek/clk-mt8173-infracfg.c
@@ -47,6 +47,7 @@ static const struct mtk_fixed_factor infra_divs[] = {
 };
 
 static const struct mtk_gate infra_gates[] = {
+	GATE_DUMMY(CLK_DUMMY, "infra_dummy"),
 	GATE_ICG(CLK_INFRA_DBGCLK, "infra_dbgclk", "axi_sel", 0),
 	GATE_ICG(CLK_INFRA_SMI, "infra_smi", "mm_sel", 1),
 	GATE_ICG(CLK_INFRA_AUDIO, "infra_audio", "aud_intbus_sel", 5),
-- 
2.56.1

