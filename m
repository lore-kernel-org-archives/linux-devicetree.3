Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253909;
	b=k+1dM2s8+HWRXI8szvUtbB36QhHxt1xHTrG0BD0oRFTuilEUi8pxdslxyev0JrEfn3zd
	 qUNYdWMLPMWQXOIe25a1qrIPBn2qLgbiEavAmqiJ6OwH1kh03qbzxHXPICQ7tzAQQH6Ie
	 RaInM52HyRItOTl7uU+EicCUCiltDODQ0gw3vwFRnb+yTvVyWrT1kEq7sO7W1sr+pXWow
	 gsFn9Aw6D4fHoW6TzPk78KE1pssmrZIRNzaXK64jZfqhLz/gR7FNGxqT/PjnF6xr3gyyD
	 d5jJ6XXX5+DfTx5VrdvP33UoWTYDcVYtEZYwDfTThCU8nNffKvrYGvRKvBnVDF7EzBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253909;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QXgc5EtFPfeGRFfE45BKXqoHdNsb/5kZTUvhUmIo/YY=;
	b=4H83lAS9W9LoWnXDUowUTkxyLBp6AQCbjC89DR+vJOwgyYzBl2+ouaEsYJWRpEVZfcNf
	 Yx+rXa+yG6uis9jCWPGY8cos2w6ndE399sm3CnZ/Xwc6PJP4hcnTxqMykytQNWbY3CeUs
	 MMvu/B90EjSD4iVFtNMD96Je6+AhCKX0bNN7FiC1hJFyIRjdkX+Zr5nZkzl0asCy/88Cy
	 C4h9Z8MCy+HhNS0lw6xsJ1SajXw/1+5Ou94IWdFs6oGUnWkEYu1FH6OH6Z/3vYJLJ1Dsr
	 dFhm6JmyZ2MpA3CHpnec4T0blgeE8qAnZxub+L9SREQ/DhUz//MZr0T1GJZgEY52ZLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=asJy5wW9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TPQk9svl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0E8D606A32D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:11:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0E8D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=asJy5wW9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TPQk9svl
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHEJ51078983
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:11:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QXgc5EtFPfeGRFfE45BKXqoHdNsb/5kZTUvhUmIo/YY=; b=asJy5wW9+oKd71pm
	Ao9VYAlsmBZYOQRRJ31hYyzUWJ1UBoXrXEjYb3Cb/BXvIgVLY0ru+7+yLLiJqdUU
	RTGVr7c6U72RQSazvnZLtqH3h9mvw3KVk3cOTWbZTh8gHxwW/raMdMZC2P35cP/6
	+sAK29Zq1xACULW0C699SLep9QPrszXxxRycM/QBauErHskeVQw240dlNRVy/AGc
	jS73CA0MR5Yvbg7z5cnpaU1EQ51s089Gx3bd82XZUIlJM8yO473qBOnUNWNW20dS
	qPGjEMPVt7moEqaDuPIrlKNgODQ11Sjbf+9x0WI+RtRsxhlLwVYkf4nzIH7ClTw1
	BceBnA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8grdwn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:11:48 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f09a37f41dso37626655ad.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 05:11:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797253907; x=1797858707; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QXgc5EtFPfeGRFfE45BKXqoHdNsb/5kZTUvhUmIo/YY=;
        b=TPQk9svlYuBVOz6XJzs5BTBxDKS9Gaiz363C9AC6ZvhwKICxPrXC5jICpArDQ9va2C
         EIAZrgiPYk3XYfOc9OHCqDgOMeYUbwe0zuHbkfKGFCpfIiQd4SIYVC/RS6L+xk5HVYUf
         jRvSNZTZC8cF3S1uEehmrNFp3nY0vMO3m2mAfgJSygMOawSMHTqwyr+YLPBc2Q701IAO
         dro1haN9zbJwFhzvE2lghJ1BiHVrUq6e4Al/4fEYZYxrWKviduFmISeDk3HIlROQbKnA
         sna2FpivmloxBbNEWp3iuqpQNlwsJBBIKDM2xT/4G0rkIgqypdMsjUaK/mYpXj5H2W0S
         eF7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253907; x=1797858707;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QXgc5EtFPfeGRFfE45BKXqoHdNsb/5kZTUvhUmIo/YY=;
        b=eqrTo/medwe8Itux7Q3tWk4LDCmnPBmMOwGaNYl9MymftGAvKm9t6CCgm/oF4oNU0+
         mq9bfk2RPadxsvkoYZiRB5Xd3cTECWSF5Vi32CsUjXEKL2twDdavu4T4hZLn7kc+SSRu
         64/4NCSXLtW5SOgC7wortgqCsnfnQlWr66VNrTjBjkCpINmvmD/xEfqnVwmaUJ5EQMKe
         nkMXceGtF8BJQi+KOCgNGiUIaVGhFWw7hxl4vAkw8X+Z2EvyGF7FHEO9u5M2MGvytdAf
         9rYladp28xBu4EtFM8w+uOIMQQT44ImL1tIGEK98ZmlU/wjWt6EiJjDdEzEdG8lU07h+
         C6/g==
X-Forwarded-Encrypted: i=1; AL+hErHXpGIkj7eeeRrpQFB55z3nyfylgQrj6PrH3vW7JtEIuUYGFquIWaPyF9auUw7bIUY5ccSRszk2nO3y@vger.kernel.org
X-Gm-Message-State: AB4q+uFGIWiX+e5C9+lTFc1cfyy2WmbsUjNA19zXlyV+7BXRFjK59Tsr
	wTIaPD+oRCblWZGrHyqrZNt87Klf+qmn3baKgq44u3hOEKnidJ/CPJrNv2ueKlvuIPxr0cw4Wp6
	SnCgXNEkH93TNZ7PTLWBw/vNHk0kQpCQGORkzVyiwuqyNimLoCB1NVnnzD/Cwx2GOnm5Z3yGU
X-Gm-Gg: AZFdTZch9d1XvR96cEjOB9aNoH6icG71S1L7d7GKZlmpMdMLF0iLP2FvohONCevMQhV
	dBP1u96lyImEjL8iqWk+At7cXvKQxdNaq6PGax9jLrsn23GJwmnRMWhtI8ytY8ph1E+jOMdtvPg
	Iqy4BqltLlH8dM8c636kEfvN4rRqTFZaeyTZc5S0UUXS86KtqFi5/h98Z155mjL9h1qqnfLTu+Y
	Z0bmYF/r4hpB4T76BLwz10q83gmGYKFJYkl6rfZ7yezpjIwHz6qKMfMk1XsEgLassA9GMp/q2kQ
	/29sxTWSvQxzg3ppoROMZb1i/pCAPj/mWxQ5ldWwIv6lpasZgycb3BRfiANAhD447ZuR8UBZbRo
	6vh5EiPTyj6kh6Xmk5eL6CCKvhcGHgqHdBbIXAwpiJw++fKv9xvPXFCmNWCBfyWmapwXDcyYPmt
	eQuT+nN1bTRLLpAEI4savso+PRtUaMFywawTe+/9GBogR/2tHL6+HXNBAgTd/abQ==
X-Received: by 2002:a17:902:da4d:b0:2e2:da4f:b2bf with SMTP id d9443c01a7336-2f4a973bab3mr49043655ad.44.1797253907302;
        Mon, 14 Dec 2026 05:11:47 -0800 (PST)
X-Received: by 2002:a17:902:da4d:b0:2e2:da4f:b2bf with SMTP id d9443c01a7336-2f4a973bab3mr49043175ad.44.1797253906683;
        Mon, 14 Dec 2026 05:11:46 -0800 (PST)
Received: from hu-ajainp-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3bb82e0sm44648095ad.74.2026.12.14.05.11.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:11:46 -0800 (PST)
From: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 18:41:01 +0530
Subject: [PATCH v5 3/4] remoteproc: qcom: pas: Add coredump support for
 secondary processors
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
Message-Id: <20261214-oob-support-glymur-v5-3-7099b03ecc9b@oss.qualcomm.com>
References: <20261214-oob-support-glymur-v5-0-7099b03ecc9b@oss.qualcomm.com>
In-Reply-To: <20261214-oob-support-glymur-v5-0-7099b03ecc9b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Anvesh Jain P <anvesh.p@oss.qualcomm.com>
Cc: Sibi Sankar <sibi.sankar@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797253889; l=5641;
 i=anvesh.p@oss.qualcomm.com; s=20260313; h=from:subject:message-id;
 bh=yj8n813KACij4WcMyLnHBBBZnWIX10ddgoII/RQdnX4=;
 b=HkwPqxRTUdbd2dPgBwVDeiLx/W/0A1hStYCBKAw6YGYPAC8eYLpYYCV8EtDOV+4EyGGJlubNc
 nZT8l0ducblCOOUfOcKheh/vKDUP/6Oz4Uy26pU1FG4IWhxAgon2sZz
X-Developer-Key: i=anvesh.p@oss.qualcomm.com; a=ed25519;
 pk=8o9EG7gkPe2Er9y9UVCx8MTdcFCwU8Pa54hBZPuduXE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfX3dz40kUKsHUp
 O/4AaqxERlyJTitlxyZlQI4jSIwFqj5+7tZ87wJ9s4Tx60PGxFFkRexF0NqSYgqoZcPHvs5l9XJ
 Q4l1QXLQYfzeJ51QtwwaPR8nUfAneAJ+lA2gEYWpgRF0fMpgpiD8uG1tPPYU82RVgKSImdA/JFo
 Ev6f6XdM3vKwPtYySgFmiA7XOxV+/Rn4MzNjN6ejzzIK7Njy48mHIC93oHlbfbEb9is1ynn67+f
 L07qmWtfwO3yLPkARtLpwWZwZzmjyeEMa3iUNH/e4OZeXlL0CBCcRzAv4ERaD1XhKRZBKjaaNbL
 g259ABKhtF9MPeZRlA8AnPFTmBARzurarT+bTHFDC6pG7qLhT+QDxAV+S15ZD9oDsPPsoqn2cRW
 HrL58eE9+XcqzQVfrjy2LARsR483uaSYCsFPIRLqOev7UQKe+cgo0EO7g5wpzzsiLc9sK+yZvZZ
 9vmzkTF/pQAiJQNgqeA==
X-Proofpoint-GUID: WH3bEtll6LpGUvDbsyAW7gt1TmAT_CM2
X-Proofpoint-ORIG-GUID: WH3bEtll6LpGUvDbsyAW7gt1TmAT_CM2
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b1feb14 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=VHu_fzJLF2dhDldusg0A:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfX3ZE9sR5ElUc0
 5tt2FcfN3tXFI3seHqX5K9HJzsQhJZ2M2Ht6uLCaGVLEQpoibrCVb7PRpNjOYds6t9Jl3sI9tJm
 qY1HVHoQgfiPQ4qXs94BQSFEtwUycWU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140052

Add coredump support for PAS remoteproc instances with a secondary
processor by registering dump segments for both PAS firmware images and
temporarily mapping their carveouts during collection. This is for debug
dump collection and does not provide operational device recovery.

Signed-off-by: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
---
 drivers/remoteproc/qcom_q6v5_pas.c | 88 +++++++++++++++++++++++++++++++++-----
 1 file changed, 78 insertions(+), 10 deletions(-)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index 36ce0f052c69..3600c33151bd 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -138,6 +138,7 @@ struct qcom_pas {
 	phys_addr_t region_assign_phys[MAX_ASSIGN_COUNT];
 
 	void __iomem *mem_region;
+	void __iomem *secondary_mem_region;
 
 	size_t mem_size;
 	size_t dtb_mem_size;
@@ -185,6 +186,11 @@ static void qcom_pas_segment_dump(struct rproc *rproc,
 	memcpy_fromio(dest, pas->mem_region + total_offset, size);
 }
 
+static bool qcom_pas_has_secondary(const struct qcom_pas *pas)
+{
+	return pas->secondary_pas_id && pas->secondary_dtb_pas_id;
+}
+
 static void qcom_pas_minidump(struct rproc *rproc)
 {
 	struct qcom_pas *pas = rproc->priv;
@@ -321,11 +327,13 @@ static int qcom_pas_load(struct rproc *rproc, const struct firmware *fw)
 	}
 
 	if (pas->secondary_pas_id) {
-		ret = request_firmware(&pas->secondary_firmware,
-				       pas->secondary_firmware_name, pas->dev);
-		if (ret) {
-			qcom_pas_release_firmware(pas);
-			return ret;
+		if (!pas->secondary_firmware) {
+			ret = request_firmware(&pas->secondary_firmware,
+					       pas->secondary_firmware_name, pas->dev);
+			if (ret) {
+				qcom_pas_release_firmware(pas);
+				return ret;
+			}
 		}
 	}
 
@@ -629,16 +637,40 @@ static int qcom_pas_stop(struct rproc *rproc)
 static void *qcom_pas_da_to_va(struct rproc *rproc, u64 da, size_t len, bool *is_iomem)
 {
 	struct qcom_pas *pas = rproc->priv;
-	int offset;
+	void __iomem *region = pas->mem_region;
+	u64 offset;
 
 	offset = da - pas->mem_reloc;
-	if (offset < 0 || offset + len > pas->mem_size)
+	if (da < pas->mem_reloc || offset > pas->mem_size ||
+	    len > pas->mem_size - offset) {
+		offset = da - pas->mem_phys;
+		if (da < pas->mem_phys || offset > pas->mem_size ||
+		    len > pas->mem_size - offset) {
+			if (!pas->secondary_pas_id)
+				return NULL;
+
+			offset = da - pas->secondary_mem_reloc;
+			if (da < pas->secondary_mem_reloc ||
+			    offset > pas->secondary_mem_size ||
+			    len > pas->secondary_mem_size - offset) {
+				offset = da - pas->secondary_mem_phys;
+				if (da < pas->secondary_mem_phys ||
+				    offset > pas->secondary_mem_size ||
+				    len > pas->secondary_mem_size - offset)
+					return NULL;
+			}
+
+			region = pas->secondary_mem_region;
+		}
+	}
+
+	if (!region)
 		return NULL;
 
 	if (is_iomem)
 		*is_iomem = true;
 
-	return (__force void *)pas->mem_region + offset;
+	return (__force void *)region + offset;
 }
 
 static int qcom_pas_parse_firmware(struct rproc *rproc, const struct firmware *fw)
@@ -653,7 +685,24 @@ static int qcom_pas_parse_firmware(struct rproc *rproc, const struct firmware *f
 	ret = qcom_register_dump_segments(rproc, fw);
 	if (ret) {
 		dev_err(pas->dev, "Error in registering dump segments\n");
-		return ret;
+		goto cleanup_dump_segments;
+	}
+
+	if (pas->secondary_pas_id) {
+		ret = request_firmware(&pas->secondary_firmware,
+				       pas->secondary_firmware_name, pas->dev);
+		if (ret) {
+			dev_err(pas->dev, "failed to request secondary firmware: %d\n",
+				ret);
+			goto cleanup_dump_segments;
+		}
+
+		ret = qcom_register_dump_segments(rproc, pas->secondary_firmware);
+		if (ret) {
+			dev_err(pas->dev,
+				"failed to register secondary dump segments: %d\n", ret);
+			goto cleanup_dump_segments;
+		}
 	}
 
 	if (!rproc->has_iommu)
@@ -685,7 +734,7 @@ static int qcom_pas_parse_firmware(struct rproc *rproc, const struct firmware *f
 	ret = IS_ERR(output_rt) ? PTR_ERR(output_rt) : 0;
 	if (ret) {
 		dev_err(pas->dev, "Error in getting resource table: %d\n", ret);
-		return ret;
+		goto cleanup_dump_segments;
 	}
 
 	kfree(rproc->cached_table);
@@ -694,6 +743,12 @@ static int qcom_pas_parse_firmware(struct rproc *rproc, const struct firmware *f
 	rproc->table_sz = output_rt_size;
 
 	return ret;
+
+cleanup_dump_segments:
+	/* rproc_fw_boot() skips resource cleanup when firmware parsing fails. */
+	rproc_coredump_cleanup(rproc);
+	qcom_pas_release_firmware(pas);
+	return ret;
 }
 
 static unsigned long qcom_pas_panic(struct rproc *rproc)
@@ -766,11 +821,23 @@ static void qcom_pas_coredump(struct rproc *rproc)
 {
 	struct qcom_pas *pas = rproc->priv;
 
+	if (list_empty(&rproc->dump_segments))
+		return;
+
 	pas->mem_region = qcom_pas_ctx_map(pas->pas_ctx);
 	if (!pas->mem_region)
 		return;
 
+	if (qcom_pas_has_secondary(pas) && !pas->secondary_mem_region)
+		pas->secondary_mem_region = qcom_pas_ctx_map(pas->secondary_pas_ctx);
+
 	rproc_coredump(rproc);
+
+	if (pas->secondary_mem_region) {
+		iounmap(pas->secondary_mem_region);
+		pas->secondary_mem_region = NULL;
+	}
+
 	iounmap(pas->mem_region);
 	pas->mem_region = NULL;
 }
@@ -1294,6 +1361,7 @@ static void qcom_pas_remove(struct platform_device *pdev)
 		of_platform_device_destroy(&pas->bam_dmux->dev, NULL);
 
 	rproc_del(pas->rproc);
+	rproc_coredump_cleanup(pas->rproc);
 
 	if (pas->tmd_inst)
 		qmi_tmd_exit(pas->tmd_inst);

-- 
2.34.1

