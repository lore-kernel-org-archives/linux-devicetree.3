Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975004;
	b=YKXwjCAj9D2kmFQcABDjZQabtxcsQIgE0yWdx/Tna7Y4CuAdcTxxLqxv20xAPDA6zCPK
	 UG5t1Lr9+gsbC7RnDCJ3gdRAgdD3A/bMIw6FKMQWC7iRHZfyIgeOpYMCwS4MbXov4m8KC
	 xax5BgxywkOIDELDFUOLzWAHr2j4ZwXH6qCnGoFbK1HWq6n0hCiAeBFS5Yh/sq+TgEafV
	 KkIUm8h0KUz3GH5l3JWLyYRkFCMBHUSmk8iJT0TLQ+cjaZI3XV5iS/PfZOJNM++zuz3ZI
	 jfWUbbgZrl+zX8CdWafQ85oCFM5W482I4TQK2aScNUpOkSqKPSoatASMs3lDBeU/Kkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/dXNOhGvFj0efGVedrBgHf2zW36lgDydPSXLuWY6UTc=;
	b=F0mjOjJ+DY1lu757r3s21xff+M5qiNPRj/1IMT0TzBvDaI6NB7BVJXjs0SfQFenDiywQ
	 1nzeSA3y8ux9W56moGjrORHrOKZiN/HknZLODNlzfoXe/dAcQZDodXsPOcnI6bNiUeqog
	 /453LLlz5odhcBptWDdNgMI6ikbj1HUKkGieqmy55iOLO8is1PBHxmODaJ49Ws0ZYl7Y5
	 UyZp9rb9YFgVecJg5dUj7kBZTZNz8kd65xiC52DVxrae6vM2kmoud1Q6Jd5yaFA8LlRcb
	 9b5db7QU+IzaOxRpPMno7TSZrM6gvKD/0ikbsKF5vSL/rVr4OvQ8D7IIIKG++sGq23w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=C26y85MK;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85EC0606A686
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 21:30:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85EC0606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=C26y85MK
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6d3aed79e43so1121358a12.3
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 13:30:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797975002; x=1798579802; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/dXNOhGvFj0efGVedrBgHf2zW36lgDydPSXLuWY6UTc=;
        b=C26y85MKoakGYf1H8NU32fGvlX57bzOPfiRJ+mHv8oX6gRQ4y7RGodzKlM9YSB4VKl
         Mb9+oWF0RoC1pYaZeQQi9bTXvyBXdhT1Ljl4rHuGWG/I8YYIkHsyA7oT2pn40/0yzUDb
         UoiGMtpvPrf+wlYbGkwZRy90NjvhhMTSpjerRyYmr65+CswRqDc+OQDMMcKxC3EYiNpk
         7lW+XXK8fcLTVk9Fux7lNc5HphzQVPbTTaKxliYSY1xMd92eszFNsI/Q1dbqFNsn1fHg
         RcZmK9q5/x2/86doSH8vwgjm7dXjG6rMzPGJT6XIKsa6Wac3azxNJqc8HdDgrz2A2Tud
         wSGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797975002; x=1798579802;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/dXNOhGvFj0efGVedrBgHf2zW36lgDydPSXLuWY6UTc=;
        b=UOmIZp+mpVnuhFc7wizizBlGzLUbSfXmttLGWHO0Sr5X1RN9f1Ju7hGWfwWdtwPb9E
         j6x5lxkr0btwFc0ReAxlT811qWqEOTIQ6Yde2I2qUA1sZqALoc9Sb21U8jp1gJk+6NVT
         8Uq3Gg6pUePN1+NCDh9ty5ol3d/utbmNebpav5Gep3XmLNu7n/441ixiJsK1xy9pAsgz
         p6K9Cg8Ac3KevzdMzkCEOgfVHy6b9Fwj7AbmmfCD5RWgNhNEwBIVIowFWSh/vq9ss3Rx
         VSGrR7ocAUjCPsITuDel2AnqwoeBtq/K7fl5EUxXzTn+53MpsZIDvzCDTE04XV3VU53Q
         pFcg==
X-Forwarded-Encrypted: i=1; AL+hErGCyWBov01tK1saDk20gs/ImRZPqN/3uCjxlCVa4Sbr6GHNb+rorM5DOllp6XvIqNNMJ2WTCwyn0QRG@vger.kernel.org
X-Gm-Message-State: AB4q+uHQ2ASNrsvARnBW7SPkre0jGmbQebp4nweDrBf6RGgGTmQSCfWq
	iMCwAHtyDEdC1AGiqOSAhS3OYdJcjCA9QKgNisSg3Zbq372ddRY6gejcG4GgQo95bw==
X-Gm-Gg: AZFdTZcStjl2O1GB8xbccA26mMmxCivaB3LFjWgYhVIBjYnm3Qg1LE0QacghxjfcK3m
	ZPmGuxD3fy2SxwEj19HMgtiFOG9bys95kGEwskjYgSwNOChPYRGgn12AoHa7b66SRFxPMtxxTXP
	uichB2mv2Nm2d9sHScMGY16n/lCBpWcZgPSm8KZKzevwN2a2E+MeXtY9L5YEgHqfmbxyk/EVZqN
	qph2nEVVuVN0CH9FsDojdkahsbQMOs3jPTUM+2Nfax+QcSZWwujyZiL8gt6dH2X6Og6e4JBit/6
	ZmwW57WTCE5HHEsAJXou2mDkNBwh+NrkeG0vsUOGQLR2edNquGxgX3OQGmVZNYyKtr2f+lvtqr8
	vLRnsyMm8DV4zzjoSEAdisE09H8wPqVGXDaBVd7gcI0bwMNqeH2IE9JHxOU5rQLrUU8fWUQw+3j
	wC4Wj5MOMZBxrlNgfeVlG93ZnCx5C/ZeN1SVlvFdNMjj80vmKCx0GGu6wd1ApPjLgkcXsgFl8x6
	3XnGo3AT4n82ouwlBvxqSmsaYKF/i5DsTdMqRQQdBR9BNGvIA0aHH/9btclvwwAYgDLuwhM0mpQ
	Qyksq3CizTvnVb7NKJvQQ/nRjyVtrlFBMzBcbW5m4JerbnBCxEr8WyWHflVT3GLN7+CCllV+bJ/
	kWHc/kDEeQLEjje2NFCkrlQMC5dp6shS12fhqahVOB93toEHEQ4teLULm67aGp9WSKGhUJD+rJ9
	qTRWSyLXtdh/2dcbt1ZfYsIAfWBfZkUjgEU4pBq9h2lR8wEvSnm08Iw1T3SvZmYQHX3MugroKjd
	coImk1RAdyLwk/TEPBO3lKAhzpWtDxS6y/4YWrs0dWcVy+WIA2Tw7HYuGV7CHdKuwoJWVrmoqEv
	tGYHZHMzOC5qJ4Ochqcu7odb2nrI5TU=
X-Received: by 2002:a05:6402:2489:b0:6d2:99f8:9884 with SMTP id 4fb4d7f45d1cf-6d2ffda175fmr2107673a12.27.1797975001755;
        Tue, 22 Dec 2026 13:30:01 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3f3ae0924sm388995a12.8.2026.12.22.13.29.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:30:00 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Johannes Berg <johannes@sipsolutions.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Robert Marko <robimarko@gmail.com>,
	linux-wireless@vger.kernel.org,
	devicetree@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ath-next 2/2] wifi: ath11k: support calibration data from NVMEM
Date: Tue, 22 Dec 2026 22:29:54 +0100
Message-ID: <20261222212954.1594349-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222212954.1594349-1-julius@bairaktaris.de>
References: <20261222212954.1594349-1-julius@bairaktaris.de>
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

From: Robert Marko <robimarko@gmail.com>

Allow ath11k devices to supply calibration data through a Device Tree
NVMEM cell named "calibration". This mirrors ath10k's calibration cell
support and lets boards use the in-flash calibration data directly,
without creating a firmware file in userspace.

The NVMEM cell is preferred to the existing per-device and generic
calibration files. If it is absent (or cannot be read), retain the
existing fallback behaviour.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Signed-off-by: Robert Marko <robimarko@gmail.com>
[julius: put the cell after each read, a firmware restart reads it again]
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/qmi.c | 48 +++++++++++++++++++++++++--
 1 file changed, 45 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/qmi.c b/drivers/net/wireless/ath/ath11k/qmi.c
index 7dc07339b9579..a7325fc6782c0 100644
--- a/drivers/net/wireless/ath/ath11k/qmi.c
+++ b/drivers/net/wireless/ath/ath11k/qmi.c
@@ -15,6 +15,7 @@
 #include <linux/of_reserved_mem.h>
 #include <linux/ioport.h>
 #include <linux/firmware.h>
+#include <linux/nvmem-consumer.h>
 #include <linux/of_irq.h>
 
 #define SLEEP_CLOCK_SELECT_INTERNAL_BIT	0x02
@@ -2410,14 +2411,45 @@ static int ath11k_qmi_load_file_target_mem(struct ath11k_base *ab,
 	return ret;
 }
 
+static int ath11k_qmi_get_caldata_nvmem(struct ath11k_base *ab,
+					void **data, u32 *len)
+{
+	struct nvmem_cell *cell;
+	size_t cell_len;
+	void *buf;
+
+	cell = nvmem_cell_get(ab->dev, "calibration");
+	if (IS_ERR(cell))
+		return PTR_ERR(cell);
+
+	buf = nvmem_cell_read(cell, &cell_len);
+	nvmem_cell_put(cell);
+	if (IS_ERR(buf))
+		return PTR_ERR(buf);
+
+	if (cell_len > ab->hw_params.fw.board_size) {
+		ath11k_warn(ab,
+			    "invalid calibration data length in nvmem-cell 'calibration': %zu > %zu\n",
+			    cell_len, ab->hw_params.fw.board_size);
+		kfree(buf);
+		return -EMSGSIZE;
+	}
+
+	*data = buf;
+	*len = cell_len;
+
+	return 0;
+}
+
 static int ath11k_qmi_load_bdf_qmi(struct ath11k_base *ab,
 				   bool regdb)
 {
 	struct device *dev = ab->dev;
 	char filename[ATH11K_QMI_MAX_BDF_FILE_NAME_SIZE];
-	const struct firmware *fw_entry;
 	struct ath11k_board_data bd;
 	u32 fw_size, file_type;
+	const struct firmware *fw_entry = NULL;
+	void *caldata = NULL;
 	int ret = 0, bdf_type;
 	const u8 *tmp;
 
@@ -2461,6 +2493,15 @@ static int ath11k_qmi_load_bdf_qmi(struct ath11k_base *ab,
 		fw_size = ATH11K_QMI_MAX_BDF_FILE_NAME_SIZE;
 	} else {
 		file_type = ATH11K_QMI_FILE_TYPE_CALDATA;
+		ret = ath11k_qmi_get_caldata_nvmem(ab, &caldata, &fw_size);
+		if (!ret) {
+			tmp = caldata;
+			goto load_caldata;
+		}
+
+		ath11k_dbg(ab, ATH11K_DBG_QMI,
+			   "failed to load calibration data from nvmem-cell: %d, try file next\n",
+			   ret);
 
 		/* cal-<bus>-<id>.bin */
 		snprintf(filename, sizeof(filename), "cal-%s-%s.bin",
@@ -2490,6 +2531,7 @@ static int ath11k_qmi_load_bdf_qmi(struct ath11k_base *ab,
 		tmp = fw_entry->data;
 	}
 
+load_caldata:
 	ret = ath11k_qmi_load_file_target_mem(ab, tmp, fw_size, file_type);
 	if (ret < 0) {
 		ath11k_warn(ab, "qmi failed to load caldata\n");
@@ -2499,9 +2541,9 @@ static int ath11k_qmi_load_bdf_qmi(struct ath11k_base *ab,
 	ath11k_dbg(ab, ATH11K_DBG_QMI, "caldata type: %u\n", file_type);
 
 out_qmi_cal:
-	if (!ab->qmi.target.eeprom_caldata)
-		release_firmware(fw_entry);
+	release_firmware(fw_entry);
 out:
+	kfree(caldata);
 	ath11k_core_free_bdf(ab, &bd);
 	ath11k_dbg(ab, ATH11K_DBG_QMI, "BDF download sequence completed\n");
 
-- 
2.53.0

