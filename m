Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332391;
	b=xW+27FuOUr9+aXzwonNIDGhZeL1I5P58TbG/0773j2QyqYxukbKiaI3dcnTD6fWUza5k
	 rTY0VHG6DSmt0u+/Nrq9EQYHcKR7XCw+z+Oz7ovvVOQbtrb8ynkfqCoBluDNySMvCLqx5
	 9w2htC8sxo8KEP1VPLbATGldSWg/FMTyH3S4FnYEw3mo2Vqt3u1geuqwQbj2Y/PmY7NTg
	 dgMBWkPlT4O1NMNClmgY4nBSHdADSvRNKYbhpuIqDjbMtJGs2CtGI7EKWGdw1VbEHUYLe
	 VGYFM90ZncpoV4M55dnfd8Zvwt+JHNEvREkrp5u5lKayAJ1DdOU7EA4rTrSaTVHQArA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=akHbtq8MpnW/BViCi03udCmapEbNddsvHWqbrak+ybE=;
	b=0tYf6aKXdyAbFpZH8Xsq4qoRC0K/qdjrp0yp/JDYNVU0hnNJO+hOUxmnJVIsee8Z/3Yb
	 LOptJ0wLgAhNRacVpGivpL2qqO7Ujpcc0vhoogMBa0nK/3rmP4/Ny8+QNTM7dyEveAov3
	 EkvyEPbFk6A3JSieGbcnGiG/EAkBlhxDuzei7SqJpnmak642XOA/xWRbDChtFRRTnVEn5
	 UrFfXrhVpzt1vesejlFOoPUAU/eLcwdMnAyE9CQImiLVcsf/PTnZreocVPgleOcozXbfO
	 vceMgaBtDWMP+8/2BvZVQ8xGlPOgYp2otZ8nrmefinn6o4KArDOSuyaXviF34ZeG0+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uFIGHxsB;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCED5606A32F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:59:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCED5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uFIGHxsB
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f03920c477so5025575ad.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:59:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797332390; x=1797937190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=akHbtq8MpnW/BViCi03udCmapEbNddsvHWqbrak+ybE=;
        b=uFIGHxsBe0BTMv9WNxqCNT+NN7Ge8ImGEgjG/Nuaa/RR27QzlWRMmq05sRCuHcVZIN
         /EcoG9QbSMw+xXkYKy7RkJ5GQ9Ulo8Q8rs1/gU7ZOAynQkM8S+w2sH50SaKUnBv6n/90
         UjSl3LtBv9a44lyc+cZauTEf7KNkV2/hEEMnp+uQhTuC6kKNIuPORSXFj0Qu2WkhVnNb
         cHW4mSguwWu08MxtpdFHncqt2m3ECBoOuiHomxHckS+NNwN1GkYe5LtoYwIDusd8aS+k
         YL7V1wfmHNfsgNnLE5tSVZTxzCHOoMi8hw17WIncLKP20xfpKWtxXMqTPUJwRh4ab/8T
         ew6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332390; x=1797937190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=akHbtq8MpnW/BViCi03udCmapEbNddsvHWqbrak+ybE=;
        b=xhaiiPmwC33UpZIc/rRHp8tN7i+RGDVKWs5dySSYvdEwxlmzQ5/HnlZYRzOM/sSDZL
         p5Hce3Btw3sZ45aLNllW6njlBT9ftpuGbmK/q1iwYPw93fuaaHg24sUNn3Uzc48rW6N0
         /Jnk2SVWA5jZUE4t1Yv1NekatY7jImPTqoQ3hn16VyZ8RY9y7SOPPl4e8GBQLzn8V4F3
         jTKGUmiMKgOCIEedbtK909h6fv2mLZFk7FIbtfT29qnYz/2c+/I8+S4+RRxtDS3aolpB
         2Zqjy873+bAd3ccnfUlmiGS5EoQRFgeYUPmAWZlXI60QoYTARzBnlbHlVyi3S7fsGajj
         wLYg==
X-Forwarded-Encrypted: i=1; AL+hErFOvbiqHNEXS+8YdE5NJVcAC5y85K3KohbveTB4cT+Z20h0E5ebjtUE5mVDX4/lCzCd6IPtxa8X5xNd@vger.kernel.org
X-Gm-Message-State: AB4q+uHki8iQmuJzuwJTHHP/Gd8LeadziR3ccJlBI3x1lTfeoUAXSfFc
	EuWHjKhkx70wiuyYDagpKXFeVqiiUCjjpkXU2DxUEc3pxccNOjkmGVMu
X-Gm-Gg: AZFdTZc8N5tNf9cAmwIfkeUIX37+KVh2DehGF9I3sUSvkLhqLj0elzk2jw2nSgQgrDV
	ibApXvy9DS/2qpL/rsweDOsZhsVnbOUDPkakq23O4N4UsfiveD4bShxOIq+HL8yXzY5kfL8y3BP
	vzY9ki3T/yzxCgDWlTFaZzNWA4k3d9sKiiU7PHT4j98RKVCc0shdyhbqmUCbjkhXeNFkpkKSLUF
	m894LBE14OsN2QUZ5A1QOu6UscEqRBwA5RDIhq6/Ssh2PqSiajfUSNU9MuBDAw1khoXE6u5Go0W
	MEJqby5MXqKZMfMcKYRKNLCFoeJ6/J+JZdehie8pZH10TgALw2Iep3z+mAJE2fmA+MXkBndCirG
	q21XN/WtIQSvDsiYOkPOQzUMRQ/40qWmMvJjCwkFWq3GEfPUB7malR5TQqb58mEeey0yszrfibM
	uNWknkhyMlOzwJn2P68Haiy5Tbk2pGqksP3BWr5hLjveIfXJioB5pLd+aPsKtr6h3hOvAc3YblY
	ZFX+MR+qy1rgg0ET1LarXTb7vQjp/ckl5OxIPMeZ7kHcfeBcCq/yWwHhlJoz4EoV787UTQ6gdmZ
	4apKwb8Ky3odLOGMsCvflUkYRoS5gWkiSNhTp0t1ceFXU2Zdqih4PJVTag==
X-Received: by 2002:a17:903:1b0c:b0:2e9:66f6:7894 with SMTP id d9443c01a7336-2f4a92d0b59mr76615785ad.40.1797332390292;
        Tue, 15 Dec 2026 02:59:50 -0800 (PST)
Received: from SMW032656.wbi.nxp.com ([165.85.218.237])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509baeff3sm15338875ad.54.2026.12.15.02.59.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:59:50 -0800 (PST)
From: Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>
Cc: linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH 2/2] ASoC: fsl-asoc-card: handle MR-NAVQ95 quirk
Date: Tue, 15 Dec 2026 12:58:11 +0200
Message-ID: <20261215105811.704-3-laurentiumihalcea111@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215105811.704-1-laurentiumihalcea111@gmail.com>
References: <20261215105811.704-1-laurentiumihalcea111@gmail.com>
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

From: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>

As opposed to other NXP WM8962-based boards, the WM8962 codec on the
MR-NAVQ95 board has an external XTAL tied to the XTI/MCLK pin. As such,
the PLL ID should be that of the XTAL and not the MCLK.

Signed-off-by: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>
---
 sound/soc/fsl/fsl-asoc-card.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/sound/soc/fsl/fsl-asoc-card.c b/sound/soc/fsl/fsl-asoc-card.c
index c21bd0da145a..e0153dbc0b17 100644
--- a/sound/soc/fsl/fsl-asoc-card.c
+++ b/sound/soc/fsl/fsl-asoc-card.c
@@ -744,6 +744,22 @@ static const struct fsl_asoc_card_pdata fsl_asoc_wm8962_pdata = {
 	.num_dapm_routes     = ARRAY_SIZE(audio_map),
 };
 
+/*
+ * MR-NAVQ95 quirk: codec uses external XTAL for clock generation.
+ * Otherwise, same configuration as the generic "fsl,imx-audio-wm8962".
+ */
+static const struct fsl_asoc_card_pdata fsl_asoc_navq95_wm8962_pdata = {
+	.codec_dai_name      = "wm8962",
+	.dai_fmt             = DAI_FMT_BASE | SND_SOC_DAIFMT_CBP_CFP,
+	.codec_mclk_id       = WM8962_SYSCLK_MCLK,
+	.has_pll             = true,
+	.codec_fll_id        = WM8962_SYSCLK_FLL,
+	.codec_pll_id        = WM8962_FLL_OSC,
+	.exclude_format      = SNDRV_PCM_FMTBIT_S20_3LE,
+	.dapm_routes         = audio_map,
+	.num_dapm_routes     = ARRAY_SIZE(audio_map),
+};
+
 static const struct fsl_asoc_card_pdata fsl_asoc_wm8960_pdata = {
 	.codec_dai_name      = "wm8960-hifi",
 	.dai_fmt             = DAI_FMT_BASE | SND_SOC_DAIFMT_CBP_CFP,
@@ -1405,6 +1421,7 @@ static const struct of_device_id fsl_asoc_card_dt_ids[] = {
 	{ .compatible = "fsl,imx-audio-nau8822",        .data = &fsl_asoc_nau8822_pdata },
 	{ .compatible = "fsl,imx-audio-wm8904",         .data = &fsl_asoc_wm8904_pdata },
 	{ .compatible = "fsl,imx-audio-spdif",          .data = &fsl_asoc_spdif_pdata },
+	{ .compatible = "fsl,imx95-navq-wm8962",        .data = &fsl_asoc_navq95_wm8962_pdata },
 	{}
 };
 MODULE_DEVICE_TABLE(of, fsl_asoc_card_dt_ids);
-- 
2.53.0

