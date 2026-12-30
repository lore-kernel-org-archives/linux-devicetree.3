Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627401;
	b=O3SHmw2d0CVFcPodSVG1T6Qi9d6b7ZlVhXjuGm64LJAKv/x7NYPRhiVfsQO/GtNj9K2E
	 d0lMxWgdRjAh28siMXdzNCZMIfN7GdaVjToJgsKJm6iPbcb/Z6GVy7FjRBI1Nnr+wQ7Uo
	 5aRS6JUi48rLYZB9VYwD7IxTgHkQOhcRKo2raEbK3RNMBobqvjzRsHtLn7CncLeGFshDO
	 p2iiz5tkW628Gp8dCpb8PRPkf+KsjfqJqcSyEWBYRYOw05Gr18uzBLKTy/7gmm7rMcqZH
	 mT6cvCn+f/kPTOO2RkBDaaU9KWpYpWKGiWMkdTGNY297YwGNjCjtlm8C3BYiwmsIYew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Akzm0BW1UKBzpff3HE25BGZyoT3MRLG16r62bD0mfS0=;
	b=m2+qyTNd/EvJMKEYTu4t//zlHG/eAJGtLkIt4dDEYRmQ1Gu1RFL2AMCWI7MFI9VtQm3L
	 5o2GffL/pOBNWr5Xt/re8PpKSCft4zyYuqv2ptiV0XsLN7L9UuRL/4liZX4Uh+cANa8bL
	 Md+X2AUQ9cVySfOVO0i2qzuI+F3cBo7blFejmbsGZqsnT96xiPUbOQvaeCJXcSlIt/v/6
	 6060iAwsUN5wk1PD4nreA7OmvBicks/9ZOkcrnEcxOwU+oHTakvFk6m4m3uSWtPau4loQ
	 pW/hRd+3hwrKbUurOC/KF6qlkRCVzG+tE0Jbc90IhSKTB5Y3YwFYYWEmoFC38zyVOKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QwQiounx;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F2C5606A692
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 10:43:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F2C5606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QwQiounx
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5a82078eb6so153398766b.2
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 02:43:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627400; x=1799232200; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Akzm0BW1UKBzpff3HE25BGZyoT3MRLG16r62bD0mfS0=;
        b=QwQiounx/kPTtyVMtvmX7SMY8w6N3gLBrg5wfViUCgxlWlVTG+33g0dWpXxbJkIPIU
         7WNQWaFSJniwi8D2QQRvQf5X5fzHhUrRuAmXm8f6/vo1qgoZm7V7cEAyHVKhaZLPCsk+
         KUWTyd+A1n0tYSO1gUphSjMZpc4o9An3C09IdGATV2n8NatFMmMrMEIRY65irAjgH29A
         cD1FdTRC9RYogRj7mM4znqTb/y81hh5PwgDOGU0p9ouFRLD/+cdMEk+ELD6MfU1iRgsO
         OsBxWz9EK2YBE5ki2vU5YrvrF+3XultbHPhZixTxQvmR9hra5X9UGRW9jDnqvtI624Ih
         x2Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627400; x=1799232200;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Akzm0BW1UKBzpff3HE25BGZyoT3MRLG16r62bD0mfS0=;
        b=TRa0OunQwSYige8dh1sN/WkXCvmKQnrHJYTbcyz7f2fmvzZ8SnJfAgkh8+yLLDCcc4
         FjgBKT+a/j7+529Ex15BLbJv9082ZKrCcxpivHGFryhWrFbWa+ZKflItJG1gqC1xxe/j
         bWKNpkP5+9TTExPnU5XAFdzP9159K9iXGzZEVc35zsBVlAocQ48xmqlUIzTN2hRGH4jJ
         C0rH5e+Gek+KHY+oIlD83yGILZNFR7PWcPuNnfrd8eY/A5Hy0cqiss5u/ZWbUF/WLCIW
         2Mmb3DYetbcLTQahZQSTF7oejjx9m4BJ7yYfRYvkJjbtgYyU/wPnCVlBE/Xqx9qtOhg0
         fJvg==
X-Forwarded-Encrypted: i=1; AL+hErGxiA5AIK3tLA2MT/PZFP6MQvkM4UkxZMjoj9lv2ZNEWzIG86NSj5hs0zS4+9ndSZW8N9uKZTHMVq0b@vger.kernel.org
X-Gm-Message-State: AB4q+uG+0UuMliYhZiardac4kEk4rFmhDlprOKKHpkAaASm4h7fUikLi
	gcY5nmdtQKKYYBM7/Jao925edp0sSTqe7Bgd/YZjcx2UNy3i+4ZJRlKhRgOjyDwBNjKIbvQpjMx
	clBIpz9Q=
X-Gm-Gg: AZFdTZeWI/QxfEq7clq3OjZ3rUf1gWuev4RCaeGWRrp3VPfrOW70mphC7+bh3gM2gnp
	Zs1KhQODfxgqTEGzRhDPrR4vgLbfKH7GpV9XiUdBhD2frwPyR5Kh5y8up225BSTFcpFBDDyNOqG
	jkFx7zcXOSf1Q4UYJuAgq+034OEpChpwAfscEAWa6p9vhOBezwTycvH9u9Zl7iPPVu1fT7CD9M7
	kSSwTqqghYFImixOd2kn1fhfAR77Yt5/2tTCKmwJxJTRPs6ihO4ppAievlA0n/5IOU0Vgveo2aF
	u891QHV3/tfQ5wr/G4moYHwCVRIg8N07wCanBk1+wsWsExZHMzsHcdhxdR85214vJYAIvEVJ5nC
	afa4QhOF+KX+TQHOfUsIxX/BWRnn1ViGb5JEwgQXxJdKSfg3u5kBNr6ce9j/ydooO1R31eAj7UG
	CI1QtrVG/ISRxun+VZGclrDsvov9qIZBPRq0Vs7p2PZ0oT9UNv8HGH4pvvE/tLBFwNqlMuLLLVn
	K1hRA1MXF4t1Aq83y9qusxd70kPJuhf/1tdp1dm+UUHz4C2ni8D5kSeQ6bZa+9ssg409GrsOdNf
	E7kKRf8D2TE3mlYrU7tqNOli0VdetkpgK6YoD4UfVOtTQ9a55z0F//hJ6ZvQ/vF5A3Q30/Rx6/C
	K6INIVovYBzN7zqORK53rMhJqMGqaOuiLpwB6Yi4=
X-Received: by 2002:a17:907:3f28:b0:c59:6a25:f94 with SMTP id a640c23a62f3a-c59ea7f8814mr1590206566b.13.1798627399834;
        Wed, 30 Dec 2026 02:43:19 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939430466b.55.2026.12.30.02.43.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:43:19 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:43:15 +0000
Subject: [PATCH v2 10/15] scsi: ufs: dwc: export CPort connection setup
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
Message-Id: <20261230-blazer-ufs-v2-10-e7a333deffb9@linaro.org>
References: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
In-Reply-To: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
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

