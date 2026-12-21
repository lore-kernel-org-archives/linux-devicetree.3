Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860687;
	b=kIUGKXNtw7IRJMHgPsVFG3igyhb+1veZzG78oLnXGFlmJJiURAAUQometXLy1/O0JoK2
	 m0OyCIiKTwQXp5gbEjnQL0z+hslJwIY3WwEQqdBlieY+YjHTwVtMfGBUwd9XrYhTJz3OL
	 jZTpJY/GLrFVAnXGF9JVVVW0YIKWcVpeA5AJ5Y5wCRkbKMBT3DW+bE3TwNDuvOkg6PPzZ
	 ZEz1Cy0eEc9+FpY6GVil5noHgvCzqphYi9QesUd9DXE8usnoLUTTbaw3vJeORDtob7T1K
	 eOdoMNPKm/+g3NePB3nBUVahVXAS2SLBqTFY0rcJwRV9NsCmiysqTXlbevrny/ogcSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ef0nRF0hQa7fzGp2oic3F7R5QIXefjmv44Arp1Nd7xY=;
	b=2jhmbIraPLsvYoJsDkXRcJd1C3YcdOP+gG/LciUL+Y9ulsL5iRM522NpSC45zCOwe+Oc
	 C78nCzuQOW3faNZI68VLbAKsCPbwDgX2BmP4mW5iCZOGc5nDyVaH8SL8ME1UJf6MZ1Qnm
	 tyIUPWOewVMeAJL5lGqc1w/oul/iXR0ceUEhM7eoimevHWpjNzsm0cGrYHwKBwxl/JT13
	 /JC1UE9C34mfdNOy8oIwkgtYm5OXLssGEB9Lb9fhUmij/rfbxuLeKcya/oes2KC6FRA5+
	 koRa0CSHKW6rMffpyIBnBBN5pQ1J4I2bZ/59ZAuPzfFn/vJpdERQ4veRT9jszzhq8dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmsTCd93;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06385606A69B
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:44:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06385606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmsTCd93
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38aad6102a7so119061eec.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:44:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860686; x=1798465486; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ef0nRF0hQa7fzGp2oic3F7R5QIXefjmv44Arp1Nd7xY=;
        b=ZmsTCd93t80ty3PjOhb0u+gG2LGLodSjnqueGjHMcCc+ReBF/uDBEgyqb4laMIF8ES
         NP54GoSIo10uTgELm1Hv8wKZTf9ZWBnpDTXwqweiVJXj9dbup2MwyrNa4GPO48VOYBA4
         qbaxXkMyijAO8z9zi7a7SrJqvitNcQxqXq8pL/nj7BYamMV+72wP0s8RzLkDR39fK0eO
         7xztN3frMfHD5FgKpcvL4KKj7wyOI4jBFEV5xTKkxW0l/Z9tQPmscdbkVuRtP+5RdqTA
         DMv7kbKac/mk/6PMwz0o+4VUXNyKjLvKyyax3M+qQ3ii/YG7LBUN9BIfCAFkkdIg6axc
         qKlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860686; x=1798465486;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ef0nRF0hQa7fzGp2oic3F7R5QIXefjmv44Arp1Nd7xY=;
        b=0BA3OfO0aQDO/Jn0vDTYeix1TisaM4zCZtTiFqmRpsMMCmVsLzDZQI+F8eZT35Ws4y
         WeQ3h5GG+rhkLOHoZytYpZGvSN25pEdqDo9yXzy3u69MvuIGgWzjr38PRH+UHV5eWFc0
         cuuWop+ICUyUAt7+5XWW7ASGzd36GooJwTzA5ZkhYcupTDT+5OD0V8cOnCEkaEJHqZCK
         3u2sFAkE/k0bVlCQUSddzfgqzbrl+kTYATOAZ5adyPCUwSOZlKnuJuGQsSth+PaL2y8R
         HBvzKCwomEOL9t/5IVnv1hH+UxJ7w09VHDbZtL80gT6y7IE3waUOGBHsqXU9mSDkgoMZ
         q33Q==
X-Forwarded-Encrypted: i=1; AL+hErFaoa6kLnZb3hUc8ajaktuWFKiEp8qw7090fpEMQj24ZvkyYatQthXPw0XDUNSmszPBoDbkSLzJBvHX@vger.kernel.org
X-Gm-Message-State: AB4q+uE4ypgxk9do/nSJ/iHPZ2qTDi49n3RAsF7XAAR1hOAOgA+2TymI
	k1q9oTsvoogbH0DWFXG8FMQOEEaZDb0hIaZby0g6JvVECDn9z/0nYPuP
X-Gm-Gg: AZFdTZf8Uu31yq8COeBujTYYgt8EcR0kEg1uRsI39ljXfh6KKBVeGsrOEZoZGjnLhpE
	JP9ORJJ9Jen5g3zSQAA7YBkXtngvX1JKc6iKGO/usPhD+b85f8to2rEWEDMj6nojUMObKAZlKHN
	DTBzkjKejqHAigAkTAsMtr+uuj4B5D6YKHc++qn5/9TmxEY2MD3aRiFBbCM7beGHztMCguWZf8F
	+OHPpwzSxBMbZfh0u/7aLDJ6dlrxdmrXHnwE77ybZOxRifs1WghqTfwKefFl/TXz9rLOBxoT8E4
	rGH141yChay+TEoImyJKI7Q4DyG1CZAXrSCxtFMYYK7NuwC9/3OWDNuP7zUCI5Vy7Q61DK6QG8x
	CBIKM3kkjC6adkbq8LK3w4NKYh9uQfI9O1s/YPcg3PMZPTX8wkbUT0cZ+/1xLZNtBZVEdH2J9Sw
	Q6xvA0DdLiZDz1Mau/Fd20v46RryUthZNTpAoHT5GN0DWNOtYNRbEyrnxzgiz/K2dkG8Yi0wOfV
	V34YJvMcT7mlv5KhlHK8rF/Hd1N0ftxmDfcvqvpKV35mvNkrjKL5VHa1HYbewYYAratUQg99Q8z
	BNoGgyNvO+NaEYDFPI/9RSg8mNPZQh1kNOXgX6reP+yIJCfAx/wu7nGMipsEbfE=
X-Received: by 2002:a05:693c:2397:10b0:38a:bc08:b9fd with SMTP id 5a478bee46e88-38ad4ac6d65mr20331eec.10.1797860686112;
        Mon, 21 Dec 2026 05:44:46 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:44:45 -0800 (PST)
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
Subject: [PATCH v2 06/18] clk: mediatek: mt2701: Keep CPU mux descriptors alive
Date: Mon, 21 Dec 2026 22:43:50 +0900
Message-ID: <20261221134402.3672780-7-akkun11.open@gmail.com>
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

The infracfg clock descriptor retains a pointer to cpu_muxes
for clock registration and unregistration.

Do not mark the array as __initconst, as it must remain
available after init memory has been freed.

Fixes: ecc3a07f599f ("clk: mediatek: mt2701: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt2701.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/clk-mt2701.c b/drivers/clk/mediatek/clk-mt2701.c
index 5ea0c4acaf1b..73df452e1cfb 100644
--- a/drivers/clk/mediatek/clk-mt2701.c
+++ b/drivers/clk/mediatek/clk-mt2701.c
@@ -479,7 +479,7 @@ static const char * const cpu_parents[] = {
 	"mmpll"
 };
 
-static const struct mtk_composite cpu_muxes[] __initconst = {
+static const struct mtk_composite cpu_muxes[] = {
 	MUX(CLK_INFRA_CPUSEL, "infra_cpu_sel", cpu_parents, 0x0000, 2, 2),
 };
 
-- 
2.56.1

