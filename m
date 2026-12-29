Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528094;
	b=wTvrDiv4EM3pPXZbyVlcRoA2VMpZkXofnlMs6MQYihnohX30xaZ8IsHoXSP0iMUMZHAu
	 OuTaWOoZDAUo0wSa3QPY7lLwvL0mgucnj0MvLWfUZOwivgiLy5FHFgdf0UJZesBC7Y2H9
	 Oat1AfTOgJrPffc21AzqUfur/amdjJakSehoxhTnAclTrZm8ysprb6SL++6MXuTRhywVK
	 tPC4VMYjAs8PmaCdCeSu3fMrUZrc225lLClCQhQR2CxCCloiaxdJChXtmgQUPmQRkmXza
	 rrT9gSA6rbUcOtI94DH1INcXzP+isjDhG/6Mowo7teQHMmfjLSWDuEHPYfjzhB7KINA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528094;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OcG1/0C4V1Fm1gYIxGhXY6yMD1/vw2Ro0f9GEoYjBcc=;
	b=GxHXJjc6RQKIW3SWUTXBrU7V60+7oA38wSUxNGyUnj9JrzDQMFOL6p4lfb5CbbJ+SnG4
	 SFoEFt6v1hXbNrMzNuIFFWFD1nXXfEwZAWlHhNihMrqfo1SKI1p0VAWCfQbxvu4Q9M/wl
	 tbG5L1vINriAowImebJg2tN+0JnNPQjxB940ZXWDRYRTJsfyISH/4xeKh0EEuRwt0oJad
	 YIxlJMus3ELtmnBnDThLGYzigVk9JEuf4NYdR4s/HcP7KnVdzlLbMaIfSECrNUorOiMRU
	 F1RtQndHvMRVzUo4gcV6kzqCw0KW7+aYIix6swpbI052878XRkzyx2bp7TARiXEzrig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lpdgK5qs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="D549R1/Z";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43154606A330
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 07:08:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43154606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lpdgK5qs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D549R1/Z
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT3mRAL502162
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 07:08:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OcG1/0C4V1Fm1gYIxGhXY6yMD1/vw2Ro0f9GEoYjBcc=; b=lpdgK5qsQFvp6iI2
	xTgsf1QwvmKsRAB1Wy4xHLQLybaN6jHqEF5ldUMqctkq00XC9YiDmTuCNFNYm7to
	4PgJOL9gk70QxyJ2xDUy/baQomL44FQzC1sZrhafLp4uTOXaiNYe87kc8zLGYWSE
	Hhb66fPEs8MwVHB3M6+igxXUebQLTHZbSJ9TZDTDdkyhXqv5xJRHesAbq/gAM9jX
	JRCqrzcpXgHeOCgnpMxTcG59cMNVb++zHsv2fPUFfTSky8n2krBFPUB6n3inmMXW
	kihv43o7QQCmcW9Szzhxsc9w9yv6EkXG3hLxhyWzW3QS6/z1hbVvWU1MyGZpZiqN
	2w7nOA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juwstsprg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 07:08:12 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f76729f505so61252745ad.2
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 23:08:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798528091; x=1799132891; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OcG1/0C4V1Fm1gYIxGhXY6yMD1/vw2Ro0f9GEoYjBcc=;
        b=D549R1/ZAUd3CAg3ajNSdJKsYymoyC+oZbk0oxen5mDPB9QmLsAnBU15RMfWY25YnM
         e2uNBwIUNpdHUmikyneSz2kUvg0nsc6AAcxd6yjS8P5e8JoNu/Abj6tQuZiA32feqHyF
         yTKaADbFJelhYYATGl1CjrWQ8VvkqKT7QK7NzTO88HyWpNFZ4RrbJeWOCDZ3GXXazfFs
         kRkd1TKI/BES3vVGaXx/gcBraEj2UICi9TKtVr1/qNMvsrLFLgGD66tvzRJ9FqlWxnxS
         wOlV6F00MdMkQniMZ7VuWqv1vBrC0URep1oyzvo9chGTzomGRhgkCdG7NZPeyZ4PIqvj
         wrEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528091; x=1799132891;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OcG1/0C4V1Fm1gYIxGhXY6yMD1/vw2Ro0f9GEoYjBcc=;
        b=wJCHbmdUHpHiiTMQc1NkbNN4JlvKSHZ/nEZyCqF1BMP8DZkVoIQzPceK/WmspGl7FO
         N6HkH1m/b6Dfw5rRdO3XwkDKHfZq2NYcwCE+7FAclbRUG9MZyeOSneH/Gkw5s0TTq19j
         ctPcFD6qIPe6N2R2IzwyF5+Osmulhiq0JvfSrZVY4g5KVaFhFBuB6aKdLXoi5euGhnkk
         Ih0SLXV+KCFjSWnO+MsrW22C5Pvin83+GeUcwtxorKtDtQjkbByFuMxCpgQLxHNGWSmP
         Z99zh6g9EKBWFeARs2geKxXjct6yyizXXyo7VP6kLEwBSatjSCvlJVi6qBYiHaSY96se
         miZw==
X-Forwarded-Encrypted: i=1; AL+hErEaf1+QPfzXrrB+3CDn15EuPJZipC9DbH8t8Y4Y01+oy1OvICGEVZHZOEwIGRA9GrPZ1aiXClraWw/j@vger.kernel.org
X-Gm-Message-State: AB4q+uGrU7aujVOSxQrBZImAgIZbGmnTzg7MFmhsPv7po4Win/sRrA64
	xkyeSiQITd7HxkSTmUJb5wQFlJtkfHmpdNkd1A2XQdUXQugYzZEyhJvpQAKIK923BzoGx5R0kGj
	YXjXTr795c/QivwRE0vl5cQR0ampeCSLfnRjM6YHWDH+O5bMJAZmOqzumAPvpZfr5
X-Gm-Gg: AZFdTZfayV1bb3l3Cz7q5WI9+uJclqoRwtsXwyo8ED4T/2j0R4w/h0wAo6PIR3HjiTS
	tS5/ifxBdYGuabBSWhEol2SrgjyYbwyZvxL1Lb8EzfRQMxfBLc0+8+tf9zXp4boPBSPC9t2YSW5
	+4lhZ3AjLyq7nEO6rfW2aH3SpkHbF57SOFFaFJmmkGmg5B/ZLLUG3pM+ZnJ8pRX2Gklv/wShzNj
	cAsKs2R2gS8x4qMJBbRq9EB3zT7teeUbyIWsTSgSRkNyqSj4HNhzWDy3cVOEzZrutVsFVRRERG1
	7XOIAkLnYdLqvoaIC4V54CDYwpdY3FairKIbCUO9gduH2LGcQq/f4SmRAk3tvXU5zgUJU/nAAhW
	ZtVni6vYI52bweTtwA+H32n2L0QGWQ5ro6S7xutrFoOKeuiS0j6ZcQUqy8/bF4GlU3PYTPXRqnx
	GF4CAy7jYkVcpacHL0
X-Received: by 2002:a17:90b:35c3:b0:3bb:6e70:cd4c with SMTP id 98e67ed59e1d1-3bbbb7dc1f9mr18859019a91.59.1798528090845;
        Mon, 28 Dec 2026 23:08:10 -0800 (PST)
X-Received: by 2002:a17:90b:35c3:b0:3bb:6e70:cd4c with SMTP id 98e67ed59e1d1-3bbbb7dc1f9mr18859003a91.59.1798528090185;
        Mon, 28 Dec 2026 23:08:10 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm26890961a91.1.2026.12.28.23.08.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:08:09 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 12:37:23 +0530
Subject: [PATCH RFC v2 5/6] firmware: qcom_scm: Add secure logging SCM
 interfaces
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
Message-Id: <20261229-qcom_secure_log_rfc-v2-5-e04302779d2d@oss.qualcomm.com>
References: <20261229-qcom_secure_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com>
In-Reply-To: <20261229-qcom_secure_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAyOCBTYWx0ZWRfX4x7/jlGC4oxK
 nI7NAGV0ZLcaXWr9IipiMp6iraLCfjMLG1ofhNwgl8hVPdkghzVcK4eF6TjsTbPzIT8Zur791NG
 J84mPINbzoXLPm14lKSCyhWXJncijyI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAyOCBTYWx0ZWRfXyCptjS/thTDJ
 p2cH4MLdCiNgBLFzw4H8Yya9v6cstwSfa6KcE65RL0/KG3o+J796n8ZpwnLWHTs5WrV7Nnn3pc1
 W8kDGnqwoC3BX2aSz2rO5ArEt1dkYrkVbueEHQmHCwXg8stqHmH73QZYrdikBsuPSunjO1Jw5Fa
 BEDcE6q7Dmz+nxqfSQJTr9PI/W+O1NLWMmS/aH2ejIf70eK9UzHiXakG2PSBDRnRJjbplMkQQgk
 8Lea4m/wkSlghYxVWzwxKHGp+Fq8fhj85aUsR5ENPvFUuLCcoMDZ874bZehpZ9nfrkj5Dm4j3Q9
 AzGXEGdkFDETfzHkN+IpZHdQXQjCTZXF5Xf8olUN7WjQVwFOfyx/udCZFCNx2k/JQi19fuk214t
 ErLkv66Diibrhp7cAGdwClq1MEAtypLGXo5GHTw/3GzcFKfFxw17RhKPVE8DvFIgRla2GXfJnBN
 rVXJ/foc7Q4dGdeQ2xQ==
X-Proofpoint-ORIG-GUID: c35oTtIb07uFIhhqr-UCSe_hBy7x0D5N
X-Proofpoint-GUID: c35oTtIb07uFIhhqr-UCSe_hBy7x0D5N
X-Authority-Analysis: v=2.4 cv=P9yvFSAu c=1 sm=1 tr=0 ts=6b335c5c cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=nBqeVsBJI7n5EufMXv4A:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290028

Qualcomm secure firmware provides SCM interfaces to query the
availability and configuration of secure diagnostic logging, as well as
register a shared buffer for QSEE logs.

Add helpers to query the diagnostic feature version, encryption status
and plaintext log availability. Also provide an interface to register an
HLOS-allocated QSEE log buffer with secure firmware.

These interfaces allow secure log consumers to determine whether
plaintext logs are accessible and establish the shared buffer required
for QSEE logging.

Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/firmware/qcom/qcom_scm.c       | 109 +++++++++++++++++++++++++++++++++
 drivers/firmware/qcom/qcom_scm.h       |   6 ++
 include/linux/firmware/qcom/qcom_scm.h |   6 ++
 3 files changed, 121 insertions(+)

diff --git a/drivers/firmware/qcom/qcom_scm.c b/drivers/firmware/qcom/qcom_scm.c
index ee2d801892b0..242dce5775dc 100644
--- a/drivers/firmware/qcom/qcom_scm.c
+++ b/drivers/firmware/qcom/qcom_scm.c
@@ -410,6 +410,38 @@ static bool __qcom_scm_is_call_available(struct device *dev, u32 svc_id,
 	return ret ? false : !!res.result[0];
 }
 
+/**
+ * qcom_scm_get_feat_version() - Query a secure firmware feature version
+ * @feature_id: Firmware feature identifier
+ * @version: Destination for the firmware's encoded feature version
+ *
+ * The returned value is feature data, not a firmware status code. Its
+ * interpretation depends on the feature being queried. The destination
+ * is updated only when the SCM call succeeds.
+ *
+ * Return: 0 on success, -EINVAL for a NULL destination, -ENODEV if SCM
+ * is not initialized, or a negative error from the SCM call.
+ */
+int qcom_scm_get_feat_version(u32 feature_id, u64 *version)
+{
+	struct qcom_scm_desc desc = {
+		.svc = QCOM_SCM_SVC_INFO,
+		.cmd = QCOM_SCM_INFO_GET_FEAT_VERSION_CMD,
+		.owner = ARM_SMCCC_OWNER_SIP,
+		.arginfo = QCOM_SCM_ARGS(1, QCOM_SCM_VAL),
+		.args[0] = feature_id,
+	};
+	struct qcom_scm_res res = {};
+	int ret;
+
+	ret = qcom_scm_call(__scm->dev, &desc, &res);
+	if (!ret)
+		*version = res.result[0];
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(qcom_scm_get_feat_version);
+
 static int qcom_scm_set_boot_addr(void *entry, const u8 *cpu_bits)
 {
 	int cpu;
@@ -1128,6 +1160,83 @@ bool qcom_scm_restore_sec_cfg_available(void)
 }
 EXPORT_SYMBOL_GPL(qcom_scm_restore_sec_cfg_available);
 
+/**
+ * qcom_scm_query_encrypted_log_feature() - Query secure log encryption state
+ * @enabled: Destination for the firmware's log encryption state
+ *
+ * This legacy query does not report plaintext availability or QSEE buffer
+ * access requirements. A zero result does not establish HLOS log access.
+ *
+ * Return: 0 on success or a negative errno. The output is unchanged on error.
+ */
+int qcom_scm_query_encrypted_log_feature(u64 *enabled)
+{
+	struct qcom_scm_desc desc = {
+		.svc = QCOM_SCM_SVC_QSEELOG,
+		.cmd = QCOM_SCM_QUERY_ENCR_LOG_FEAT_ID,
+		.owner = ARM_SMCCC_OWNER_TRUSTED_OS,
+	};
+	struct qcom_scm_res res = {};
+	int ret;
+
+	ret = qcom_scm_call(__scm->dev, &desc, &res);
+	if (!ret)
+		*enabled = res.result[0];
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(qcom_scm_query_encrypted_log_feature);
+
+/**
+ * qcom_scm_query_secure_log_status() - Query TZ and QSEE log access policy
+ * @status: Destination for encryption, plaintext and HLOS-unmapping flags
+ *
+ * Return: 0 on success or a negative errno. The output is unchanged on error.
+ */
+int qcom_scm_query_secure_log_status(u32 *status)
+{
+	struct qcom_scm_desc desc = {
+		.svc = QCOM_SCM_SVC_QSEELOG,
+		.cmd = QCOM_SCM_QUERY_SECURE_LOG_STATUS,
+		.owner = ARM_SMCCC_OWNER_TRUSTED_OS,
+	};
+	struct qcom_scm_res res = {};
+	int ret;
+
+	ret = qcom_scm_call(__scm->dev, &desc, &res);
+	if (!ret)
+		*status = res.result[0];
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(qcom_scm_query_secure_log_status);
+
+/**
+ * qcom_scm_register_qsee_log_buf() - Register an HLOS-owned QSEE log buffer
+ * @buf: Physical address of the buffer
+ * @len: Buffer size in bytes
+ *
+ * Return: 0 on success, a negative errno on call or validation failure, or
+ * a nonzero firmware status if registration is rejected.
+ */
+int qcom_scm_register_qsee_log_buf(phys_addr_t buf, size_t len)
+{
+	struct qcom_scm_desc desc = {
+		.svc = QCOM_SCM_SVC_QSEELOG,
+		.cmd = QCOM_SCM_QSEELOG_REGISTER,
+		.owner = ARM_SMCCC_OWNER_TRUSTED_OS,
+		.args[0] = buf,
+		.args[1] = len,
+		.arginfo = QCOM_SCM_ARGS(2, QCOM_SCM_RW, QCOM_SCM_VAL),
+	};
+	struct qcom_scm_res res = {};
+	int ret;
+
+	ret = qcom_scm_call(__scm->dev, &desc, &res);
+	return ret ?: (int)res.result[0];
+}
+EXPORT_SYMBOL_GPL(qcom_scm_register_qsee_log_buf);
+
 int qcom_scm_restore_sec_cfg(u32 device_id, u32 spare)
 {
 	struct qcom_scm_desc desc = {
diff --git a/drivers/firmware/qcom/qcom_scm.h b/drivers/firmware/qcom/qcom_scm.h
index 06d750814d09..ce77abd5e281 100644
--- a/drivers/firmware/qcom/qcom_scm.h
+++ b/drivers/firmware/qcom/qcom_scm.h
@@ -114,8 +114,14 @@ int qcom_scm_shm_bridge_enable(struct device *scm_dev);
 #define QCOM_SCM_IO_READ		0x01
 #define QCOM_SCM_IO_WRITE		0x02
 
+#define QCOM_SCM_SVC_QSEELOG		0x01
+#define QCOM_SCM_QSEELOG_REGISTER		0x06
+#define QCOM_SCM_QUERY_ENCR_LOG_FEAT_ID	0x0b
+#define QCOM_SCM_QUERY_SECURE_LOG_STATUS	0x0f
+
 #define QCOM_SCM_SVC_INFO		0x06
 #define QCOM_SCM_INFO_IS_CALL_AVAIL	0x01
+#define QCOM_SCM_INFO_GET_FEAT_VERSION_CMD	0x03
 
 #define QCOM_SCM_SVC_MP				0x0c
 #define QCOM_SCM_MP_RESTORE_SEC_CFG		0x02
diff --git a/include/linux/firmware/qcom/qcom_scm.h b/include/linux/firmware/qcom/qcom_scm.h
index 48e627079e97..f33dfb58a641 100644
--- a/include/linux/firmware/qcom/qcom_scm.h
+++ b/include/linux/firmware/qcom/qcom_scm.h
@@ -61,6 +61,12 @@ enum qcom_scm_ice_cipher {
 
 bool qcom_scm_is_available(void);
 
+int qcom_scm_query_encrypted_log_feature(u64 *enabled);
+int qcom_scm_query_secure_log_status(u32 *status);
+int qcom_scm_register_qsee_log_buf(phys_addr_t buf, size_t len);
+
+int qcom_scm_get_feat_version(u32 feature_id, u64 *version);
+
 int qcom_scm_set_cold_boot_addr(void *entry);
 int qcom_scm_set_warm_boot_addr(void *entry);
 void qcom_scm_cpu_power_down(u32 flags);

-- 
2.34.1

