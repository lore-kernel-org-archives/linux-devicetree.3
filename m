Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796078013;
	b=fP3aLMUPg0WiSPUGdMPNZeTWaBiqmiEOtUwXLiCULq9KGDjraBcm/nuZSKwxbA0ezCcG
	 0kCSJ2Bo2T8bQIbKLMpdiPjV7cECuWOjOgy40YMvcK0MboJXHPv25efbBEKAp+tqK4py2
	 Yr9w6uP6LmGKYrBbMj6BQij8p8/2yvyFnSoh91Oo2ks/0EXkHuNjVLY1ubenqmWWV84rl
	 4GzyPz5bpEU4ffu6lvjgkADtZjpjyziJpQMz8Uno/9Jv6czQ14SbgskwUzDRjMEFVWSjx
	 gsx+ZgWb543aKkdXVMWhCUrvKAqLVmmo80W4vhvzPg40gd9HwCuXTd17JQk2Pd6su+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078013;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=MqvFTN093f7hbT6/AAng1pu+YkhCaCRHYOHjxqd9NuE=;
	b=eN+05tlN9pFu7fWrtOv0tSYOXT1KVGTKNf74Z/FIclNklYgprn/XkxQQi1eUYUBdfwwV
	 xUi5NugNdtu0bxjKk/wv/sL9TiUheAntdigp9EN9Ub1FZxaoOg/woXOXdvHlJXYFrdVrI
	 yL+G7yQ2Ir+Rtu0rXeE6OOCEyR6JRIVoRn/MQBqAZVuJfgFG7CX/1HL14qKrMItYhwV8o
	 LL4M7P2WSiPIo2ETy0wGGRXpteZN1E65uR+8fmsD1Z1+XISVgxAMkGtMICe+ecPAsXYM2
	 qGdiJ5ASa+0G4fzHcB6CgGltszTEv+EuCEOr28ehJS1WSdlB4pfDDh8Q351K0SEZNKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WcGci8LN;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE75606A687
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 22:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BE75606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WcGci8LN
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b402824d07so7067914a91.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:33:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078013; x=1796682813;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MqvFTN093f7hbT6/AAng1pu+YkhCaCRHYOHjxqd9NuE=;
        b=tfT9FLNfCcBUzJM1kU9ehL2atu6G1rUNcJkF46fbxz8FyojRE1DJ8jawxMg4cf9iiz
         0RbdT48RHDOb18Pxks13N98iyF10gRustjrLi8G0d9EIIHBxN4UtydWn6mnfriFo4492
         22dZcvNm/FbEQnzXhowpWycSPdhlg+StluO/XPiZb0lbzjs1mOCHt279UHJhZkJw7Dsw
         K5SE9Th+m7JRlO8w0ZfyDotr9NAHeqHl5J0kchikCBKh59TYXjvPZ9eHTF5ANRnU3slT
         rJEGvpZzCP9DAl0Kkfc9DNoVO66PeQHRH23YSyN7BdJpDZHE3FLmwfnDjurAkxTqp4og
         7Z1A==
X-Forwarded-Encrypted: i=1; AL+hErFtY7uiXgJpFLTVT7PCRsSCQ3+ayBXhuHuBD+gz3NMxtzg4CzLeJF3pj2UQOIpGQ6gIQyoBBQPTBmZu@vger.kernel.org
X-Gm-Message-State: APuU4Z9csdD9bXIOWjuWIExOoJz/m7USdWSvnpk6MyWjcod4zYt0aKLY
	7GqPHEBXP9Dg4P2IOjWgn9tFWYsWz8J8Vv8G+k2hPauCEYjwgrdxXpdJcRY/nUywMIQFtayFFBv
	cfmFGO14D4IBD8DHkBlRf0saEin+3XEeDv/jb/9Z2igP3dTwUmjUJc4DBlUzAaQgN3lauvSfmR9
	dNPnh843/ITSZPKA3Cj0Pl6YzVw97ar5l2CO5RXGzdM1ghqil1zvJh+i0ns5S9pC1frWgOKkv7e
	bDvlelvlXaixG5QCJNcmg==
X-Gm-Gg: AZFdTZcTJ+CkIay1JcBB0y8th/RrjhVL9fG+/3EWzypuowbO/+VJUgqN+ivIMYzHpVe
	+6Uy5C3jzcV8+VhrK788tJOXmB9MVFuvo8DH8RaNwKh23LaU05Ex4QIDBCyalVvpBOz0ve8UCom
	HUC+oMTRqm52LjyQXJ5P52Hub60cdLbM589lWNQsroXbwJ01MILz/zKQaCjZu4giLYupyzr1HUx
	YIbJvJ8O3vEBWJjQAKklhoQ+0GES2XiD8nOBjJSTeYSE3DlZFpMfhkUajiupBgf6P92jdF8XBbV
	9ZCznzOhqOZ4U/V0d6WU/gIYuMw7dKVYSywBiwaXkHx/MlqF8Mj+2vtyqN2f3v3OxKVeLbWH2FD
	708Yv7XxKvJa69X61WYT3/77Rixbmq923EmJ6lnryY/1P6OyCgJoKGE7kIQVHogf1pfBDGxyHix
	7CV859ZudnnwYwxeW7BTlvyNJpaU5bDPKt0s1dXrwzLIg=
X-Received: by 2002:a17:90b:39a7:b0:3ab:a3ee:33ad with SMTP id 98e67ed59e1d1-3b41c8d95f0mr35778501a91.22.1796078012886;
        Mon, 30 Nov 2026 14:33:32 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ab582a3sm22733144a91.0.2026.11.30.14.33.31
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:33:32 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso12955224eec.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:33:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796078010; x=1796682810; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MqvFTN093f7hbT6/AAng1pu+YkhCaCRHYOHjxqd9NuE=;
        b=WcGci8LNGHXdxH/X6XWqO/vjfHeIeCbuLTzhL9TQkroqP+C3u9SYwGaa+vXyKFnD3v
         yFYZ2O0zDdQZ2NLj8m3yuEq4g44A0ORsay5Pkim4Tv4WnqaakUIX4g5CqO5fM2P6W4+g
         kuD1m4XMjOi5TAiD8Gyp+32yVBv22Ig9Qni5A=
X-Forwarded-Encrypted: i=1; AL+hErENNgiprVCXnqEgcC2qHlQOxB4cQUB2MkxcMyMjxHjtjM8mpGl3xt2mBoUsR2t8ac4eNC4Ahhk9Rmxd@vger.kernel.org
X-Received: by 2002:a05:693c:88cd:20b0:386:a16d:1bce with SMTP id 5a478bee46e88-386a16d1cb0mr27130960eec.36.1796078010083;
        Mon, 30 Nov 2026 14:33:30 -0800 (PST)
X-Received: by 2002:a05:693c:88cd:20b0:386:a16d:1bce with SMTP id 5a478bee46e88-386a16d1cb0mr27130935eec.36.1796078009402;
        Mon, 30 Nov 2026 14:33:29 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566fdce48sm110023215eec.14.2026.11.30.14.33.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:33:28 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: linux-kernel@vger.kernel.org
Cc: Yuval Raviv <yuval.raviv@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-hwmon@vger.kernel.org (open list:HARDWARE MONITORING),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	bcm-kernel-feedback-list@broadcom.com
Subject: [PATCH 2/2] hwmon: ina2xx: add support for TI INA236 power monitor
Date: Mon, 30 Nov 2026 14:33:10 -0800
Message-Id: <20261130223310.2979752-3-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130223310.2979752-1-florian.fainelli@broadcom.com>
References: <20261130223310.2979752-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Yuval Raviv <yuval.raviv@broadcom.com>

The INA236 shares the same electrical characteristics as the already
supported INA232 (calibration value, shunt/bus-voltage/power LSBs,
alert support, update interval), so it reuses that configuration
verbatim. Add it to the chip enum, config table, I2C device ID table
and OF match table.

Signed-off-by: Yuval Raviv <yuval.raviv@broadcom.com>
[florian: forward porting, commit message, comments]
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 drivers/hwmon/ina2xx.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/hwmon/ina2xx.c b/drivers/hwmon/ina2xx.c
index aa5b39a87622..82598d3fac90 100644
--- a/drivers/hwmon/ina2xx.c
+++ b/drivers/hwmon/ina2xx.c
@@ -126,6 +126,7 @@ enum ina2xx_ids {
 	ina226,
 	ina232,
 	ina234,
+	ina236,
 	ina260,
 	sy24655
 };
@@ -225,6 +226,21 @@ static const struct ina2xx_config ina2xx_config[] = {
 		.current_shift = 0,
 		.has_update_interval = true,
 	},
+	[ina236] = {
+		/* same electrical characteristics as ina232 */
+		.config_default = INA226_CONFIG_DEFAULT,
+		.calibration_value = 2048,
+		.shunt_div = 400,
+		.shunt_voltage_shift = 0,
+		.bus_voltage_shift = 0,
+		.bus_voltage_lsb = 1600,
+		.power_lsb_factor = 32,
+		.has_alerts = true,
+		.has_ishunt = false,
+		.has_power_average = false,
+		.current_shift = 0,
+		.has_update_interval = true,
+	},
 	[ina260] = {
 		.config_default = INA260_CONFIG_DEFAULT,
 		.shunt_div = 400,
@@ -1140,6 +1156,7 @@ static const struct i2c_device_id ina2xx_id[] = {
 	{ .name = "ina231", .driver_data = ina226 },
 	{ .name = "ina232", .driver_data = ina232 },
 	{ .name = "ina234", .driver_data = ina234 },
+	{ .name = "ina236", .driver_data = ina236 },
 	{ .name = "ina260", .driver_data = ina260 },
 	{ .name = "sy24655", .driver_data = sy24655 },
 	{ }
@@ -1179,6 +1196,10 @@ static const struct of_device_id __maybe_unused ina2xx_of_match[] = {
 		.compatible = "ti,ina234",
 		.data = (void *)ina234
 	},
+	{
+		.compatible = "ti,ina236",
+		.data = (void *)ina236
+	},
 	{
 		.compatible = "ti,ina260",
 		.data = (void *)ina260
-- 
2.34.1

