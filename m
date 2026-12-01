Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114398;
	b=zXrFIW7311LnnucZ26I6wqpnFnVDyUxe4dMp4UwFCQuanhz9BgGCcPX2PxujZKm6q5P8
	 8xAsttBqJ/cjuQO6Dt8QJpfX4iG8LrAE3fnY+/tv/emMVc6oIa5W4HknFEzVxouSZER+Q
	 lRD/19A1Xm+jXPOv3ZVYQlgNwzz0IgJWcLjVbJrVETE07BQXNLU4cESvPM98pN07J5tn9
	 mKHccAFXuJwAcSjJuqe+qHN4CTTEtnuInqY9z5U4oDkbZOncebhmJt40IZuBXEDtjd/VG
	 cvPP+G0SFHjiDdUu/QQ4V7BDERXySwL4ceG5B/zfWi1L4kkwrXU2mhXieSiAnEuO7XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bo47jb/XoENKcIsK2ZJKvgpH6zLndnsQtaSB+3qD99A=;
	b=lY6SDLt261g4ncW9tw4fZCbrenfb6+tHOXm/QrkWjNGnoNQOxVEIOlBnHviU6jubzmEx
	 RDWNc3BJUe/GZNqlfxZQnxktvNiUdUXM/XYtl3dx76OAior3jKxk7NcgqZ8HrYNCwCsad
	 egxltscWUATShI2u3EmvCuyqGm3O+23ICiCdx/wWuoyv7k9W75clLn6mG1ZPufGICcd9Z
	 snr/+Un4vLhbTB6lfKwYWfXJBkoqk6JEox71ibYgOEP7UAAoVxqKJSlb3hB7ijqh4POk3
	 /VIhF9/AWd3Wa0HOoe1HvIH5rH5ggGysbFvvMziGFTxzTy04/OmwIr1BSP+xBVa3BAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="G1t/NHtP";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B0F260A3820
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 08:39:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B0F260A3820
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=G1t/NHtP
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so93089845e9.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 00:39:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114397; x=1796719197; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bo47jb/XoENKcIsK2ZJKvgpH6zLndnsQtaSB+3qD99A=;
        b=G1t/NHtPmisOFJG8FMWcsLdc76By/pqEO5N5bZ/oYkzC630WOC9jurFnNNZxdVrbuG
         Ok9PmlOzX+mtoUqKvXgoy1jY72Z566hiAH96gP0MyoYPfJAi/ehr8xnRrwrdVCYELrE4
         CGjf/4+keTg/iOlh74FUBN2IQWqIQDNO6zUg6Ps6T1BAKGMmef3Y1uVjZ204FzXredO1
         gYmcYWyE6OqjUl2xkEQ9i5rxw7lXHHGdHSWQLVtiU5B4+cNNC2GAwoGXdb69IKtdIom6
         lG1xq8arrtZEgsypXCt4Gj45u+1Y8MA6xOFuogUikMzidnT08mIZU1fMHnr+6GTXIYGF
         C/oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114397; x=1796719197;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bo47jb/XoENKcIsK2ZJKvgpH6zLndnsQtaSB+3qD99A=;
        b=tqm6oSa/I/+9JcDATWWsxqF8N3M5PXY9nUcbpR3lZbKhNYCYchwEwY5CJGFKT5A/W8
         VLHADEW2LhDx26e16//4s26Stkk5VbGCtbq+pwy2kvISGhykb5Dbn2L823iIAyO0MtPu
         b79icy9E+PyArXLdxxdwIpFmPIO7Yma/1rlHBlUz1n9Gv5dSkFyNtid4kHMWQ7TnwqtU
         EjnXLSdNfNgO/LeKRZ+s9G8hT5P3o/9H3BE0/PsWjxhyHSC0ImDw6iqzC9cCpx0AKyv6
         LHbRGiwBmRBSVgu66jRFjDQ1rpffTmWpgdReBl81oiIPpzMpcuT+GrpnKGVKGyWUhgns
         L5HQ==
X-Forwarded-Encrypted: i=1; AL+hErE5Vo8E93gB3av+x5/mgp8gmtTaFFEzWgHgJhch980Ospvo/ILFZxCQRkPifBPFBGfhZd4SjXkjP8zz@vger.kernel.org
X-Gm-Message-State: APuU4Z9KvrhaOcaI/YpZX2XCBizgD4q+OfigrLmeuu7qL1EgsuhPQrIG
	7yaQYYhNuyUxvMRvwb9rTu+7MYXm1yvXUZdiVDx+aeYtDa++wGTF7petwZyGHtGyDto=
X-Gm-Gg: AZFdTZfPB/KPUoZmgeZVfOq/M7iIcCO5PVwrfjSi09Y8dglZL17zw3MyCeDPxplm1q4
	1HwK1ciYmI13Of76j/c/ZDlDUfhkuyiJRKyaTch5YIzEizqWF4CVANTJZnqPD4RdUBjIwlJ69fj
	blzefWtALK22/EXfrZQ7OQHF2yze0nhALs/dv+jNNuzS7YyMlPhQDUUveOwbWUwWk/EaGBnF1J5
	sqvXwtYSjo8eHehKRedvrDkslGmRRAh6D0wi+vB/rNscVbjZMENreS5sucV4n6A38URJkgMKppq
	KpAaP0Gy9qPgQXscUySMJUqdD35Bo1tLbTupI4o3EcvsGD6EAsWpP0bxWsVucpCRgaa/rTmqzWf
	2zIwsKb+liXLy6FerHm3mFDmDudmgCEJPHkMHUHqmUvwBrXnnIaKxzvJRzw5khr6LpVvhZqXRrM
	mt0yyusWQKhwS2ZinuOftUJEeEuW9nhvdVAQuVvo2NOBH/MqhQSgU+7hFYrh00ZEWL1vtnPnFGg
	FJ7F/U0eZF/76W2Rh3C8OSovCIgxCfW35vaW73T26RV4DABmibunKanf5lsrGj7A+CepWtTAz39
	qEGwaNogZMIMIeX3jMNm4rpaYhCbpctvABpG7ly29IMbDMuIbNXUS2eGXOej7ln5iweZaqaFfaX
	TCXRxyHFnBskpkk8YAi6ozGZL9B1Fa1wJQaW8Tv4DtVMpfOqp4y/UlqHSlHiyqrSAdlKCwpzdXq
	kd++KJGOfaVIi4StHUjpDmc3HWMfxfYy97yxIj3JB1JhyhWuGQtPigSxjr32FHr/snQ78=
X-Received: by 2002:a05:600d:82e4:b0:4bb:6847:7927 with SMTP id 5b1f17b1804b1-4bb8882677cmr751763395e9.7.1796114396945;
        Tue, 01 Dec 2026 00:39:56 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1569431875e9.14.2026.12.01.00.39.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:56 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v2 09/12] wifi: cw1200: copy platform data into per-device storage
Date: Tue,  1 Dec 2026 09:39:45 +0100
Message-ID: <20261201083948.2283803-10-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201083948.2283803-1-arthur@aheymans.xyz>
References: <20261201083948.2283803-1-arthur@aheymans.xyz>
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

Instead of pointing self->pdata directly at global_plat_data, copy it
into per-device storage in struct hwbus_priv so probe can override
device-specific parameters without mutating global state.

Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 drivers/net/wireless/st/cw1200/cw1200_sdio.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/st/cw1200/cw1200_sdio.c b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
index 4f4bd668ebd2..2f25cf0028eb 100644
--- a/drivers/net/wireless/st/cw1200/cw1200_sdio.c
+++ b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
@@ -50,6 +50,7 @@ struct hwbus_priv {
 	struct sdio_func	*func;
 	struct cw1200_common	*core;
 	const struct cw1200_platform_data_sdio *pdata;
+	struct cw1200_platform_data_sdio pdata_storage;
 };
 
 static const struct sdio_device_id cw1200_sdio_ids[] = {
@@ -324,7 +325,8 @@ static int cw1200_sdio_probe(struct sdio_func *func,
 
 	func->card->quirks |= MMC_QUIRK_LENIENT_FN0;
 
-	self->pdata = global_plat_data; /* FIXME */
+	self->pdata_storage = *global_plat_data;
+	self->pdata = &self->pdata_storage;
 	self->func = func;
 	sdio_set_drvdata(func, self);
 	sdio_claim_host(func);
-- 
2.56.0

