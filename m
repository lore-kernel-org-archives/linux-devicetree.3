Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273169;
	b=0YDf2+eONvQaOUrXjIu0WDOXLurA+l9i1+pHikDcH0KIE/tWAX7+PfgbqNo5gUhdxxLW
	 c4ae2CblHDpXy2PdZU0WHEVwDSPIbzQCMBevRhzIVjYXa5B2kLOqHOgAqcEoQ98+pNo/X
	 xgufTRz5KfaAYhrxvCxQyApeCASlXnYq6dCwuFczNQQXJ47JeIQVDnDcIOMmgYsKxskY4
	 MKJDPQmDYlqS3a67bqCgesxUK6JymUTNGieFKiCG7Uh9JvWw9rxb8Ga8XA7KZ9IdPYx0W
	 YSuGG+/HukA34v7Tg+eB7gDGndB68B7XJuJG0qT7iEHo4xwlKDxdQZhVdhGqO03HxhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Akzm0BW1UKBzpff3HE25BGZyoT3MRLG16r62bD0mfS0=;
	b=me5v3mTRXPBX9fndlKgcBnleZjq9iM/6a2AMTEiLKFu5mG/YgPdcPKm4/H+xE9lZdZHm
	 qGCNxOGfEKJDie+GYYGfDTvkup+NamZnEBIUwV29YkzEekHg+3sHx3bOHx/hihWSqr4XD
	 0sYByEE2SPy8eSVCXmAy53oIz9sVo4ttHm5pjMaALD3vKyrTR5DZl01fshdW2yaOBP/BL
	 0mhVl/O3YAIIltcIolP0WsLrT3r3vRXjVENZxmQO3jUWqIB6eizXG1ubrFIZoDYfyhyMm
	 HXhzGHJ5zvPQvOCmSWVI0895mMn7+2pG5cX8c6cH2bvSfv1zaPvPIcH6FXNTvRRJ2jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WIpQN6oU;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C10CC606A321
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 08:19:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C10CC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WIpQN6oU
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6cf7fdc7806so4161256a12.1
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 00:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273167; x=1798877967; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Akzm0BW1UKBzpff3HE25BGZyoT3MRLG16r62bD0mfS0=;
        b=WIpQN6oUmOuXq80ZtU3DYbcaGgNrBWPKDGly5thOs9QbgmY5oSiMeuG28L37M/r+bq
         LmPirQIqU/ccEFUY5c11ANHHem8OXA61VzaZuOkPE/Ta2KkkEVqvaZd3rK6gFSuwhIiZ
         JWyM4icnRs77O0RzVZCmDeryU3Dfyc3KplV/m71K1gpYi0C5fSviKgzDsajMJaOry/bc
         GOm3RuCynHIIzWRa9G1/OBHHGSCGWQxFPwDq4ZHtUiY4muofth3BcAvmlD4MPRQpkmxF
         FW/sTmBP1aOnLTaok+/rYMtPFZr5qt9H6C1ab9ci/Ffmqa8WEvJjHRhi0EiuAWLOcTgb
         cJcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273167; x=1798877967;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Akzm0BW1UKBzpff3HE25BGZyoT3MRLG16r62bD0mfS0=;
        b=S/ky1KOA0Ay9OtGCJxwrbLld/vfZJvbmqOnwmoSvTG3jj98DSjnfvTzFCUDRMMJFSX
         Gxa3Z1cQPoKQjz5txQkBKa/GSBJesHtnV/eB49EFOUO8iVyzzZIqqGVkdcMg1+95u5X5
         /r4zi+ndeNWbmq8AmfxZSiV/zx6er78ev+D4yAZipk7Hx13XGtyKrcvP3D6JVwQLzyQc
         n5JmU0pLpXT1PJjNdHLVuTT+MjuYX1dlksCaAeHoLM+P8+gGRykj9nIgIvg0E5wzwsrw
         fq1ZZIbiP1/ccBeKGqRB0yYV8YvSei9Gll9eAJ9xQQ8FuMe8cbduQ+niIaIgTE7nqR4l
         06mQ==
X-Forwarded-Encrypted: i=1; AL+hErG6a+ARNtCbzQBi96TIhmBoM2PBr9Mwq/nQIl1DlPTK9QwMwUwzN1rCKhy9lkoknFc7RyvJKOKe98tO@vger.kernel.org
X-Gm-Message-State: AB4q+uFM8GUrEEuYyX9x2YrcMR9PYF4Ss3kbHzlq64T2VrLP+r0I3QhJ
	7xQTxgZG/FgzeXg/UypRosiZZ/wr/GEDklA4JRFugw8P2vKMmhDwYjDPZ3plETzj1YQ=
X-Gm-Gg: AZFdTZeJjjBYxazpH8qdsa5ZrlJgeVZ/ggdkccMBfwKqW6nA56yxWL0kXPcKODbAukD
	3cHVvrZSTSvwjgM48XqnsfsX/mWKJjXOfQx0oS/xejY3Fob3gWyoETsCFmxXLTFtmnVnMaTbzbW
	px/czMKnWL9evjDTHFGyc9uHO3+qKLMOZQJ8AJXjUD8UMgdiTzJ0ksCYtuHEbfeFXmHeKWrqPh7
	mH0GcLdek3Xou0OHnyaSJfAJLXkJA+AWz+dHCLdzG/NQIXj+X5PMmcgtriBuqmEp7V/FTdj3wgV
	CWhasKdFQmMCCyhzoRQZ7wa6EGFbFLVzXV798RSiBchu8M/OTT/pVJOI5rFklgwOOGUeqb5neg+
	rYi4SH5kkiJRAHB8dlrkbO2lzZap9m/c1DPMCD/VTmfUdeRMF2YNnic78IZfcOzxxK3Cy15bGfq
	7iAFfgC+og4yemdSVaB21nX3+pBLLNd8rxIYEtYTv+pR7/RdvqvKlUCLFZtJw6NS0Rb8oi60lju
	WVIh8GUm/zqMV5SzOaGi3p4sxVs6B+RWzEZdRonsejHjNaHmDgRazNIHN5ld4czUoA3kM4DKqiJ
	Hu4QNA+MqIVZ1ZkMPwGZ9pp/eWxp8YTiT22uBeO1VxA//4n/HXQB1KwmHe8iZjGCOPQIIx3IWIv
	AO2El2BcJPvVSflRKOA2o9ojr9Js705At3k8sGRaWXKhmNX2z3hZ9lLMtQCMZ
X-Received: by 2002:a05:6402:280d:b0:6bd:78a:2fdc with SMTP id 4fb4d7f45d1cf-6d2fcc61975mr7333518a12.5.1798273167413;
        Sat, 26 Dec 2026 00:19:27 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:26 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:19:08 +0000
Subject: [PATCH 10/15] scsi: ufs: dwc: export CPort connection setup
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261226-blazer-ufs-v1-10-b40144510d55@linaro.org>
References: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
In-Reply-To: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Pedro Sousa <pedrom.sousa@synopsys.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

ufshcd_dwc_connection_setup() is currently static, so external glue
drivers can only reach it through ufshcd_dwc_link_startup_notify().
ufshcd_dwc_connection_setup() also hardcodes an invalid host N_DeviceID
(0) while setting the device's T_PeerDeviceID to 1, the device's own
N_DeviceID.

The upcoming Google Tensor G5 UFS glue driver runs the DesignWare UFS
4.0 host controller with a valid host N_DeviceID (0) and the device's
T_PeerDeviceID set to the host's ID (0). Without direct access to
ufshcd_dwc_connection_setup(), that driver would have to duplicate the
CPort attribute setup.

Export ufshcd_dwc_connection_setup() and parameterize local
N_DEVICEID_VALID and peer T_PEERDEVICEID. Update the existing caller to
keep programming the same attributes as before.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/host/ufshcd-dwc.c | 54 +++++++++++++++++++++++++------------------
 drivers/ufs/host/ufshcd-dwc.h |  1 +
 2 files changed, 32 insertions(+), 23 deletions(-)

diff --git a/drivers/ufs/host/ufshcd-dwc.c b/drivers/ufs/host/ufshcd-dwc.c
index fa6ef641e4c1..26c66da3a076 100644
--- a/drivers/ufs/host/ufshcd-dwc.c
+++ b/drivers/ufs/host/ufshcd-dwc.c
@@ -125,9 +125,29 @@ static int ufshcd_dwc_link_is_up(struct ufs_hba *hba)
 	return 1;
 }
 
+static int ufshcd_dwc_setup_cport(struct ufs_hba *hba, u8 peer,
+				  u32 dev_id, u32 dev_id_valid, u32 peer_dev_id)
+{
+	const struct ufshcd_dme_attr_val attrs[] = {
+		{ UIC_ARG_MIB(T_CONNECTIONSTATE), 0, peer },
+		{ UIC_ARG_MIB(N_DEVICEID), dev_id, peer },
+		{ UIC_ARG_MIB(N_DEVICEID_VALID), dev_id_valid, peer },
+		{ UIC_ARG_MIB(T_PEERDEVICEID), peer_dev_id, peer },
+		{ UIC_ARG_MIB(T_PEERCPORTID), 0, peer },
+		{ UIC_ARG_MIB(T_TRAFFICCLASS), 0, peer },
+		{ UIC_ARG_MIB(T_CPORTFLAGS), 0x6, peer },
+		{ UIC_ARG_MIB(T_CPORTMODE), 1, peer },
+		{ UIC_ARG_MIB(T_CONNECTIONSTATE), 1, peer },
+	};
+
+	return ufshcd_dwc_dme_set_attrs(hba, attrs, ARRAY_SIZE(attrs));
+}
+
 /**
  * ufshcd_dwc_connection_setup() - configure unipro attributes.
  * @hba: pointer to drivers private data
+ * @host_id_valid: mark local N_DeviceID valid and set peer T_PeerDeviceID to
+ *                 the host's N_DeviceID (0) instead of the device's (1)
  *
  * This function configures both the local side (host) and the peer side
  * (device) unipro attributes to establish the connection to application/
@@ -138,31 +158,19 @@ static int ufshcd_dwc_link_is_up(struct ufs_hba *hba)
  *
  * Return: 0 on success non-zero value on failure.
  */
-static int ufshcd_dwc_connection_setup(struct ufs_hba *hba)
+int ufshcd_dwc_connection_setup(struct ufs_hba *hba, bool host_id_valid)
 {
-	static const struct ufshcd_dme_attr_val setup_attrs[] = {
-		{ UIC_ARG_MIB(T_CONNECTIONSTATE), 0, DME_LOCAL },
-		{ UIC_ARG_MIB(N_DEVICEID), 0, DME_LOCAL },
-		{ UIC_ARG_MIB(N_DEVICEID_VALID), 0, DME_LOCAL },
-		{ UIC_ARG_MIB(T_PEERDEVICEID), 1, DME_LOCAL },
-		{ UIC_ARG_MIB(T_PEERCPORTID), 0, DME_LOCAL },
-		{ UIC_ARG_MIB(T_TRAFFICCLASS), 0, DME_LOCAL },
-		{ UIC_ARG_MIB(T_CPORTFLAGS), 0x6, DME_LOCAL },
-		{ UIC_ARG_MIB(T_CPORTMODE), 1, DME_LOCAL },
-		{ UIC_ARG_MIB(T_CONNECTIONSTATE), 1, DME_LOCAL },
-		{ UIC_ARG_MIB(T_CONNECTIONSTATE), 0, DME_PEER },
-		{ UIC_ARG_MIB(N_DEVICEID), 1, DME_PEER },
-		{ UIC_ARG_MIB(N_DEVICEID_VALID), 1, DME_PEER },
-		{ UIC_ARG_MIB(T_PEERDEVICEID), 1, DME_PEER },
-		{ UIC_ARG_MIB(T_PEERCPORTID), 0, DME_PEER },
-		{ UIC_ARG_MIB(T_TRAFFICCLASS), 0, DME_PEER },
-		{ UIC_ARG_MIB(T_CPORTFLAGS), 0x6, DME_PEER },
-		{ UIC_ARG_MIB(T_CPORTMODE), 1, DME_PEER },
-		{ UIC_ARG_MIB(T_CONNECTIONSTATE), 1, DME_PEER }
-	};
+	int ret;
+
+	ret = ufshcd_dwc_setup_cport(hba, DME_LOCAL,
+				     0, host_id_valid ? 1 : 0, 1);
+	if (ret)
+		return ret;
 
-	return ufshcd_dwc_dme_set_attrs(hba, setup_attrs, ARRAY_SIZE(setup_attrs));
+	return ufshcd_dwc_setup_cport(hba, DME_PEER,
+				      1, 1, host_id_valid ? 0 : 1);
 }
+EXPORT_SYMBOL_GPL(ufshcd_dwc_connection_setup);
 
 /**
  * ufshcd_dwc_link_startup_notify() - program clock divider.
@@ -191,7 +199,7 @@ int ufshcd_dwc_link_startup_notify(struct ufs_hba *hba,
 			goto out;
 		}
 
-		err = ufshcd_dwc_connection_setup(hba);
+		err = ufshcd_dwc_connection_setup(hba, false);
 		if (err)
 			dev_err(hba->dev, "Connection setup failed (%d)\n",
 									err);
diff --git a/drivers/ufs/host/ufshcd-dwc.h b/drivers/ufs/host/ufshcd-dwc.h
index 708206814900..7d45660d051c 100644
--- a/drivers/ufs/host/ufshcd-dwc.h
+++ b/drivers/ufs/host/ufshcd-dwc.h
@@ -82,6 +82,7 @@ struct ufs_dwc_phy_pair_data {
 	u32 value;
 };
 
+int ufshcd_dwc_connection_setup(struct ufs_hba *hba, bool host_id_valid);
 int ufshcd_dwc_link_startup_notify(struct ufs_hba *hba,
 					enum ufs_notify_change_status status);
 int ufshcd_dwc_dme_set_attrs(struct ufs_hba *hba,

-- 
2.98.0.rc2.307.g244b56dba8-goog

