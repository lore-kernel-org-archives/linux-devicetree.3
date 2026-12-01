Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130748;
	b=HWrCTHrqTU36FYi2kS/d+gG745tYDFkzBN5AubIVhC/IQP/wC1Q8EO3ZN508Gb2lsRVJ
	 DF74cW0UmVXQ0tIZ6hWRSGWhXwLUDUPzAuJf+rYUe4WBwUA6fnLr1eQ6jdXR5ms/VMZ/U
	 ixzqlLAjyn1OSMtcxu+i9DBoXgTHH1a8dWCqFlzvxA+Gdtitcm+YyjnG4+rqqVR5mWruq
	 xRwih1EhBioiY+m4jK3aVeCzw5/dD7fZ7SUWZiu9yzgurJd5CYCto53YguKR8qP8orWpm
	 NO13svI3mw1YCJYkONBexwxoSQ40iiLLCq7dssdIPFJ5ELt2dUwBPe3+c1PiTr/ggJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=wFj7iFgLgK8CU3FL3KyUWwJV+ezD4EmS1gZ8IxRYRs0=;
	b=zE20f8j/FSYpaNltVIhsoGh+PXb8+tlxfOwGTiDL2LVLygJ3jKWr+gObkKvH7sSVb/y7
	 2+LEyz9Ddye6lYNHdK+u7stY9J8eh9f3gWpKgff1NrV7DIIpnkcewAX3Z9AdYS54d9yNW
	 R0mKtkS56FAN6PCXfPMvRzePA+MaX7lq14zjGhh1X3Ugd0BD39K8zURo7UKR9d5Qf/zJg
	 dxuvVcWsttTZdW0c1J0fep5q59B+Kb0rq4FpItc0XGrijQDJ7mQkmqYJT5EzVdXY7QMEb
	 OO6yx8tns/LNn08DJVk/vziKkrNizSab4MN33PbZqSstTkEopY2WcZ9hGhcBBKmAskA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=FqoPgt0Z;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C1C9606A33C
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 13:12:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C1C9606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=FqoPgt0Z
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso10491269f8f.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 05:12:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796130745; x=1796735545; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wFj7iFgLgK8CU3FL3KyUWwJV+ezD4EmS1gZ8IxRYRs0=;
        b=FqoPgt0ZTcDKXp3UMNmApu9O9Sv26NCUCOTBGTkO4eNqGds/7jU37vPp858Nxl0OoB
         mCs682dzhpu1zkJs6uwRFOVAkHBs/Po/5X80L0WzNB+sx3DVYEjo7fR23I8SyiVr4e5P
         ppfjZuOlH3XZTK8QaUM1o9v/u9GB+6lcijmQA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130745; x=1796735545;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wFj7iFgLgK8CU3FL3KyUWwJV+ezD4EmS1gZ8IxRYRs0=;
        b=NJLeEhn5+HaLEPyr5dvgskYbX6Qbijdmzo5qKeA5jkF0IBil1tGfpgo2LnTEpdyx5c
         1tdw6Kvd8RQCaN5MbX/Lj/mVDFPh3hKFonfKtegqvIkl57lzQqeTPEKcBr2rZ8isC62w
         md2ZhGOy1lzDHQH8167rMhgg/kTcQucKQXGqazL1W0jgBI4VyeiOcDvwdMzW9hy4tcPL
         xnlhn25Jmu9VSU2k4NxyS88RvBBHtFEUGR85faqeq1ShyoegvkyaWdPBUnCMp0/LIF5p
         lYtfhmt7TEXPBADKxJip4Usr98wuw8IIqpgV/D0GVSR+f1R+vUeIhIp3TYbiqCEjCJVc
         3Iog==
X-Forwarded-Encrypted: i=1; AL+hErFGNCgMEu0WNEuSudTRcheugfiw7Cv+z65Rsn2Qkanx+8MrAOU5wcKW8hk+u6YH37zrOb6H7gxDenaH@vger.kernel.org
X-Gm-Message-State: APuU4Z/xJO6Ux/5g/hT6Kaz/U2WXd/6PUTkLsNvZ7iEPqHSiCcwWK0lD
	oEszo73DFwE95niQWohJfjoxtaiSkyFIlPZgr+myY4ZSg6yhEc9oTcXO7nZfsakEksjhXvPWGG+
	CxBQ7+S1/Niu5px8K+f06lLUqgq4ipogq6i/bdlocv9Sr+lKD3R44QE0y
X-Gm-Gg: AZFdTZfLrzWvKvInoHXTnurA2qYCQC+rMeFUuMESMY7JxKyZaJSdL+90SBgtrZw5xsz
	XNdytPWFZJsYiSzfGHW6uPP9HGcePHn7Y+M96u/XlsmIfaXe4aWjtZYyM9x1osNYu+KSm5QRQ7t
	BLEFdiCw7FBaFudx5xgQcZknYZycwclterjtOD5WGjcBbNpteMImgb9FVJBFQWwhPG8pG62jS0A
	LyttUd4XjDhCZSF+w8H2MUXtRog2LkmNGdSC6KpFbacdTxM0Oz/toKjTCJFTmtIClwEbvWK4dzu
	Ia0qX2xxvoOqMB4cEWw1AzE2vwZT3ySB+zw5+Kzx2T5HhVJQEnOzsnvN2fnvuqVIZ1H7ss0NwYb
	xeVRGNylj5fCAKLmFIWTNhBF9XLn7lIuqUdziDZUlCpvf6UHJccvM8OKlTX6w9xyC+P3xr2Z/iA
	PGV4xapwAn8jBseoSHC+8haR0pijt0pQIq7O9n8HR21Fz7UzXmm5Iieu4TLH173Ih2kxxkGVQa0
	Wrfe/F4McaFYPf1naNfPu+w3wBpxYSDtna0Xuu8ADSPCkR3eh1dsCAcG/KgQnceCdvyCfD9qoeW
	LR7CcsZuc35mvfd+9eS4rHsR9doQJZSZyP374N5r9juVlrHopNJYKpbszQsQkw==
X-Received: by 2002:adf:e014:0:10b0:4a6:b87:d799 with SMTP id ffacd0b85a97d-4abb400bb42mr53075997f8f.17.1796130745367;
        Tue, 01 Dec 2026 05:12:25 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61e53asm77939587f8f.59.2026.12.01.05.12.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:12:25 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Alexey Klimov <alexey.klimov@linaro.org>
Cc: linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Riccardo Mereu <r.mereu@arduino.cc>,
	stable@vger.kernel.org,
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH 2/6] ASoC: codecs: pm4125: add compander channels to the RX channel table
Date: Tue,  1 Dec 2026 14:12:05 +0100
Message-ID: <20261201131212.161224-3-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
References: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"

From: Riccardo Mereu <r.mereu@arduino.cc>

The HPHL_COMP and HPHR_COMP switches pass PM4125_COMP_L and
PM4125_COMP_R as channel index to pm4125_connect_port(), but
pm4125_sdw_rx_ch_info[] only has entries for PM4125_HPH_L and
PM4125_HPH_R. The lookup reads past the end of the table and the port
number it returns is used, minus one, to index sdw_priv->port_config[].
That writes outside the array, onto the fields around it, including
the sruntime pointer just before it.

On the Arduino UNO Q this crashes in two ways: when alsactl restores
the compander switches at boot,

  Unable to handle kernel write to read-only memory at virtual address ffff0000c7e3a0e0
  pc : pm4125_connect_port.isra.0+0x2c/0x78 [snd_soc_pm4125]
  lr : pm4125_set_compander+0x84/0xa0 [snd_soc_pm4125]

and on the next hw_free after a compander switch changed the stream
pointer:

  Unable to handle kernel paging request at virtual address ffffffffffffffe0
  pc : sdw_slave_port_free+0x48/0x110 [soundwire_bus]
  lr : sdw_stream_remove_slave+0x3c/0x74 [soundwire_bus]
  Call trace:
   sdw_slave_port_free+0x48/0x110 [soundwire_bus] (P)
   sdw_stream_remove_slave+0x3c/0x74 [soundwire_bus]
   pm4125_codec_free+0x2c/0x40 [snd_soc_pm4125]
   snd_soc_dai_hw_free+0x54/0x68 [snd_soc_core]

The driver already defines PM4125_COMP_PORT. Add the two compander
channels on it to the RX table, as wcd937x does.

Fixes: 8ad529484937 ("ASoC: codecs: add new pm4125 audio codec driver")
Cc: stable@vger.kernel.org
Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>
---
 sound/soc/codecs/pm4125-sdw.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/codecs/pm4125-sdw.c b/sound/soc/codecs/pm4125-sdw.c
index c279bf0a88b1..06d51b185e6a 100644
--- a/sound/soc/codecs/pm4125-sdw.c
+++ b/sound/soc/codecs/pm4125-sdw.c
@@ -23,6 +23,8 @@
 static struct wcd_sdw_ch_info pm4125_sdw_rx_ch_info[] = {
 	WCD_SDW_CH(PM4125_HPH_L, PM4125_HPH_PORT, BIT(0)),
 	WCD_SDW_CH(PM4125_HPH_R, PM4125_HPH_PORT, BIT(1)),
+	WCD_SDW_CH(PM4125_COMP_L, PM4125_COMP_PORT, BIT(0)),
+	WCD_SDW_CH(PM4125_COMP_R, PM4125_COMP_PORT, BIT(1)),
 };
 
 static struct wcd_sdw_ch_info pm4125_sdw_tx_ch_info[] = {
-- 
2.56.1


-- 





Privacy and Confidentiality Notice: This email and all attachments are 
confidential and for the designated recipient(s) only. They may also be 
privileged. If you are not the intended recipient or among the intended 
recipients, you may not use, read, retransmit, disseminate, store/copy the 
information in any medium or take any action in reliance upon it. Please 
notify the sender that you have received it in error and immediately delete 
the entire communication, including any attachments.
