Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860679;
	b=h++5z5Wh+D1f9KK1CHnxRqS8mQqJPLJg+8iBAv6ZenIp+SpdEXnk3pCTnI00nuVU+tuL
	 hMNI3gtv5eTl9nMtEXOvgduSZm5k9vC/bK6FUiZ0WFnBxr2rFS98/LBYi/sLlNWIVjEQg
	 j+eQL5xhA8zVVWSz1bupDavSFRjyfIp3dT7D4xeaHAg07h2oXhHEYlYQ4vpA7vPwTJ581
	 WImWWmQ1lHZfn8CwizMtQmXOplvKSV/UJTNygvllP2La9bIte0+MTyAWwIE0Ye9c3l1MG
	 xX/O8vu/TYHO6UaAXe3lCw61cpopUYuQO4WijTaelDt1jySOw4QyGrX6/gQde8yP5BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pu2WU9eLo//wkjBYvWgK7pbBBm7aSwcBhCC1BcHxMPE=;
	b=NwiQP5q46xEucuhL4yl9PsMobv/uQ/l9bYKhld3vG+t2KuRnppmoYxICtxVR69CNalR6
	 poIdw0G0WxIlV3Z3WAnLHsV9u0O8LDq4GtasgWeATJ6xIcPCU8qnTB2xBd671blgGdxZ8
	 lWjEmyIJYwhID8+meHqtJTa1jGDvCPaqYw1CoCy1UwEdBchxWLgLVAMih1SdDiYbr8Osn
	 FFG87jzAWxG38Pv3jnLocVK+f+NoFg3Rr97aYNho2offTe7Np6cYBFFOPJjVo67UpNC7z
	 880gdLoLur19Vq+R4I6WTLdkKtZzyBYm41ivrCzG3utmRtvJsgmT/++jdTIr6vmf3xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RyxDmhB2;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86700606A6A1
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:44:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86700606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RyxDmhB2
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38ab585c86aso1399474eec.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:44:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860679; x=1798465479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pu2WU9eLo//wkjBYvWgK7pbBBm7aSwcBhCC1BcHxMPE=;
        b=RyxDmhB2LWLjaBlwoqchKxIVtFFk0IfyHXHZAbmwIhP4L9doDWwCNFyWfGJ/2N2Hnq
         elk1dtZHIwaFRumvRXatJFhNYVeVYwb4VCgqqoAQkL1T6MkY1wV8o1QaBIcd/9Zge7VS
         TXkrqjTG9TpHf1NRvbC7tYej/AIjD4EBRqAJrizw03o1/wN245Ky0Q8xCZ74ZKqkXCcJ
         BjPz2KgjkomegH7TWPkhfEQCP5kdWRWgWNS26h/1s+uAWSnmP7AIixa2zFf79xwmXnrX
         MmXLW/tIF9JJw731RQvOLJwmdI0v1WFAJVQq1b/784TtaMMkQrwzzIplR7J+t3A6hs/q
         Jp4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860679; x=1798465479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pu2WU9eLo//wkjBYvWgK7pbBBm7aSwcBhCC1BcHxMPE=;
        b=vQ+w582SuopqcP4FjiHyrkVycDpaWHK0Ryf9wzT9Ul6lu0oBeCXEPfcNu/AEWz4zrA
         9r+V92lL4M0hb10HRmLlBdI5eWZMBh7BSMCU1gQKyoYb/LrboauQcAmVaMQI63FGvt2p
         JYIhBFOx8VpJuMnrejYcJOSHHmIfdgXYeYm2w4HJBilyFWHLWdxQnNcXgyZNarcZxINW
         uO5MphKj+kZCFOaT7cDYfkuPlJPjpSVXVwVHpF9y6OQZ8Vp0iuzGxRHeRRMrWBTGO1eA
         P6dBGryZbfzWAyBxdDqVI+X5lQpeGc4LswyWhKfSQzq+fi/jU4dhdrz5GY7O5Gp3mZMr
         8baQ==
X-Forwarded-Encrypted: i=1; AL+hErHrbX6kyNGTdOiXr9LV+SxrNcqNTLM7DsCDQywO6gDurpuiDN+W0ZeGLVgwGGtDpaEfy5do9NP73TpY@vger.kernel.org
X-Gm-Message-State: AB4q+uH/siz72Gadb0j4sc5o8fcqk1f9DZokupUKPpi3QDFybiEsHzxW
	vG8yydssIpW3Ym5KfjFBh0LmjSyR2KmlK/UIH+oFsrGNmLD4cugKXydU
X-Gm-Gg: AZFdTZe4O7LS9ZrGqyxBqU+2YjXcx3l+0KgHotYWD84cYs5hwIQaRAXjmkDMBa/LiRe
	FpAClU7XsLLiGT5c6ptbis9jlPiomxOS7lk7bGybRcbyi+bDXv8quBDgNq1VlMfahMLuzcDCKul
	IPrEwsvj28Wqymoa9g8TQsUtbtZdOtIA2inCaYqvbN/V8NBAAspefvMVXIw2cTDhtU6u9d/XdUg
	olUDseQk0usMcD+z5GQRjXlDQMvP9b/fajRUi4Ugql5ISIqi8FNM1TXTktRI5krLs2ehQP5YMTW
	W3XlaEnMlUL1IbnCLNbEXiJKOmyl3xJQJ3YTuhpE/uAM7rcgFxsC2lK8aMceR2zycS4zMxA9EBy
	N4giKlI6RSBhHC7IfPWzxEYvqr/TOiGNvhL6AnTagfleSyjMhctV+Jg8EOePObaMjHqyecJkIPZ
	W087UTuaNPzt2Pe6UnHCfLB/HQwcPwvSo3NLK2/Ew73V5hQkbdzAHm5UIDZnb+CS7Wkbnfg9w6y
	mr93iX+KYftPIrILXxrsXaVjnrr2NmwM4vDwSJn0XGevbpKuGZG5nDUtSZ4B1brxubVOapn0i5h
	VM4fJt+e4YVoq4gjUBdf8xE0fnk3ALoCLfZuijYJUcSg9prE8MH7d+pd9wEQRnU=
X-Received: by 2002:a05:7300:7244:b0:386:c960:278 with SMTP id 5a478bee46e88-38a9a3621b1mr10683542eec.17.1797860678621;
        Mon, 21 Dec 2026 05:44:38 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:44:38 -0800 (PST)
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
Subject: [PATCH v2 04/18] clk: mediatek: Document populate_children limitation with pdev probe
Date: Mon, 21 Dec 2026 22:43:48 +0900
Message-ID: <20261221134402.3672780-5-akkun11.open@gmail.com>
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

Commit afcec47eb847 ("clk: mediatek: Add child-device population to
probe/remove helpers") added child-device population support.
However __mtk_clk_simple_probe() passes pdev->dev.of_node rather than
node to of_platform_populate(). When probed via mtk_clk_pdev_probe(),
pdev->dev.of_node is NULL, causing of_platform_populate() to populate
the entire root devicetree.

Passing node to of_platform_populate() is not enough due to the
argument type mismatch with of_platform_depopulate(), and addressing
this cleanly belongs in a new tree-wide OF helper rather than adding
boilerplate.
Since no pdev-probed MediaTek clock drivers use populate_children
anyway, simply document that it is for OF probe only.

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mtk.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mtk.h b/drivers/clk/mediatek/clk-mtk.h
index 1628f073eb29..8b3d01bbf8e7 100644
--- a/drivers/clk/mediatek/clk-mtk.h
+++ b/drivers/clk/mediatek/clk-mtk.h
@@ -264,6 +264,8 @@ struct mtk_clk_desc {
 	unsigned int mfg_clk_idx;
 
 	bool need_runtime_pm;
+
+	/* OF probe only, do not use this from pdev probe */
 	bool populate_children;
 };
 
-- 
2.56.1

