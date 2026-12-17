Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501862;
	b=wirfnmalrSTDfTs8JIrvVoOmR3Q5ZlxRBU2CLxyzloHH+r9/KzOkic4pGM74WR/XQL+v
	 E5+d7wnsU9WEARm3RcvrZM4COEnHB80C3Xwm+vT5+9e0/vsKKBKfVYo9nIbwAgs/XvSe/
	 hI8Ovt/bmWNAxHRaTAB/1TVizNq3ItK1g7ZlG8PB4xj4hk9y5gZnaFKWdb5Ty+jW9zmHD
	 IsJcOKg2Ds1jch0bHClqtDLYdQ1ZrIqhwP002PUcqZ7my2z3GD6q7KCbdFoAnOX39wuuY
	 UUp4IyMJflIxMNPVZAzIZk0O6SGJLDL0cW6qrdmwkK2WK6kXlGy4UldsGQXvd5wNz+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501862;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GIsehe29b/ATyli5wGl6bzXolAXUefGdS+tqoIgfwH8=;
	b=T1GWndELlPURHfykiSmPRk++OwtAGG70Nq5x/yFIUxrj0Qo62dFYClAozXf4QUa8Thtd
	 7tR1lhmN0FYyKgYeul1iJ5NhaUxCHu7i5aogFqQZYnsX1i4UZuuV9wpJMwMtktWHEPnJE
	 jsP/1RYeHo9aROmDmam+F/UGICdf50WLNBgd91ZhUjnyAPPKnGLpRzjbFqPAQRyG7Urb0
	 UrCeUUu4c/bICPejUMe0L/qw37Ip51mLDo7fz7SGdPKOUr9JyinBIpi4Z83rFZdzlGp8A
	 TrK4oQwymg7m/wy/IS8kbRO6HWrUX+mmT7ST8R9DwommCm/NjSTauupvZR8B1nuOOiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=diFmxz4T;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jES9wTxj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39C32606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39C32606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=diFmxz4T;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jES9wTxj
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cMA12944239
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:04:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GIsehe29b/ATyli5wGl6bzXolAXUefGdS+tqoIgfwH8=; b=diFmxz4THeg95dm6
	pyFLaoSRltVFg52eTqUz1rznWZXWBJkXC4ae8OLG01FYe7G9dpWKUB6Zb0Fhny92
	xFjGBaZb3v44tRl/fpJ3Yp0iBCPXVNid5+1QNUYP2jMzFGIQbIDKgizk2TnOkq2m
	ypyR5mNiR+eYKwLuZkWGkKX1yvY5Glz06Yizi/JoeFay2dOFsmljjXlaupTT9OtU
	6Vk9lFf+m6BFtD5eiTGT7VkEaKtl87Mvbqp3pywb4t4rTChMXQRdFdaTf9LnZMJn
	z21rjbVuNA2KbhSNmWuKRbV0VciU2XuzhPP+eLHjiIT4bBLjmuv/RscpXUfsjUER
	MYWJrA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hghhv9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:04:20 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f53b32627eso9057795ad.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 02:04:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797501860; x=1798106660; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GIsehe29b/ATyli5wGl6bzXolAXUefGdS+tqoIgfwH8=;
        b=jES9wTxjzFcjM2t+q9UkujEPhG21WucViYHHJIGLqbvh6IyFlQ92/9+g7qR5gJS8qZ
         quTCqbDrU6IdLpZAU/Jfn/cYZQ9SSMEh/aw1aSJ1vhIsewFkaSUKr61UB6TJxqkr8ARq
         9I59KZ9tzRFkDlnoaJAZ6ESS0LnodfuJfVnba63MYUyVp+EmXyLHYpm65o4DEV2k4xQB
         SZGYHuq8KVcFLutN4Kkx29bf+FCPnWc6Ld1Gj7GYDl/MbUR3ONAVbDtlDzM5Jhj8t5ns
         ahi+9chh89C6LD761DpNMXgv2muJ/VwiwwainlHbTnPUN8PEuxOTN1YxwgeyrQeBru1Y
         s4tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501860; x=1798106660;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GIsehe29b/ATyli5wGl6bzXolAXUefGdS+tqoIgfwH8=;
        b=GP0qzHBYecqCJXgmuEgzo+dytlahcZOerbsr9eVFWGScXzWfky5XXAp0suIeKlV7Iz
         G2IpiugL9s0S/AKhNW3sIbCy7ntkxbl0yg27ceccdRdWoMZqM/aykBLbuKfCoBglSje0
         DhCAAa/RG3jyxFtxOvnptmNh29OpxLVBSCuEBtHcTm0Nr06TGZNa4pk/wkBZslELjEpc
         1bNPoFjZsOgRdu7j3ItgxVjBbvYutq/EkfZLpE+ujZxqM9ZeJNrv5bnvUM6gb/r6umMX
         nQxrVbc2cFW050R+p9ezB74dOwo3WFs7e27WfmpTXntf1apfSdda0wLURRuC+JE/PpSl
         9JHg==
X-Forwarded-Encrypted: i=1; AL+hErFqYwQdIS57xp93frdkLuzzHRmr18S+zZ9MD3iKtAENYgmoOGGy+iuktaf1FSwOK6rf65q300Z/DeKf@vger.kernel.org
X-Gm-Message-State: AB4q+uGJFoZ+/AltEgsIzBP1k+asuI3ONXsJ1LPe1UvXCn5o/FUDj/m7
	7bIlpxyt33RSlBnbTQ7tVQrXoTkBX2ziZyyPQaQE1uWfIjqTllAh6e71vVlELx4BLvLGpOikR0U
	yM2E/Uyn9hiZ6F6ozvZ0hduzYKlMK3/R8c/ZKArU93X6FtOrzco2I/96QcYPdTIYdZ0OTDr01Eo
	U=
X-Gm-Gg: AZFdTZfDI0NfMtV9RefLN9csRyZINsxrn5ikXnjvYbA4Pwlq4C9ONopiIkZnoelv9a7
	2V7kltHQWZ9TfSf5UdlYXefWJENvSpLm3CBS0ZcalMVcGOxjDr7vZgzzAktzj3l8joo33+ITH0e
	zMykv+boYGXQMvoO1vZkgoCbghnM3bGKdAt6pDWXyv9K2tGVa1V/DhhFfVZKHmIT2aykvIP3P6G
	JuswcXm76TZjpGQFixCL4Kznx5qI9Hdey08D52qtHM/9IybLkYkCozWIbAan4uQ6GEQigDK/tSp
	ztmypMFGJ0YVtMvA2WUAKvWBc1vhx5MPpU1hm12jXGsnWmb5mrI6vzSwvav8d80Qfon92z6XVzT
	DFCpebB4GXk9D1Lk+bn7uYS9yjm4dva5C3K3FJeqFUTYEJWX8kkSpYfWWeIYiW2H7YFAxYYG6iv
	6w3OG7iHDir0nrHZZhHNhSK3FYJAsVnpFjj2QSKkN4orLUqIj2jA==
X-Received: by 2002:a17:903:3202:b0:2ed:3e3d:f0ea with SMTP id d9443c01a7336-2f548b6eafcmr13252655ad.20.1797501859843;
        Thu, 17 Dec 2026 02:04:19 -0800 (PST)
X-Received: by 2002:a17:903:3202:b0:2ed:3e3d:f0ea with SMTP id d9443c01a7336-2f548b6eafcmr13252295ad.20.1797501859305;
        Thu, 17 Dec 2026 02:04:19 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e3e88sm71826335ad.9.2026.12.17.02.04.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:04:18 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:03:26 +0800
Subject: [PATCH v27 3/8] coresight: tmc: add a function to switch the ETR
 to a free etr_buf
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-enable-byte-cntr-for-ctcu-v27-3-a74e60dc9011@oss.qualcomm.com>
References: <20261217-enable-byte-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com>
In-Reply-To: <20261217-enable-byte-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Jie Gan <jie.gan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797501831; l=5421;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=KdXOPcT2ivXRZBRTwfKZObPBqfGraByTfbLAug+mEEs=;
 b=/MSwxxqVzmWNlg5z+DUkCYU4YPimsugMxnDmt1ETbhApBfmpvWcK3cH6+iX0NXu2qeU8tErl/
 WCsXXGygBSYAIvsmCv4yaHXRpvVuP89GPXzET+mw655ykMOnhf2WkVk
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-GUID: mJoc2uMJPtjPYHnuUdzk-V58Nfz2RsAH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfX6RkB1WKVg6yu
 orvt2KCDDLg5/SOLOVrwdafV3sWGjTbXkFrlF7YvYqpQAMROaTI4O9lciIYcKUpKPK34r6iWFHr
 3CCUFku0gvBTdKZVSidg8I4qUvYmsZZO4vIOyfQ7q85RtjCNTBDTYb+6J5RH1bnRgBGUS1qUAkW
 KSe1hhZ7Lc5KMv2V7jnOx867Shv3VCPS8i7GgT/G6fJz2AGEjrM8a2lWfESLg6KbBWYeuu1MgBJ
 B7Sru35JekHYq4oi+63m2UwzENWRnDsMH2twVrnQdVUxaY1ke2vHb6JwIiZbl7R38ZFP4TeQ1wj
 XIkrIvvR4KfMHE+AZMb8vk2dA2A1SUf8i3ZBoidFK3KhFjpqAfFgFCfdhvqPPIMg/9865DM2XVv
 1AOUM0kvCEcIG4lBcS74QOlma2CXIMrW5PiLKTdDMYI1zQw2+/oAWWj1D29SwuwAyWjuhl33q09
 bFDp/d5xXgI+Xl6NlKw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfX1q1jcWL5DKRb
 D+dj7WH3t7J3jXk9EEyKT8CL8QtVE+/R+aZR8lP+CYc9tq/BWfW8hdQ0mAbLzkwfnhw4Bxf7v6V
 XK2SjcqO2+wVBxe3YdfOP8xi898FUtI=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b23b3a4 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=XrOnqjNa2oMXnLqE:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=tEQTSB5ESnbNSym9-dkA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: mJoc2uMJPtjPYHnuUdzk-V58Nfz2RsAH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170039

Add tmc_etr_switch_buf_node() to switch the ETR to a free etr_buf of the
etr_buf_list without disabling the sink. It returns the node of the
switched out etr_buf, so its synced data can be read while the ETR keeps
tracing into the new one.

Stopping the ETR, swapping the etr_buf and restarting the ETR have to be
done in one critical section. Otherwise tmc_disable_etr_sink() can run
in between and leave drvdata->etr_buf out of sync with the hardware.
Provide the sequence as a TMC helper, so callers don't need to know
about the locking of the ETR state.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-tmc-etr.c | 74 ++++++++++++++++++++++++-
 drivers/hwtracing/coresight/coresight-tmc.h     |  4 ++
 2 files changed, 77 insertions(+), 1 deletion(-)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hwtracing/coresight/coresight-tmc-etr.c
index c32cec14477d..12384109fbda 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-etr.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-etr.c
@@ -1224,6 +1224,76 @@ static void __tmc_etr_disable_hw(struct tmc_drvdata *drvdata)
 
 }
 
+/**
+ * tmc_etr_switch_buf_node - switch the ETR to a free buffer of the etr_buf_list.
+ * @drvdata:	drvdata of the TMC device.
+ *
+ * Stop the ETR, hand over the current buffer for reading, switch to a free
+ * buffer and restart the ETR. All of this is done with @drvdata->spinlock held,
+ * so it can't race with the sink disable path.
+ *
+ * Return: the node of the switched out buffer, or NULL if the sink isn't in
+ * sysfs mode or has been shut down, there is no free buffer, or the ETR fails
+ * to restart. The ETR is left untouched in the first two cases. If the ETR
+ * fails to restart, the switched out buffer is kept as the current one.
+ */
+struct etr_buf_node *tmc_etr_switch_buf_node(struct tmc_drvdata *drvdata)
+{
+	struct etr_buf_node *nd, *curr_node = NULL, *picked_node = NULL;
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&drvdata->spinlock, flags);
+	/*
+	 * tmc_shutdown() stops the ETR and resets drvdata->etr_buf with the mode
+	 * left as sysfs, don't sync or restart it then.
+	 */
+	if (coresight_get_mode(drvdata->csdev) != CS_MODE_SYSFS ||
+	    drvdata->etr_buf != drvdata->sysfs_buf)
+		goto out;
+
+	list_for_each_entry(nd, &drvdata->etr_buf_list, link) {
+		if (nd->sysfs_buf == drvdata->sysfs_buf)
+			curr_node = nd;
+		else if (!picked_node && nd->free && !nd->reading)
+			picked_node = nd;
+	}
+
+	if (!curr_node || !picked_node) {
+		curr_node = NULL;
+		goto out;
+	}
+
+	__tmc_etr_disable_hw(drvdata);
+
+	/* The switched out buffer is free again once it has been read */
+	curr_node->free = true;
+	curr_node->pos = 0;
+	curr_node->reading = true;
+	picked_node->free = false;
+	drvdata->sysfs_buf = picked_node->sysfs_buf;
+	drvdata->etr_buf = picked_node->sysfs_buf;
+
+	if (__tmc_etr_enable_hw(drvdata)) {
+		dev_err(&drvdata->csdev->dev, "Failed to restart the ETR\n");
+		/*
+		 * The ETR is not programmed with the picked buffer, and it may
+		 * retain the pointers of the switched out one. Keep using the
+		 * switched out buffer, so a later sync matches the hardware.
+		 */
+		picked_node->free = true;
+		curr_node->free = false;
+		curr_node->reading = false;
+		drvdata->sysfs_buf = curr_node->sysfs_buf;
+		drvdata->etr_buf = curr_node->sysfs_buf;
+		curr_node = NULL;
+	}
+out:
+	raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);
+
+	return curr_node;
+}
+EXPORT_SYMBOL_GPL(tmc_etr_switch_buf_node);
+
 void tmc_etr_disable_hw(struct tmc_drvdata *drvdata)
 {
 	__tmc_etr_disable_hw(drvdata);
@@ -1286,12 +1356,14 @@ static struct etr_buf *tmc_etr_get_sysfs_buffer(struct coresight_device *csdev)
 	}
 
 out:
+	/* byte-cntr switches drvdata->sysfs_buf with the lock held */
+	sysfs_buf = drvdata->sysfs_buf;
 	raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);
 
 	/* Free memory outside the spinlock if need be */
 	if (free_buf)
 		tmc_etr_free_sysfs_buf(free_buf);
-	return ret ? ERR_PTR(ret) : drvdata->sysfs_buf;
+	return ret ? ERR_PTR(ret) : sysfs_buf;
 }
 
 static int tmc_enable_etr_sink_sysfs(struct coresight_device *csdev)
diff --git a/drivers/hwtracing/coresight/coresight-tmc.h b/drivers/hwtracing/coresight/coresight-tmc.h
index ff2dbd85415e..917f88ccc00c 100644
--- a/drivers/hwtracing/coresight/coresight-tmc.h
+++ b/drivers/hwtracing/coresight/coresight-tmc.h
@@ -212,12 +212,15 @@ struct tmc_resrv_buf {
  * struct etr_buf_node - node of the etr_buf_list
  * @sysfs_buf:	Allocated sysfs_buf.
  * @free:	Indicates whether the buffer is free to choose.
+ * @reading:	Indicates the buffer attached to the node is being read by
+ *		the user.
  * @pos:	Offset to the start of the buffer.
  * @link:	list_head of the node.
  */
 struct etr_buf_node {
 	struct etr_buf		*sysfs_buf;
 	bool			free;
+	bool			reading;
 	loff_t			pos;
 	struct list_head	link;
 };
@@ -467,5 +470,6 @@ struct etr_buf *tmc_etr_get_buffer(struct coresight_device *csdev,
 extern const struct attribute_group coresight_etr_group;
 void tmc_clean_etr_buf_list(struct tmc_drvdata *drvdata);
 int tmc_create_etr_buf_list(struct tmc_drvdata *drvdata, int num_nodes);
+struct etr_buf_node *tmc_etr_switch_buf_node(struct tmc_drvdata *drvdata);
 
 #endif

-- 
2.34.1

