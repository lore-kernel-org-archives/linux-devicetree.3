Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575053;
	b=NuLL6kgF1tHREazw90DkBeEdtrOrntZ9YBCpB2h6WXkeTzNMBhCNoarEfHcQXcadexq4
	 0vDMiuffX1+bwIiqRpSH+uRKQBwkzlIY8G3A8+uMGP0Dy4YHZ6ltIW1pWiOyyojOWqleN
	 UisM4CQoGynP26uoZdfFfwgaIu870W/oDsxKAlzjImYV5UirfC1ec2mSTMimJAC5CvBLW
	 IJ2YP0gYUqafSg1XI+vPmLWVpr05CI9JoDIxiU5BItUHTUoBvS8jmGJbUDu7RyFmLSWwj
	 tG/Bu/kZycQPCwDVCPedR/Go4FElszU0LNhEo3W0evSJZiCuzh7Ehv1FS3bsntFNEbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wSw2/MlUhFiMxcwHoh8LQES4+/9h+ZXlKRLV177DdM8=;
	b=leyur4Hv1uCnf80jC7Roccg2Ek5B2wrXkx2cZUvX4+U4KLiMEzI6yXIktgV37J4fwzHF
	 buT5YtTFOObXCaaJXQHAd7I5z7eguyYPOW5jbr/7b9yO8cS7rFVoMEr76kJEvfN3R2NI6
	 NpR+/lgUvvhUUhWii3oAyOA9I+uVWt/OGHU9yxK64fHIicCqoh+MaXST+MxARrSo3s5l6
	 eVg67MvL1sav0hWjJXZglGnynu5pTLJu0qT6TzqNNTC5pJ9Yxxil/MJugepzO7EpkkTUU
	 Ho3cNOyHiaRfq6LqffpGBuPFXEdp0MRF63t8sZ4rxljmeDa98m+yc5eo3RgDBCUBiSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="sBphwko/";
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51347606A31F
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 16:37:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51347606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sBphwko/
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5552751333so43820566b.3
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 08:37:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575052; x=1797179852; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wSw2/MlUhFiMxcwHoh8LQES4+/9h+ZXlKRLV177DdM8=;
        b=sBphwko/1fyGWm2zbMjrpAZsTDjglV5Nv2KbXIsOJVEA/CVC4oaDWBXgS6pqKKkFob
         nKiSe7Oha9C/iGn+S7gqX/DDVuVS4QCFz66SNowpwJYqLd+A7AtQBKiMdmwopx1rOOMJ
         uqzttDf0Zv6zRyMX1B3ku7g/i6Nj/mf3BO5EZYSNEl7+HzaVgbO1RI4g4CHt5VATsE4r
         HYOHAUDurx9bNwN/M6YEPJXTOOkBp1OTWAs7DbnZsvQ7dzPFPg/2F12YMEUjS3nVwqtw
         Kn01dLMJF/IcCJucF07NGLpeDXDGIbXOzrsP6qtY0uEXiVPXSOkZNfNKjfNY7ZTNhQ4S
         Kh5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575052; x=1797179852;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wSw2/MlUhFiMxcwHoh8LQES4+/9h+ZXlKRLV177DdM8=;
        b=uD5as8215sK92NqLOuwYhgb0nPuVukWy72MjPOJLs52w8ofEFBHoYMlVnAZ8TmAoLW
         HLeBqAM3aocW+nK42uVfK/IdB9bNNW/EkaWiaJkBJn6YIE8cnV+zKQFei8ECEed3mvcy
         gdZ4UHnGFlYFsolJ0HSPtg2SMa1e/WmfgvZj2TXDRDX+Cia1IBXGOA+GlOuVYoR8O1Fu
         cwJpjb/N8yVgPtaMgpIpC0t9XuDUWnIbCypYRQGggg+obkW6PpNYzJBP2eSMlg4oT/rD
         xOJjo9tCdXEBVv9t+SMHHw6FwZPsP1U8DqOvxT+LrdH2p4zL6RotB9QDU8vjirBf27ZJ
         gjVw==
X-Forwarded-Encrypted: i=1; AL+hErFhgXBKy4CG2u/Z6umlHa3uT0sy1hL0/Q+I+9kjIXQI0osm2eLlm1t1dESDJBYEgVK657CzR8FTOFrr@vger.kernel.org
X-Gm-Message-State: APuU4Z80D7wO+Cpegm+qClB9zSfDTj0sxDwWHyxGDXkELrifGOehnvmA
	hdf09T4H3C0ww3MSukMAWFE3YMudrf0jeJrDrfhGejeW/5e2iUu+337j
X-Gm-Gg: AZFdTZd1hz/uvRYw7VROETxeyaKvZNu8Punpl5ABY00+eKZrm7Zhz87Ca+N4QYo5mgn
	v+wSEom7zGpVEyDEbokxBd3OrSTKFdmzL9RueiIfJ4W9c0m18cP9nBtKLQ2QTuU+Q5kcO/Enw1e
	ltHP7Ui5Q2nm/ramahYBMlaLn4MmKiLgW8bo0Ddro+Wi4U+F8CifMxHcnPohclFZ0EQKGXdsA8I
	t7BpCb9xLwyNHCeaCYQGEoxIOnoFwrOGz+aebZxUoQI5cHDutw+1F0wxYkTnuKKRoiGMUIIre17
	CUYwirk4793PVKYqF/Mr0oouuhFHuSLZ1G3HqeRmD8luJAXWUT7qi33xatU8C/3uagvKR+caYsY
	pSBBTjb6ksDGw0Xb6EJNRdAFv1sUTtFbQ/8oT0usIp5o9oqWjXUpoDjegn5BUZmvHlOZTgaYCRz
	7cLoLJAlu+Pv/pUp1YlZXxiPr4QAOYCjTk10ou9GUb7X7Yc8RIYyD0zDNU41cc/MDbkP6MUV/ei
	YDt4gkF4ggEbNY0SrPXJTqpMROUG/jH6LSVseRsQAT61K8Hf07dNEIc+DcG9CmPCwrI7SL4e9wm
	EBXR0ITU4oV2eShMOlQKawnyTjbiG1gBpIlvaHXvlxD+QY4X/puzNlEh+YaO2pBcdkwePyqk8TG
	DTaYH/v31y/8=
X-Received: by 2002:a17:907:969f:b0:c51:982e:28bf with SMTP id a640c23a62f3a-c5262667217mr562753666b.40.1796575051646;
        Sun, 06 Dec 2026 08:37:31 -0800 (PST)
Received: from fedora.tux.internal (85.191.71.118.dynamic.dhcp.aura-net.dk. [85.191.71.118])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2baac1sm351042866b.1.2026.12.06.08.37.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:37:31 -0800 (PST)
From: Bruno Thomsen <bruno.thomsen@gmail.com>
To: linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org
Cc: Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bruno Thomsen <bruno.thomsen@gmail.com>
Subject: [PATCH v3 2/2] hwmon: (tmp401) add channel label support
Date: Sun,  6 Dec 2026 17:37:17 +0100
Message-ID: <20261206163717.13924-2-bruno.thomsen@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206163717.13924-1-bruno.thomsen@gmail.com>
References: <20261206163717.13924-1-bruno.thomsen@gmail.com>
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

Read the optional per-channel label from the device tree and expose it
through tempX_label, so user space can select a temperature sensor by
the name the board gives it instead of hardcoding a sysfs index.

The channel index comes from the child node reg property. Reject a reg
value that the detected chip does not implement, since only TMP432 has
a second remote channel; accepting it would add a tempX_label with no
matching tempX_input.

This mirrors what lm90 already does.

Signed-off-by: Bruno Thomsen <bruno.thomsen@gmail.com>
Reviewed-by: Guenter Roeck <linux@roeck-us.net>
---
Changes in v3:
- Add Reviewed-by from Guenter.

Changes in v2:
- Fix continuation-line alignment in tmp401_read_string() reported by
  checkpatch --strict.
- Expand commit message: the channel index comes from the child node
  reg property, and a reg value the detected chip does not implement is
  rejected so no tempX_label is created without a tempX_input.
- Skip child nodes not named "channel", as lm90 and tmp421 do.
---
 drivers/hwmon/tmp401.c | 36 ++++++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/drivers/hwmon/tmp401.c b/drivers/hwmon/tmp401.c
index 2fceeacdc88c..7b645d982c9a 100644
--- a/drivers/hwmon/tmp401.c
+++ b/drivers/hwmon/tmp401.c
@@ -117,6 +117,7 @@ struct tmp401_data {
 	struct hwmon_channel_info temp_info;
 	const struct hwmon_channel_info *info[3];
 	struct hwmon_chip_info chip;
+	const char *channel_label[4];
 };
 
 /* regmap */
@@ -467,6 +468,16 @@ static int tmp401_read(struct device *dev, enum hwmon_sensor_types type,
 	}
 }
 
+static int tmp401_read_string(struct device *dev, enum hwmon_sensor_types type,
+			      u32 attr, int channel, const char **str)
+{
+	struct tmp401_data *data = dev_get_drvdata(dev);
+
+	*str = data->channel_label[channel];
+
+	return 0;
+}
+
 static int tmp401_write(struct device *dev, enum hwmon_sensor_types type,
 			u32 attr, int channel, long val)
 {
@@ -502,6 +513,7 @@ static umode_t tmp401_is_visible(const void *data, enum hwmon_sensor_types type,
 		case hwmon_temp_fault:
 		case hwmon_temp_lowest:
 		case hwmon_temp_highest:
+		case hwmon_temp_label:
 			return 0444;
 		case hwmon_temp_min:
 		case hwmon_temp_max:
@@ -521,6 +533,7 @@ static umode_t tmp401_is_visible(const void *data, enum hwmon_sensor_types type,
 static const struct hwmon_ops tmp401_ops = {
 	.is_visible = tmp401_is_visible,
 	.read = tmp401_read,
+	.read_string = tmp401_read_string,
 	.write = tmp401_write,
 };
 
@@ -531,6 +544,7 @@ static int tmp401_init_client(struct tmp401_data *data)
 	struct regmap *regmap = data->regmap;
 	u32 config, config_orig;
 	int ret;
+	u32 ch;
 	u32 val = 0;
 	s32 nfactor = 0;
 
@@ -590,6 +604,28 @@ static int tmp401_init_client(struct tmp401_data *data)
 			return ret;
 	}
 
+	for_each_child_of_node_scoped(data->client->dev.of_node, child) {
+		if (!of_node_name_eq(child, "channel"))
+			continue;
+		ret = of_property_read_u32(child, "reg", &ch);
+		if (ret) {
+			dev_err(&data->client->dev, "missing reg property of %pOFn\n", child);
+			return ret;
+		}
+		if (ch >= ARRAY_SIZE(data->temp_channel_config) ||
+		    !data->temp_channel_config[ch]) {
+			dev_err(&data->client->dev, "invalid reg %u of %pOFn\n", ch, child);
+			return -EINVAL;
+		}
+		ret = of_property_read_string(child, "label", &data->channel_label[ch]);
+		if (ret == -ENODATA || ret == -EILSEQ) {
+			dev_err(&data->client->dev, "invalid label property in %pOFn\n", child);
+			return ret;
+		}
+		if (data->channel_label[ch])
+			data->temp_channel_config[ch] |= HWMON_T_LABEL;
+	}
+
 	return 0;
 }
 
-- 
2.53.0

