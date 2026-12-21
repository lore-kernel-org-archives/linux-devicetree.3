Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860703;
	b=4t9hoPXUlqcygTDBrwXf/Ae1puWvYY75nf4f2Wca5/vcMKTlSb0Uje+w8Qv1x6zKLglF
	 cTETHVXVIidfncEWHAoCsGXVYKQEHIKI4K3NkV8pyhSF6UIxvFzAAGks2yZnGqo8gJP5/
	 6kdlGrh/Vu9dYiAvJUtviWRzitgpw7bWpD/bP/jBW/JQ+/eZORm3R8guwmw7NDQLzLfqQ
	 j5oKw67Mc5gRYeh4DAn6Zit2//SQgmaYlKagS8bRmBVyKpadhp+vdW8JjcwiMWUYIAOkr
	 vXYt5vvgWxUxvoj/BD6ZrSaOQhkmiAi6DTb78sVaugunwQKA8TC/2ix6fqiXp/eBzQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HT2RY+30bixJkzT4tsRTLSl3DuaCsTgNkgTIHdSz6+o=;
	b=JU/vi1ABTvdgfu2R4dn2YKvCJewdaQoNhwasJfqCFibglAzhi1CygGktugoxfoByrjV1
	 9rCZWSKd1SMSRwJGslmIygYqQ+7mkdUkeYc7BpGcbjO0qUSuEMhTTS2fjXHMl3lHEKbZ2
	 H0Sb2j5EIhW+RWbmPVVuT1OA8CfRZreAdv1vRXS63a7gRgm0ZJZSOrqSBaqq89HLZnSio
	 CjZFu5HR0tfeGQp4oTF+7BJa9fQn9R/GXAO1QbkXxgFtyZLSZJLLY86vnpeTIxTOtLnLg
	 SCevn/PZmnDWg0OnfuBs9cTH3KI3Aahwx3EnYHQFXT0F/UOtmw3OAXL98COG6RtFv+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LggyO0jL;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75638606A6A2
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:45:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75638606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LggyO0jL
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38431138772so5016911eec.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:45:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860701; x=1798465501; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HT2RY+30bixJkzT4tsRTLSl3DuaCsTgNkgTIHdSz6+o=;
        b=LggyO0jLUJ3rStilppuTRKXabnU0M79Edbr/dtc4JkN1UpwZtEgrbSZGy8bqFIPFdf
         /xS6BPq4NOnSyBxOzv7HisDhJPkCFjpIOVOpC2a+77qWmE+Gld8D3o6imO584BNbPsNs
         rTkKvT76BGOGcOYn5Xl/dDK0I+gln10qKwdOzB7ShZ49ggIE2jz/gr0v4hwGRqlKj7k4
         S9e/HYy8UN9szRqYsCXAiQJVCjVTzXePBoAAWJ+/qUOreXnC2qZ9uDx7nJZKkXPZscDI
         1lhtLaP5+bZ8Q0RBRYB7O4tjx25jXRtSrX5XTeA/Z3IUQLE6eOMjOv6bFTW6chUujP0w
         BOQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860701; x=1798465501;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HT2RY+30bixJkzT4tsRTLSl3DuaCsTgNkgTIHdSz6+o=;
        b=urD/YwflxqeoTOaDK06yapyT2vVji6fF5nqG6+VTbtHIyDg/TWsfkgTPdkz8q0PpPT
         iNOYftsv5hLco7zUkvXQamXm10vSS68yz1YW8LcYxJoz0BZ0ssdzqbvwGByXnTHZ+dht
         KZ/cjwXiJoWC7c0fQoqlH4epJ6mwGy0TUrK987VwjiaVj+OYD8lRdshoG6U6bP7D99+G
         mEw+3D1ObBrQe9/nkR5NQu2eotUJE4MoW+i8fnwsRzwYHGktguJjcgWG3GkVkWClSnRw
         KpkFkxXofv1LHptEb44fcxv4zh03rUuEXrBkcKGEZE8AZ9jSek2FgCobIkU8UjR24JIP
         mMCQ==
X-Forwarded-Encrypted: i=1; AL+hErGBTqjI6s6IESfwrdWIxipBDHjSqtqErb5IDrWfKD+aXqhSks3C4BgSoKB8QjTBgUQ24/ptLm5QCBP9@vger.kernel.org
X-Gm-Message-State: AB4q+uFwFDaOaKDkFRElgWDHF7S15vpKOTS9qtbE92aTCicHUiQatCyV
	TzXT/Bm1MdGcOMzoCeziwXKaSjbx7pV84iiajtf4r1a/SolBN8lXouRp
X-Gm-Gg: AZFdTZfUkw+y4R32C3Tw5wZF2ANytPvokAHwMGlBiPOV2WIMNsjzb2LzU+m7ROVYPcp
	Ut5snkr+kBq0yADf41W/D26gY8iNsjtE4utaSM3XlpHYgXMamhsOzshzMPmE4mpmNIvlaCMnitH
	1sZAQPxjNkP0bQiSPjMd2CV90wx45AAohk0NW/gKZ5E8cLNdeO4sOMP5TCD9j08TBAzN4jKk3MX
	2gWDeR25SXvZkLrBgu1S9jccuG/KPRsN6+zueej5fUnUyrfyAFqTJqZQWTXd9GNHFIzTt0ToXYo
	3wt6/SVMTtxNDO0p0U4wM8gERbp/L8dd+qMI7eq2foKPRkTVqCqJwZMqUuQVPPFHoAoRUkO0SRz
	G1x/EDqOsoUSNtmIHnph+OWUp7WGPu3mP9Au39Ezn+FIHHVnJtJiRftBRKHzpERYXxP3ZygGCRl
	5TtD0LlfV+2B8oiURa49rJLdCSe9eurV/1aF7k8nyBYovaBLY4wM/G0jLsYwHp40NVYQ8h9PN33
	r0TH3yIWoLHiAGLA81x6Mq/DjHAuQdo4WjJIkxD9iFOAGEBoUt9OhWNxz5bfDHmsD8CGnTX5cfE
	Szm7sKYXx/AdoG3qXcSBD7arnHnDmxOEDkZeJhRL/wS2aJiKflinWWZQtiAPArsrpHfXmwi3IBW
	Azk51iSV8
X-Received: by 2002:a05:7300:6145:b0:387:2e08:8085 with SMTP id 5a478bee46e88-38a9a4d9148mr11310872eec.31.1797860701282;
        Mon, 21 Dec 2026 05:45:01 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:45:00 -0800 (PST)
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
Subject: [PATCH v2 10/18] clk: mediatek: mt8167: Keep muxes descriptors alive
Date: Mon, 21 Dec 2026 22:43:54 +0900
Message-ID: <20261221134402.3672780-11-akkun11.open@gmail.com>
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

The MT8167 topckgen clock provider uses the common probe/remove
helpers. Its remove path calls mtk_clk_unregister_composites(),
which walks the original descriptor array to unregister the muxes.

Drop the __initdata annotation from top_muxes[] so the descriptors
remain available until the clock provider is removed.

Fixes: beb47f194207 ("clk: mediatek: mt8167: Convert to mtk_clk_simple_{probe,remove}()")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt8167.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/clk-mt8167.c b/drivers/clk/mediatek/clk-mt8167.c
index c88c41aa7fdf..d05523294251 100644
--- a/drivers/clk/mediatek/clk-mt8167.c
+++ b/drivers/clk/mediatek/clk-mt8167.c
@@ -519,7 +519,7 @@ static const char * const nfiecc_parents[] = {
 	"csw_nfiecc_sel"
 };
 
-static struct mtk_composite top_muxes[] __initdata = {
+static struct mtk_composite top_muxes[] = {
 	/* CLK_MUX_SEL0 */
 	MUX(CLK_TOP_UART0_SEL, "uart0_sel", uart0_parents,
 		0x000, 0, 1),
-- 
2.56.1

