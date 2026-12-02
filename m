Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207680;
	b=myTRg1BgH51nxObYQRfQrjwYM3bD26CfeN7hMS/6CCG3QoehJ92cXhanAal5bq+jxoL/
	 4NorRzrBv+oZ0MtLE1GKVSZf2pQuCFVxQsMykK63J/H9LTl1fSKj+1IvwazvbrR9k7w4e
	 g9mg9j43+PrwZAXKDgENMvxGEM0nB2MtuuNw4riIY0nsoEssdqjkLsdCxON/Xd3PBRzaf
	 OASvUuMWLuKWYPkNAde0v8QjR+S+lEPVGFMPLFM15tRGmfVtPmITTiuehRRsxCE+7XNXv
	 KuN5VTCF0aGgEtJuacYSoQl4F2IdLLHJ6KigITX4DfgpD0+MbhIk/Gf4tznCSvhekLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GUPvyDmBkwqmMNmDGIqrl9JRzLug58d1ciU0NoNK0LY=;
	b=bgJhHn91Eynr35Lp82oPakH4zEvK4pfWIpFLD622ga39N9iOvlTpbKcCebLV/Qqwtxem
	 upmTF4twGKrD1dFpTFbr51yhijCD30tCs8TUUQOIziZWXs0oo/QO8jeJQs/tuumTMo9sn
	 xpXdbqyqvsZmDmFjuMn1zT9LFa72CAVwctrikJeQfzOC7tbIM+67hdaC1EEf1dGxzJjFP
	 CHT9FsDiJ9ci48c5Be3V8DM9LI8OLHPaH6ai5gUwNbkQpSC9Bv9cfXZc4K74aoh2MRrTK
	 n/ghXdaJHp8CWWCDkKd+JOXRLsS/OnQGnCMR8wRmP+M6KVB9C7bdMFjDX8U2V89gJNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pfuep8F9;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 818B560A3828
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:34:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 818B560A3828
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pfuep8F9
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1474749f8f.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:34:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207679; x=1796812479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GUPvyDmBkwqmMNmDGIqrl9JRzLug58d1ciU0NoNK0LY=;
        b=pfuep8F96WAlvCZTt1Mkn3GqD1nkFpS7Ia4bY9f0pr+WdiSWolJKQcAXR+c1z7CnEE
         ToWtse+RZBoKIfqN2qV9Al1dMMzJWJ9w/bfunB4CPmr6Go3vZCytXeWIg3RxEhhr1ZKz
         j0Hh0V9F8CCgkcUNTDEWvV07dwYqxMDDjwjbFpuRHOnmF9cCxer2VQGyemiq0Wvam52d
         WZOHcCPFx3Y5RZB95ActQfxyDqE4MFJc4Liom3giYNEBYcbQKoLo/M0I2xHd3GovqOBL
         YNUBueWzoL9slDQ8drQw28Pv0+58mdWZga3+EY2yWI8zJLL9njObhcv3L5sSBv7V/XfK
         cpwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207679; x=1796812479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GUPvyDmBkwqmMNmDGIqrl9JRzLug58d1ciU0NoNK0LY=;
        b=mg1lt92DBTvNYqyzutqQftIqMi43XCjaW4S9rLQhX04+Cnnl5vgFgVvlAs52p0ojkE
         AyjkreSkQbp8pcIan/dDvuhLLs+F8PfHHm4rARSNR5Xjlgbd62FBJj7fRVK91V2ANH7K
         4Dww8zFoFjrwYdCaN8MIxcb5GzcImUHX0Y51hDByJLs7jovAZthX5DovbAwirWTP38RV
         cp59OQK9JL82VHLQzLfTxPxH1etT+0S64lJDjmcjZGP3om42qSSfUlDsExHE/9Dq8cD0
         SK636V580KbY4QcUOV8cyWHdNdpock6nbR1CwhqTC0MymB+MuoG2flmgp4J8wfHuVZC3
         ibNw==
X-Forwarded-Encrypted: i=1; AL+hErH3geWKF/hirTaTRbT0UWF2Z+Zlx2E6F7WU42FnLkuqRd60/hTWJ9XPaR/QzAjLe1IYuQ4aHsIApWiJ@vger.kernel.org
X-Gm-Message-State: APuU4Z8lwD0cV3yTlQu2gYAkr/MrDdT4RbzEYDXvZyp55ePH2N5E9KtZ
	Ji+3D428m307d9SeOjD2V8SHonD9bewNOQTHkRMSc/7K8uTba0/zqLm6+k1r52M355Y=
X-Gm-Gg: AZFdTZfJCw28PmbqO3dVDEoUw7WpzojUBM9uJmLz05FV1yGI2NN5koRVzcLBvjO0mzY
	7Bd9wvx1NNZZEzAuKJQYT3Cj1FUMWjifzRcz6UC2BZjhWh8HrrwF9cbLN9T+GU61njaE0g3XhcC
	RmhApcM6JUUet6SGt2l6vNjnawtnFhGdIK/5knzO3bBkN8kohOscFToi0YqJe/sD2/DzAi6wK4Z
	uA4uzxJLZZJ2tu/1T10CHpvLX58s/u3Xn4HW43Jd+GoPaE2X07zTL7v6wGKcS9iL+4eqld/lgix
	VTRS07sAwuaHVkwdo8EcjsD/PRBxEwKhaNPRDAqGzGfMg5nyXuNeEuZBQDc8g14L+Tdeqlvxsp8
	NyJoMGb3/dwHhD8Rx3hH0iV5eIwBCgquJU/vHqjUoGPvypuyIWeWq1ubmUI2EwYKdRCaljDHU91
	9qblFuQc7IzYgBnLcmtnb0O6t5Rh7HJfeyMOIe2s70okFDn8zF4giUNDJc4zBtRpRpfu2T3VFiC
	4YRZ4GUk0JC5l/FQpcdHHqztKleuekkPRXUeg4gH2zwkn7b4Z0ssZjKJLBxtm84BtOdTCNkBdIM
	UCLCULrN0QpIPPY8hV+0cAPbac+DIROQdzrQDgqtuW7bu0BZDgbCQwWWtSM8qH0EZGSfxyF6JdH
	f/bj0j68ZyqVgbyhBgbxyKlrKjrl+xTRWOPmAFEDI8jM3Ar3NzavjiV3dVOeSE6+2WM3vyLDOAg
	GWjn6BGRElmk0sVaiLDEaz/rFg0ycZ/n69/LXsqkAMPkqXw1rMz0P1G4d8U7PSEKVpBg==
X-Received: by 2002:a05:6000:4617:b0:4a9:760f:1824 with SMTP id ffacd0b85a97d-4abb19c153bmr75770395f8f.21.1796207678886;
        Wed, 02 Dec 2026 02:34:38 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ad6403fdbbsm64538348f8f.15.2026.12.02.02.34.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:38 -0800 (PST)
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
	Pablo Mazzini <pmazzini@gmail.com>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v3 09/12] wifi: cw1200: copy platform data into per-device storage
Date: Wed,  2 Dec 2026 11:34:28 +0100
Message-ID: <20261202103431.3727508-10-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202103431.3727508-1-arthur@aheymans.xyz>
References: <20261202103431.3727508-1-arthur@aheymans.xyz>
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

Reviewed-by: Ulf Hansson <ulfh@kernel.org>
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
2.56.1

