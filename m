Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300689;
	b=GC4i4AwQD0hb7dTcquyaD+Mvq44awOw052fNGId8EblVaq64W+memvuXXJXBGwsXUbcC
	 Yr7Y/nz+OrmjwMYzw9jNPJcNeO+xnfIoSZq9AWXOGUkO1/CtXXB9Xbxw/ryoYvUx/B2/l
	 DRltGEruoPFyf7lPFdLRUWEiVU+XGSz1ZRA+APwUuKHoug3RlCHxNY33ahi6iy/zR2Dwa
	 ezUnkm3PB//11FhUsPJD2Uk+9RLvI8bZByxt2XSZqknlz2PfjejYsGJsft1ED2yHW/8Tv
	 v+8KNIU7AYRPNOK2X/3REw2gsAadgTSyS8jemJWOUtR1qhUOuK2xfNd6QKs9Ef11K2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gGBPYJUqehUDRD0Q6zVqhjZO2b5MRuXk6nL7JCDo0tY=;
	b=WdFWUDGL//oqVP0ESzyQE4ZG35tS3OFybsDWhgN2Zhb4q6Yt3vQoyfM8zPjgpXpCPc8h
	 zYmM3DhLIeOYABjC0cak3wyvG79h6Ep+1vMwxFs7Q9o55Z/Tu1URF++N8QknLbpalNT+r
	 DheoMRw/iA97Sg4/qtkYtHyvuF4pQyVbLpqR0lF/SBok+sZu6vbBiiV2YJl9l7wVmjMEj
	 uXMPjS/JLsulhU03UPGJNL1Pzbzf4C2zpSFHdSDvxfOS4G2KozfkBDzihECHWXn/5Tcl/
	 SFICp1EediuycxaOe+ZC40h9ornxv7zhJp4jdVaIM0IjUgFQjbRXtqunkR240AcJ9tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hdcH9I3A;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F52B606A680
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 12:24:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F52B606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hdcH9I3A
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386ab9ab619so21632824eec.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 04:24:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796300687; x=1796905487; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gGBPYJUqehUDRD0Q6zVqhjZO2b5MRuXk6nL7JCDo0tY=;
        b=hdcH9I3AF4HWdy4vtDEn8hjNgsT5Or6D9DHL1+SlXI9ZiWpoP/sJRuaxNoCwtYJIk8
         5KRLkiwoFgh5i8yiZGLDdXn7CkzU7Cmg2j8oddYywGOfexj9ANvxHyJOVDXev2C7Og99
         3VGnqTh5yHz6w60odVBcNsJxLMGWuO/C30VP4uYWFrkEgdjZcW5r4nCzMp7W6ujAa7sw
         cm/f2+uhmTz+tDOlOV9Jw3w7jU8lrh2jc3kXqAFoC7OCX9oDKIiTshOewvm9bICcDUnR
         Zkc5E305V0mbVKU+ivr+8kZhH75m/qa3DrgxBkaojQ5ItsBbEOQ695seFh1n9X899i3+
         pxIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300687; x=1796905487;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gGBPYJUqehUDRD0Q6zVqhjZO2b5MRuXk6nL7JCDo0tY=;
        b=uOtaLJ47D3q3GW6wJSzwaqN617HxXkAxM8C3wrIj9P8JGw5diAZ6YMCjNm+HX074xc
         wrcc41QCstG6vvs1VZGG7C6w6+5Y/1a1Ef3pRxLQ9PkgCHLoZObe4GZvC3jLaEDJ4XOs
         1MG4Q6gJMR8CGXOlv9WeFWGWOOqzsy7Sh4rWneNd4TCFg0hUqAtGdijjQT1NToQt7xbD
         29vlNoh+Uog8rn8GPr5ehYLYkWt49e8oQUXqThd+XoF3ES043XlCziwH2DFlx66/Mc3J
         qWHDbMC79C5SxXOeK9melEJbUjeCq+/zZxjLbgjiugiijdmXVJjXqF/MYn7Q4G0oqtNv
         NCVg==
X-Forwarded-Encrypted: i=1; AL+hErFxakFDa/IwnniN97R9jq8Zy6z832ykpcl0eimM9rK4VqxoGncMTLVF4tsuMOgbRS7Xweakuyxv8UAL@vger.kernel.org
X-Gm-Message-State: APuU4Z80Zpbt+72hrdltrD2gJQ+tTzp0YY12CP2KVn4mZqF/QXnP8b9M
	YpkiF5KlIIEA9SGHa4iJ4+867/tdiwZ4wfFnvvh8TLEnlqRM6A6XiQez
X-Gm-Gg: AZFdTZcghmzmX7E7XFmPm11cJl7EC/UlzLitXD2N0r9M9Bz0re2If0mRRP33/+rGeep
	FiiGuefEgXmCv1dKMhXYVL5nFi7J3T4XFFt3pmuD0klS3hEdNsN4m4OLiJOoOReJpwazPZuWWwL
	KyGgq0XBrCO4zizmZzZGWb32zBRDXSZaxZngozU2kw1yJ9qNKkaIrDWNdOTTAjArL6+U2Hjxlew
	esqacwH+zcCDa7NlwXywoRG38OtvJvXeWg569S2oERfSPhCikwR1GOP7j+leujcFxr9mmrYEpwh
	sNt7bDBK4aahpt+hLASrpQeIjw+G4JPa8P597zkivUIz7EcHNdrlMyAhtK9jWWoOh8m3P2/C6/r
	9bZ+ogWp1XUDXmGiUeitQnKkie3/cRmFEc90kFenLTvb7tEAASnSHXfT/KjfWLZ/cuNrwHJORjY
	6lcVxf4SVc4mksnPp4hmatXj1lo71FNqdJt2GzbZLhN0nxzO/tPx4s7WHwsQGqzmzUZatYubt0Z
	xQxC5O2LOTENHlKOmnO/7hUYK8/H795O23LhwrK6XNFEGbLRt+hG88mooaB0CqQGJJAlLjPzegx
	REi8EFhw/wWx/7iKCt/tMXwKQV8WXgUQFZXn3YCw7LTZGcY2McIvwIoDlJEcZoOiqvIl8ZHsfzE
	=
X-Received: by 2002:a05:7300:c011:20b0:386:b100:467f with SMTP id 5a478bee46e88-386b1004ac7mr38142055eec.11.1796300687378;
        Thu, 03 Dec 2026 04:24:47 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567abb870sm108777099eec.25.2026.12.03.04.24.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:24:46 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Ondrej Jirman <megi@xff.cz>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH 2/2] nvmem: rockchip-otp: Add support for RV1106
Date: Thu,  3 Dec 2026 12:24:12 +0000
Message-ID: <20261203122416.682071-3-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203122416.682071-1-weihong.guan@gmail.com>
References: <20261203122416.682071-1-weihong.guan@gmail.com>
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

The RV1106's OTP is read as the RK3568's: 16-bit words through the same
user-mode sequence, 0x80 bytes, as in Rockchip's own driver for it. It
only needs two more clocks, so add its data with its six clocks and the
compatible. The RV1103 uses the same block and compatible.

Tested on a Luckfox Pico Plus (RV1103), the node as in the binding: the
OTP reads "RV" 0x1103 at offset 0 and again at 0x68.

Assisted-by: Claude:claude-opus-5.5
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
 drivers/nvmem/rockchip-otp.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/nvmem/rockchip-otp.c b/drivers/nvmem/rockchip-otp.c
index 7eb834516..43712b6f0 100644
--- a/drivers/nvmem/rockchip-otp.c
+++ b/drivers/nvmem/rockchip-otp.c
@@ -387,6 +387,18 @@ static const struct rockchip_data rk3588_data = {
 	.reg_read = rk3588_otp_read,
 };
 
+static const char * const rv1106_otp_clocks[] = {
+	"otp", "apb_pclk", "phy", "sbpi", "arb", "pmc",
+};
+
+static const struct rockchip_data rv1106_data = {
+	.size = 0x80,
+	.word_size = sizeof(u16),
+	.clks = rv1106_otp_clocks,
+	.num_clks = ARRAY_SIZE(rv1106_otp_clocks),
+	.reg_read = rk3568_otp_read,
+};
+
 static const struct of_device_id rockchip_otp_match[] = {
 	{
 		.compatible = "rockchip,px30-otp",
@@ -416,6 +428,10 @@ static const struct of_device_id rockchip_otp_match[] = {
 		.compatible = "rockchip,rk3588-otp",
 		.data = &rk3588_data,
 	},
+	{
+		.compatible = "rockchip,rv1106-otp",
+		.data = &rv1106_data,
+	},
 	{ /* sentinel */ },
 };
 MODULE_DEVICE_TABLE(of, rockchip_otp_match);
-- 
2.47.3

